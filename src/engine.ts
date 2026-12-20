import levels from './levels.json';

// Segment-relative addresses refer to docs/reverse-engineering/evidence.asm.
export const WIDTH = 640;
export const HEIGHT = 450;
export const STEP_MS = 50;
export const BOAT_Y = 84;
export const BOAT_WIDTH = 110;
export const BOMB_START_Y = 98;
export const MINE_SURFACE = 109;
export const BOMB_FLOOR = HEIGHT - 11;
export const MAX_SUBS = 8;
export const LEVELS = levels;

export type Sound = 'bomb' | 'explosion' | 'levelStart' | 'levelClear' | 'extraLife' | 'gameOver' | 'ping' | 'planeHit';
export type Phase = 'ready' | 'playing' | 'dying' | 'cleared' | 'over';
export interface Sub {
  id: number; x: number; y: number; vx: number;
  frame: number; cursor: number; wait: number; delay: number; fire: number;
  exploding: number;
}
export interface Bomb { x: number; y: number; age: number; exploding: number; }
export interface Mine { x: number; y: number; exploding: number; hit: boolean; }
export interface Plane { x: number; y: number; frame: number; }
export interface Bird { x: number; y: number; frame: number; wait: number; delay: number; }

export function subScore(y: number, speed: number): number {
  // 2b28–2b71: truncate (((y - 115) / (clientHeight - 135)) * 10 + 1).
  return Math.trunc((y - 115) / (HEIGHT - 135) * 10 + 1) * Math.abs(speed) * 100;
}

export class Simulation {
  score = 0;
  lives = 3;
  level = 1;
  nextLife = 25000;
  bombsMax = 4;
  minesMax = 1;
  subsToClear = 4;
  subsKilled = 0;
  spawned = 0;
  fireCooldown = 40;
  fireDivisor = 100;
  boatX = 265; // left edge, not centre
  boatVel = 0;
  subs: Sub[] = [];
  bombs: Bomb[] = [];
  mines: Mine[] = [];
  birds: Bird[] = [];
  plane: Plane | null = null;
  phase: Phase = 'ready';
  phaseT = 0;
  needStart = true;
  paused = false;
  ticks = 0;
  planeCountdown = 8;

  constructor(readonly random: () => number = Math.random, readonly sound: (name: Sound) => void = () => {}) {
    this.startGame();
  }

  get bombsAvailable() { return this.bombsMax - this.bombs.length; }
  get remaining() { return this.subsToClear - this.subsKilled; }

  startGame() {
    this.score = 0;
    this.lives = 3;
    this.level = 1;
    this.nextLife = 25000;
    this.startLevel();
    this.needStart = true;
  }

  startLevel() {
    [this.minesMax, this.bombsMax, this.subsToClear, this.fireCooldown, this.fireDivisor] = LEVELS[this.level - 1];
    this.subsKilled = this.spawned = this.ticks = 0;
    this.boatX = 265;
    this.boatVel = 0;
    this.subs = []; this.bombs = []; this.mines = []; this.birds = []; this.plane = null;
    this.planeCountdown = 8;
    this.paused = false;
    this.phase = 'ready'; this.phaseT = 0; this.needStart = false;
    for (let i = 0; i < Math.min(MAX_SUBS, this.subsToClear); i++) this.spawnSub();
  }

  beginPlay() {
    if (this.phase !== 'ready') return;
    this.phase = 'playing'; this.phaseT = 0; this.needStart = false;
    this.sound('levelStart');
  }

  private rand(limit: number) { return Math.floor(this.random() * limit); }

  spawnSub() {
    if (this.spawned >= this.subsToClear || this.subs.length >= MAX_SUBS) return;
    // 342d: enter from either side, depth 115..429, speed 1..3.
    const left = this.rand(2) !== 0;
    const offset = this.rand(200);
    // Show the lead sub at the boundary immediately. Stagger the others offshore.
    const x = this.spawned === 0 ? (left ? 0 : WIDTH - 64) : (left ? -offset : WIDTH + offset);
    this.subs.push({ id: ++this.spawned, x, y: 115 + this.rand(HEIGHT - 135),
      vx: (left ? 1 : -1) * (1 + this.rand(3)), frame: left ? 0 : 4, cursor: left ? 2 : 12,
      wait: 0, delay: 0, fire: 30, exploding: 0 });
  }

  steer(side: -1 | 1) {
    if (this.phase !== 'playing' || this.paused) return;
    // WM_KEYDOWN 13b7/13d0: one velocity increment per key press/repeat.
    this.boatVel = Math.max(-3, Math.min(3, this.boatVel + side));
  }

  dropBomb(side: -1 | 1) {
    if (this.phase !== 'playing' || this.paused || this.bombsAvailable <= 0) return;
    this.bombs.push({ x: this.boatX + (side === 1 ? 105 : 0), y: BOMB_START_Y, age: 0, exploding: 0 });
    this.sound('bomb');
  }

  update() {
    if (this.paused) return;
    this.phaseT++;
    if (this.phase === 'ready') {
      if (!this.needStart && this.phaseT >= 50) this.beginPlay();
      return;
    }
    if (this.phase === 'over') return;
    if (this.phase === 'cleared') {
      if (this.phaseT >= 30) { this.level = Math.min(20, this.level + 1); this.startLevel(); }
      return;
    }
    if (this.phase === 'dying') {
      if (this.phaseT >= 5) {
        this.lives--;
        if (this.lives <= 0) { this.phase = 'over'; this.phaseT = 0; this.sound('gameOver'); }
        else this.startLevel();
      }
      return;
    }

    this.ticks++;
    this.boatX += this.boatVel;
    if (this.boatX <= 0 || this.boatX >= WIDTH - BOAT_WIDTH) {
      this.boatX = Math.max(0, Math.min(WIDTH - BOAT_WIDTH, this.boatX));
      this.boatVel = 0;
    }
    this.updateSubs();
    this.updateBombs();
    this.updateMines();
    this.updateSky();
    // Death wins if the final sub and the boat are hit in the same tick.
    if (this.phase === 'playing' && this.remaining === 0) {
      this.phase = 'cleared'; this.phaseT = 0;
      this.sound('levelClear');
    }
  }

  private updateSubs() {
    for (const sub of [...this.subs]) {
      if (sub.exploding) {
        sub.x += sub.vx;
        if (++sub.exploding > 5) {
          this.score += subScore(sub.y, sub.vx);
          this.subsKilled++;
          while (this.score >= this.nextLife) {
            this.lives = Math.min(9, this.lives + 1);
            this.nextLife += 25000; this.sound('extraLife');
          }
          this.subs.splice(this.subs.indexOf(sub), 1);
          this.spawnSub();
        }
        continue;
      }
      if (sub.wait < sub.delay) { sub.wait++; continue; }
      sub.wait = 0;
      // 2280–23b9: all active subs can fire; mine slots return after bursting.
      if (sub.fire <= 0 && this.mines.length < this.minesMax &&
        (Math.abs(sub.x + 32 - (this.boatX + 55)) < 55 || this.rand(this.fireDivisor) === 0)) {
        this.mines.push({ x: sub.x + 32, y: sub.y, exploding: 0, hit: false });
        sub.fire = this.fireCooldown;
      }
      // 23b9–2682: turn through all five poses at the edge, then reverse.
      // The old port mistook the front-on turn pose for a surfaced submarine.
      if (sub.x >= WIDTH - 64) {
        if (sub.cursor === 2) sub.delay = 2;
        if (sub.cursor < 11) { sub.frame = (sub.cursor - 2) / 2; sub.cursor += 2; }
        else { sub.vx = -Math.abs(sub.vx); sub.x += sub.vx; sub.delay = 0; }
      } else if (sub.x <= 0) {
        if (sub.cursor === 12) sub.delay = 2;
        if (sub.cursor > 3) { sub.cursor -= 2; sub.frame = (sub.cursor - 2) / 2; }
        else { sub.vx = Math.abs(sub.vx); sub.x += sub.vx; sub.delay = 0; }
      } else { sub.x += sub.vx; sub.fire--; }
    }
  }

  private updateBombs() {
    for (const bomb of [...this.bombs]) {
      if (bomb.exploding) {
        if (++bomb.exploding > 5) this.bombs.splice(this.bombs.indexOf(bomb), 1);
        continue;
      }
      bomb.y++; bomb.age++;
      const sub = this.subs.find(s => !s.exploding && bomb.x > s.x && bomb.x < s.x + 64 && bomb.y > s.y && bomb.y < s.y + 20);
      if (sub || bomb.y >= BOMB_FLOOR) {
        bomb.exploding = 1;
        if (sub) sub.exploding = 1;
        this.sound('explosion');
      }
    }
  }

  private updateMines() {
    for (const mine of [...this.mines]) {
      if (mine.exploding) {
        if (++mine.exploding > 5) this.mines.splice(this.mines.indexOf(mine), 1);
        continue;
      }
      mine.y -= 2;
      if (mine.y <= MINE_SURFACE) {
        mine.exploding = 1;
        if (mine.x + 3 > this.boatX && mine.x < this.boatX + 104 && this.phase === 'playing') {
          mine.hit = true; this.phase = 'dying'; this.phaseT = 0;
          this.sound('explosion');
        }
      }
    }
  }

  private updateSky() {
    if (this.ticks % 100 === 0) {
      this.sound('ping');
      if (--this.planeCountdown <= 0) {
        this.planeCountdown = 8;
        if (this.remaining <= 5 && !this.plane) this.plane = { x: WIDTH, y: this.rand(61), frame: 0 };
      }
      if (this.birds.length < Math.min(3, 10 - this.minesMax) && this.mines.length + this.birds.length < 10) {
        this.birds.push({ x: -5 - this.rand(20), y: this.rand(81), frame: 0, wait: 0, delay: this.rand(2) });
      }
    }
    if (this.plane) {
      this.plane.x -= 2; this.plane.frame = this.ticks % 4;
      if (this.plane.x < -202) this.plane = null;
    }
    for (const bird of this.birds) {
      if (bird.wait++ < bird.delay) continue;
      bird.wait = 0; bird.x++; bird.frame = (bird.frame + 1) % 4;
      // 3f5b–4037: the shareware plane hitting a bird halves the score.
      if (this.plane && this.plane.x > 0 && this.plane.x - bird.x <= 1 && bird.y + 1 >= this.plane.y && bird.y < this.plane.y + 16) {
        bird.x = WIDTH; this.score = Math.trunc(this.score / 2); this.sound('planeHit');
      }
    }
    this.birds = this.birds.filter(b => b.x < WIDTH);
  }
}
