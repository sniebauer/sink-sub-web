import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { build } from 'esbuild';

const built = await build({ entryPoints: ['src/engine.ts'], bundle: true, write: false, format: 'esm', platform: 'node' });
const { Simulation, LEVELS, subScore, BOMB_FLOOR } = await import(`data:text/javascript;base64,${Buffer.from(built.outputFiles[0].text).toString('base64')}`);
const seeded = (seed = 1) => () => ((seed = (Math.imul(seed, 0x15a4e35) + 1) >>> 0) >>> 16 & 0x7fff) / 32768;
const tick = (g, n = 1) => { for (let i = 0; i < n; i++) g.update(); };
const fresh = (seed = 1) => { const g = new Simulation(seeded(seed)); g.beginPlay(); return g; };
const sub = (values = {}) => ({ id: 1, x: 200, y: 200, vx: 2, frame: 0, cursor: 2, wait: 0, delay: 0, fire: 1000, exploding: 0, ...values });

test('every level row matches the shipped executable, including the unusual level six', () => {
  const b = readFileSync('original/SINKSUB.EXE');
  const ne = b.readUInt32LE(0x3c), segmentTable = ne + b.readUInt16LE(ne + 0x22);
  const dataStart = b.readUInt16LE(segmentTable + 8) << b.readUInt16LE(ne + 0x32);
  for (let level = 1; level <= 20; level++) {
    const row = Array.from({ length: 5 }, (_, field) => b.readInt16LE(dataStart + 0x25a + level * 10 + field * 2));
    assert.deepEqual(LEVELS[level - 1], row);
  }
  assert.deepEqual(LEVELS[5], [8, 2, 1, 10, 20]);
});

test('waiting for the player freezes the world; a new game fully resets state', () => {
  const g = new Simulation(seeded()); const initial = JSON.stringify(g.subs);
  tick(g, 2000); assert.equal(JSON.stringify(g.subs), initial); assert.equal(g.lives, 3);
  g.beginPlay(); g.steer(1); g.dropBomb(1); tick(g, 3);
  g.score = 40000; g.paused = true; g.startGame();
  assert.equal(g.phase, 'ready'); assert.equal(g.score, 0); assert.equal(g.paused, false);
  assert.equal(g.boatX, 265); assert.equal(g.boatVel, 0); assert.equal(g.bombsAvailable, 4);
});

test('one press changes velocity once, coasting persists, opposite press brakes', () => {
  const g = fresh(); g.subs = [];
  g.steer(1); tick(g, 10); assert.equal(g.boatX, 275); assert.equal(g.boatVel, 1);
  g.steer(-1); tick(g, 10); assert.equal(g.boatX, 275); assert.equal(g.boatVel, 0);
  for (let i = 0; i < 8; i++) g.steer(-1);
  assert.equal(g.boatVel, -3); tick(g, 100); assert.equal(g.boatX, 0); assert.equal(g.boatVel, 0);
  g.boatX = 529; g.steer(1); tick(g); assert.equal(g.boatX, 530); assert.equal(g.boatVel, 0);
});

test('submarine spawn uses both edges, all three speeds, and eight slots', () => {
  const sides = new Set(), speeds = new Set();
  for (let seed = 1; seed <= 50; seed++) {
    const g = fresh(seed); g.level = 20; g.startLevel();
    assert.equal(g.subs.length, 8);
    for (const s of g.subs) {
      assert.ok(s.x <= 0 || s.x >= 576); assert.ok(s.y >= 115 && s.y <= 429);
      sides.add(s.x <= 0); speeds.add(Math.abs(s.vx));
    }
  }
  assert.equal(sides.size, 2); assert.deepEqual([...speeds].sort(), [1, 2, 3]);
});

test('the opening wave moves immediately and keeps patrolling after repeated turns', () => {
  for (const seed of [1, 23, 101]) {
    const g = fresh(seed);
    g.minesMax = 0; // Keep the same four subs alive without a level reset.
    const lead = g.subs[0];
    assert.ok(lead.x >= 0 && lead.x <= 576, 'first sub visible at start');
    const patrols = g.subs.map(s => ({ s, depth: s.y, still: 0, crossings: 0 }));
    for (let step = 0; step < 2400; step++) {
      const previous = g.subs.map(s => s.x);
      tick(g);
      for (const [i, patrol] of patrols.entries()) {
        const { s } = patrol;
        const dx = s.x - previous[i];
        if (!step && !i) assert.ok(dx, 'first sub moves on the first tick');
        assert.equal(s.y, patrol.depth);
        assert.ok(Math.abs(dx) <= 3, 'no teleporting');
        patrol.still = dx ? 0 : patrol.still + 1;
        assert.ok(patrol.still <= 15, 'turn must finish within five poses');
        if ((previous[i] < 288) !== (s.x < 288)) patrol.crossings++;
      }
    }
    for (const patrol of patrols) assert.ok(patrol.crossings >= 3);
  }
});

test('right and left turn traces use all five frames without changing depth', () => {
  const g = fresh(); const s = sub({ x: 576 }); g.subs = [s];
  const poses = [];
  for (let i = 0; i < 16; i++) { tick(g); if (i % 3 === 0) poses.push(s.frame); }
  assert.deepEqual(poses, [0, 1, 2, 3, 4, 4]); assert.equal(s.vx, -2); assert.equal(s.x, 574); assert.equal(s.y, 200);
  s.x = 0; s.wait = 0; const reverse = [];
  for (let i = 0; i < 16; i++) { tick(g); if (i % 3 === 0) reverse.push(s.frame); }
  assert.deepEqual(reverse, [4, 3, 2, 1, 0, 0]); assert.equal(s.vx, 2); assert.equal(s.x, 2); assert.equal(s.y, 200);
});

test('submarines fire at depth and mine capacity replenishes after a miss', () => {
  const g = fresh(); g.subs = [sub({ x: 265, y: 200, fire: 0 })];
  tick(g); assert.equal(g.mines.length, 1); assert.equal(g.mines[0].y, 198);
  const first = g.mines[0]; g.boatX = 500; g.subs[0].fire = 0;
  g.mines[0].y = 110; tick(g); assert.equal(first.exploding, 1); assert.equal(g.mines.length, 1);
  tick(g, 5); assert.equal(g.mines.length, 0);
  g.boatX = g.subs[0].x; tick(g); assert.equal(g.mines.length, 1); assert.notEqual(g.mines[0], first);
  assert.equal(g.lives, 3);
});

test('bombs launch at the hull ends and keep their slots through the explosion', () => {
  const g = fresh(); g.subs = [];
  g.dropBomb(-1); g.dropBomb(1);
  assert.deepEqual(g.bombs.map(b => [b.x, b.y]), [[265, 98], [370, 98]]);
  g.dropBomb(-1); g.dropBomb(1); g.dropBomb(1); assert.equal(g.bombs.length, 4);
  g.bombs[0].y = BOMB_FLOOR - 1; tick(g); assert.equal(g.bombsAvailable, 0);
  tick(g, 4); assert.equal(g.bombsAvailable, 0); tick(g); assert.equal(g.bombsAvailable, 1);
});

test('a hit scores once, uses depth AND speed, and waits for the explosion', () => {
  assert.equal(subScore(115, 1), 100); assert.equal(subScore(429, -3), 3000);
  const g = fresh(); g.subs = [sub({ x: 250, y: 200, vx: 1 })];
  g.bombs = [{ x: 270, y: 200, age: 0, exploding: 0 }, { x: 271, y: 200, age: 0, exploding: 0 }];
  tick(g); assert.equal(g.score, 0); tick(g, 5);
  assert.equal(g.score, 300); assert.equal(g.subsKilled, 1);
  tick(g, 6); assert.equal(g.score, 300);
});

test('reinforcements replace destroyed slots without exceeding the level quota', () => {
  const g = fresh(); g.level = 7; g.startLevel(); g.beginPlay();
  g.subs[0].exploding = 5; tick(g);
  assert.equal(g.subs.length, 8); assert.equal(g.spawned, 9); assert.equal(g.subsKilled, 1);
  g.subs[0].exploding = 5; tick(g); assert.equal(g.spawned, 10); assert.equal(g.subs.length, 8);
  g.subs[0].exploding = 5; tick(g); assert.equal(g.subs.length, 7); assert.equal(g.spawned, 10);
});

test('multiple simultaneous mines cost exactly one life and restart the same level', () => {
  const g = fresh(); g.level = 3; g.startLevel(); g.beginPlay(); g.score = 1200;
  g.mines = [{ x: 270, y: 110, exploding: 0, hit: false }, { x: 275, y: 110, exploding: 0, hit: false }];
  tick(g); assert.equal(g.phase, 'dying'); tick(g, 5);
  assert.equal(g.lives, 2); assert.equal(g.level, 3); assert.equal(g.score, 1200);
  assert.equal(g.phase, 'ready'); assert.equal(g.mines.length, 0); assert.equal(g.bombs.length, 0);
  assert.equal(g.subsKilled, 0); assert.equal(g.subs.length, 6);
});

test('death takes priority over a final kill, including on the last life', () => {
  const g = fresh(); g.lives = 1; g.subsKilled = 3;
  g.subs = [sub({ exploding: 5 })]; g.mines = [{ x: 270, y: 110, exploding: 0, hit: false }];
  tick(g); assert.equal(g.phase, 'dying'); tick(g, 5);
  assert.equal(g.phase, 'over'); assert.equal(g.lives, 0); assert.equal(g.level, 1);
  tick(g, 1000); assert.equal(g.lives, 0);
});

test('extra lives are awarded at 25000, capped at nine; pause freezes transitions too', () => {
  const g = fresh(); g.score = 24900; g.subs = [sub({ y: 115, vx: 1, exploding: 5 })];
  tick(g); assert.equal(g.score, 25000); assert.equal(g.lives, 4); assert.equal(g.nextLife, 50000);
  g.score = 49900; g.lives = 9; g.subs = [sub({ y: 115, vx: 1, exploding: 5 })];
  tick(g); assert.equal(g.lives, 9); assert.equal(g.nextLife, 75000);
  g.phase = 'dying'; g.phaseT = 0; g.paused = true; tick(g, 100);
  assert.equal(g.phaseT, 0); assert.equal(g.lives, 9);
  const x = g.boatX; g.steer(1); g.dropBomb(1); assert.equal(g.boatX, x); assert.equal(g.bombs.length, 0);
});

test('all 20 level configurations complete and level 20 repeats without overflow', () => {
  const g = fresh();
  for (let level = 1; level <= 20; level++) {
    assert.equal(g.level, level);
    g.beginPlay();
    while (g.remaining) {
      g.mines = [];
      for (const s of g.subs) s.exploding = 5;
      tick(g);
    }
    assert.equal(g.phase, 'cleared'); assert.equal(g.subsKilled, LEVELS[level - 1][2]);
    tick(g, 30); assert.equal(g.phase, 'ready'); tick(g, 50); assert.equal(g.phase, 'playing');
  }
  assert.equal(g.level, 20);
});

test('the recovered plane/bird collision halves score once and removes the bird', () => {
  const g = fresh(); g.subs = []; g.score = 2501;
  g.plane = { x: 102, y: 30, frame: 0 };
  g.birds = [{ x: 100, y: 35, frame: 0, wait: 0, delay: 0 }];
  tick(g); assert.equal(g.score, 1250); assert.equal(g.birds.length, 0);
  tick(g, 10); assert.equal(g.score, 1250);
});

test('seeded input stress maintains bounded ammunition, score, lives, and entity positions', () => {
  for (let seed = 1; seed <= 20; seed++) {
    const g = fresh(seed), input = seeded(seed + 100);
    for (let t = 0; t < 4000; t++) {
      if (g.phase === 'over') g.startGame();
      if (g.phase === 'ready') g.beginPlay();
      if (t % 3 === 0) g.steer(input() < 0.5 ? -1 : 1);
      if (t % 4 === 0) g.dropBomb(input() < 0.5 ? -1 : 1);
      tick(g);
      assert.ok(g.boatX >= 0 && g.boatX <= 530);
      assert.ok(g.bombsAvailable >= 0 && g.bombsAvailable <= g.bombsMax);
      assert.ok(g.mines.length <= g.minesMax && g.subs.length <= 8);
      assert.ok(g.lives >= 0 && g.lives <= 9 && g.score >= 0 && Number.isFinite(g.score));
      assert.ok(g.remaining >= 0 && g.spawned <= g.subsToClear);
      assert.ok(g.subs.every(s => s.y >= 115 && s.y <= 429 && Number.isFinite(s.x) && s.frame >= 0 && s.frame <= 4));
    }
  }
});
