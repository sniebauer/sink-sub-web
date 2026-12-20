// Browser presentation and input. Gameplay lives in the independently tested engine.
import { loadSprites, type Sprites } from './sprites';
import { reportReady, reportTitle } from './embed';
import { initAudio, unlockAudio, play, toggleMute } from './audio';
import { Simulation, WIDTH as W, HEIGHT as PLAY_H, STEP_MS, BOAT_Y, type Plane, type Sub } from './engine';

const BAR_H = 26;
const FONT = "'W95FA', 'MS Sans Serif', Tahoma, sans-serif";
const py = (y: number) => BAR_H + y;
interface Hit { id: string; x: number; y: number; w: number; h: number; }

const MENUS: { id: string; label: string; items: { label: string; action: string }[] }[] = [
  { id: 'game', label: 'Game', items: [
    { label: 'New Game', action: 'new' },
    { label: 'Pause', action: 'pause' },
    { label: 'Sound', action: 'mute' },
  ] },
  { id: 'help', label: 'Help', items: [
    { label: 'Controls', action: 'controls' },
    { label: 'About', action: 'about' },
  ] },
];

class Game extends Simulation {
  isTouch = false;
  muted = false;
  openMenu: string | null = null;
  overlay: 'controls' | 'about' | null = null;
  menuHits: Hit[] = [];
  itemHits: Hit[] = [];

  constructor(readonly ctx: CanvasRenderingContext2D, readonly s: Sprites) {
    super(Math.random, play);
  }

  menuAction(action: string) {
    this.openMenu = null;
    switch (action) {
      case 'new': this.overlay = null; this.startGame(); this.beginPlay(); break;
      case 'pause':
        if (this.phase !== 'over' && !(this.phase === 'ready' && this.needStart)) this.paused = !this.paused;
        break;
      case 'controls': this.overlay = 'controls'; break;
      case 'about': this.overlay = 'about'; break;
      case 'mute': this.muted = toggleMute(); break;
    }
  }

  keydown(code: string, repeat = false) {
    if (this.overlay) { if (['Enter', 'Escape', 'Space', 'F1'].includes(code)) this.overlay = null; return; }
    if (code === 'Escape') { this.openMenu = null; return; }
    if (code === 'F1') { this.overlay = 'controls'; return; }
    if (this.openMenu) return;
    if (['KeyN', 'F2'].includes(code)) { if (!repeat) this.menuAction('new'); return; }
    if (code === 'KeyP') { if (!repeat) this.menuAction('pause'); return; }
    if (code === 'KeyM') { if (!repeat) this.menuAction('mute'); return; }
    const keys = ['ArrowLeft', 'ArrowRight', 'ArrowDown', 'KeyA', 'KeyD', 'KeyZ', 'KeyX',
      'Comma', 'Period', 'Numpad1', 'Numpad3', 'End', 'PageDown', 'Space', 'Enter'];
    if (!keys.includes(code)) return;
    if (this.paused) return;
    if (this.phase === 'over') { if (repeat) return; this.startGame(); }
    if (this.phase === 'ready') this.beginPlay();
    switch (code) {
      case 'ArrowLeft': case 'KeyA': this.steer(-1); break;
      case 'ArrowRight': case 'KeyD': this.steer(1); break;
      case 'KeyZ': case 'Comma': case 'Numpad1': case 'End': this.dropBomb(-1); break;
      case 'KeyX': case 'Period': case 'Numpad3': case 'PageDown': this.dropBomb(1); break;
      case 'Space': case 'ArrowDown': this.dropBomb(this.boatVel >= 0 ? 1 : -1); break;
    }
  }

  pointer(cx: number, cy: number): boolean {
    if (this.overlay) { this.overlay = null; return true; }
    if (this.openMenu) {
      for (const h of this.itemHits) if (inHit(h, cx, cy)) { this.menuAction(h.id); return true; }
      for (const h of this.menuHits) if (inHit(h, cx, cy)) { this.openMenu = h.id; return true; }
      this.openMenu = null;
      return true;
    }
    if (cy < BAR_H) {
      for (const h of this.menuHits) if (inHit(h, cx, cy)) { this.openMenu = h.id; return true; }
      return true;
    }
    return false;
  }

  update() {
    if (this.overlay || this.openMenu) return;
    super.update();
  }

  draw() {
    const c = this.ctx, s = this.s;
    c.imageSmoothingEnabled = false;
    c.drawImage(s.bg, 0, py(0));
    for (const b of this.birds) c.drawImage([s.bird0, s.bird1, s.bird2, s.bird0][b.frame], b.x, py(b.y));
    if (this.plane) this.drawPlane(this.plane);
    for (const sub of this.subs) this.drawSub(sub);
    for (const mine of this.mines) {
      if (!mine.exploding) c.drawImage(s.mine, mine.x, py(mine.y));
      else if (mine.hit) this.drawExplosion(mine.x - 34, mine.y - 5, mine.exploding);
    }
    for (const bomb of this.bombs) {
      if (bomb.exploding) this.drawExplosion(bomb.x - 34, bomb.y - 5, bomb.exploding);
      else c.drawImage([s.bomb0, s.bomb1, s.bomb2, s.bomb0][bomb.age % 4], bomb.x, py(bomb.y));
    }
    if (this.phase === 'dying') {
      // The native handle table skips unused bitmap 135: 131, 131, 133, 137, 139.
      const frame = [s.boat_die0, s.boat_die0, s.boat_die1, s.boat_die3, s.boat_die4][Math.min(4, this.phaseT)];
      c.drawImage(frame, this.boatX, py(BOAT_Y));
    } else if (this.phase !== 'over') c.drawImage(s.boat, this.boatX, py(BOAT_Y));

    if (this.phase === 'ready') {
      this.centerText(s.text_ready);
      this.caption(this.needStart ? (this.isTouch ? 'Tap the game or a control to start' : 'Press Enter or an arrow to start') : `Level ${this.level} · Get ready`);
    }
    if (this.phase === 'over') { this.centerText(s.text_over); this.caption(`Score ${this.score.toLocaleString()} · Press Enter to play again`); }
    if (this.phase === 'cleared') this.caption(`Level ${this.level} cleared!`, 225);
    if (this.paused) { this.centerText(s.text_pause); this.caption('Press P or Resume to continue'); }
    this.drawBar();
    if (this.openMenu) this.drawDropdown();
    if (this.overlay) this.drawOverlay();
  }

  drawExplosion(x: number, y: number, age: number) {
    const frame = [this.s.boom0, this.s.boom0, this.s.boom1, this.s.debris, this.s.blast_end][Math.min(4, age - 1)];
    this.ctx.drawImage(frame, x, py(y));
  }

  drawPlane(p: Plane) {
    this.ctx.drawImage([this.s.plane0, this.s.plane1, this.s.plane2, this.s.plane0][p.frame], p.x, py(p.y));
    this.ctx.drawImage(this.s.banner0, p.x + 74, py(p.y));
    this.ctx.drawImage(this.s.banner1, p.x + 138, py(p.y));
  }

  drawSub(sub: Sub) {
    if (sub.exploding) { this.drawExplosion(sub.x, sub.y, sub.exploding); return; }
    // Resource 103 faces RIGHT; 105/107/109 are its turning poses; 111 faces LEFT.
    this.ctx.drawImage([this.s.sub_l, this.s.sub2_r, this.s.sub_dive, this.s.sub2_l, this.s.sub_r][sub.frame], sub.x, py(sub.y));
  }

  centerText(img: HTMLImageElement) {
    this.ctx.drawImage(img, (W - img.width) / 2, py(PLAY_H / 2));
  }

  caption(text: string, y = 265) {
    const c = this.ctx;
    c.font = `16px ${FONT}`; c.textAlign = 'center'; c.textBaseline = 'middle';
    c.fillStyle = '#fff'; c.fillText(text, W / 2, py(y));
    c.textAlign = 'left';
  }

  drawBar() {
    const c = this.ctx, s = this.s;
    c.fillStyle = '#c0c0c0'; c.fillRect(0, 0, W, BAR_H);
    c.fillStyle = '#808080'; c.fillRect(0, BAR_H - 1, W, 1);
    c.textBaseline = 'middle';
    c.font = `14px ${FONT}`;
    this.menuHits = [];
    let mx = 8;
    for (const m of MENUS) {
      const w = c.measureText(m.label).width;
      if (this.openMenu === m.id) { c.fillStyle = '#000080'; c.fillRect(mx - 4, 2, w + 8, BAR_H - 4); c.fillStyle = '#fff'; }
      else c.fillStyle = '#000';
      c.fillText(m.label, mx, BAR_H / 2 + 1);
      this.menuHits.push({ id: m.id, x: mx - 4, y: 0, w: w + 8, h: BAR_H });
      mx += w + 18;
    }
    const midY = BAR_H / 2;
    let x = 125;
    const icon = (img: HTMLImageElement, h: number) => {
      const w = (img.width / img.height) * h;
      c.drawImage(img, x, Math.round(midY - h / 2), w, h); x += w + 4;
    };
    const num = (v: number) => {
      c.fillStyle = '#d00000'; c.font = `bold 15px ${FONT}`;
      const t = String(v); c.fillText(t, x, midY + 1); x += c.measureText(t).width + 12;
    };
    const lbl = (t: string) => {
      c.fillStyle = '#000'; c.font = `14px ${FONT}`;
      c.fillText(t, x, midY + 1); x += c.measureText(t).width + 5;
    };
    icon(s.boat, 13); num(this.lives);
    icon(s.sub_l, 13); num(Math.max(0, this.remaining));
    icon(s.icon_bomb, 12); num(this.bombsAvailable);
    lbl('Level'); num(this.level);
    lbl('Score'); num(this.score);
  }

  drawDropdown() {
    const c = this.ctx;
    const menu = MENUS.find((m) => m.id === this.openMenu)!;
    const anchor = this.menuHits.find((h) => h.id === menu.id)!;
    c.font = `13px ${FONT}`;
    const itemH = 18, padX = 18;
    const w = Math.max(90, ...menu.items.map((it) => c.measureText(it.label).width + padX * 2));
    const x = anchor.x, y0 = BAR_H;
    const h = menu.items.length * itemH + 4;
    c.fillStyle = '#c0c0c0'; c.fillRect(x, y0, w, h);
    c.fillStyle = '#fff'; c.fillRect(x, y0, w, 1); c.fillRect(x, y0, 1, h);
    c.fillStyle = '#000'; c.fillRect(x + w - 1, y0, 1, h); c.fillRect(x, y0 + h - 1, w, 1);
    this.itemHits = [];
    c.textBaseline = 'middle';
    menu.items.forEach((it, i) => {
      const iy = y0 + 2 + i * itemH;
      let label = it.label;
      if (it.action === 'pause') label = this.paused ? 'Resume' : 'Pause';
      if (it.action === 'mute') label = this.muted ? 'Sound: Off' : 'Sound: On';
      c.fillStyle = '#000';
      c.fillText(label, x + padX, iy + itemH / 2);
      this.itemHits.push({ id: it.action, x, y: iy, w, h: itemH });
    });
  }

  drawOverlay() {
    const c = this.ctx;
    const lines = this.overlay === 'controls'
      ? ['← / →  Change speed; tap the opposite arrow to brake.',
         'End / Page Down or Z / X  Bomb left / right.',
         'Space  Bomb in your direction of travel.',
         'F2 / N  New game    P  Pause    M  Sound', '',
         'Lead moving subs: bombs sink slower than mines rise.',
         'Bombs reload after exploding. Sink every sub to advance.',
         '25,000 points earns a life. Each death restarts the level.',
         'Enter, Escape, or click to close.']
      : ['SinkSub for Windows', 'Anders Wihlborg, 1993', '',
         'Browser reconstruction from the original executable',
         'and its extracted artwork and sound effects.', '',
         '20 recovered level configurations.',
         'Enter, Escape, or click to close.'];
    const bw = 430, bh = 244, bx = (W - bw) / 2, by = py(120);
    c.fillStyle = 'rgba(0,0,0,0.35)'; c.fillRect(0, BAR_H, W, PLAY_H);
    c.fillStyle = '#c0c0c0'; c.fillRect(bx, by, bw, bh);
    c.fillStyle = '#fff'; c.fillRect(bx, by, bw, 2); c.fillRect(bx, by, 2, bh);
    c.fillStyle = '#000'; c.fillRect(bx + bw - 2, by, 2, bh); c.fillRect(bx, by + bh - 2, bw, 2);
    c.fillStyle = '#000080'; c.fillRect(bx + 3, by + 3, bw - 6, 20);
    c.fillStyle = '#fff'; c.font = `bold 13px ${FONT}`; c.textBaseline = 'middle';
    c.fillText(this.overlay === 'controls' ? 'Controls' : 'About SinkSub', bx + 8, by + 13);
    c.fillStyle = '#000'; c.font = `13px ${FONT}`; c.textBaseline = 'alphabetic';
    lines.forEach((ln, i) => c.fillText(ln, bx + 20, by + 48 + i * 18));
  }
}

function inHit(h: Hit, x: number, y: number) {
  return x >= h.x && x <= h.x + h.w && y >= h.y && y <= h.y + h.h;
}

async function main() {
  const canvas = document.getElementById('game') as HTMLCanvasElement;
  const ctx = canvas.getContext('2d');
  if (!ctx) throw new Error('This browser does not support the game canvas.');
  const [sprites] = await Promise.all([loadSprites(), document.fonts.load('14px W95FA').catch(() => [])]);
  const game = new Game(ctx, sprites);
  game.isTouch = window.matchMedia('(pointer: coarse)').matches;
  initAudio().catch(() => { /* Audio is optional; the game remains playable. */ });
  reportReady();
  document.getElementById('loading')!.hidden = true;

  const status = document.getElementById('status')!;
  const pause = document.getElementById('pause')!;
  const sound = document.getElementById('sound')!;
  let summary = '';
  const sync = () => {
    reportTitle(game.phase === 'over' ? 'Game Over' : `Level ${game.level}`);
    const next = `Level ${game.level} · Score ${game.score} · ${game.lives} lives · ${game.remaining} submarines · ${game.paused ? 'Paused' : game.phase}`;
    if (next !== summary) { status.textContent = next; summary = next; }
    pause.textContent = game.paused ? 'Resume' : 'Pause';
    pause.setAttribute('aria-pressed', String(game.paused));
    sound.textContent = game.muted ? 'Sound off' : 'Sound on';
    sound.setAttribute('aria-pressed', String(!game.muted));
  };
  window.addEventListener('keydown', e => {
    if (e.ctrlKey || e.metaKey || e.altKey) return;
    if (e.target instanceof HTMLButtonElement && ['Space', 'Enter'].includes(e.code)) return;
    if (['ArrowLeft', 'ArrowRight', 'ArrowDown', 'Space', 'End', 'PageDown', 'F1', 'F2'].includes(e.code)) e.preventDefault();
    unlockAudio(); game.keydown(e.code, e.repeat);
  });
  canvas.addEventListener('pointerdown', e => {
    unlockAudio(); canvas.focus();
    const r = canvas.getBoundingClientRect();
    const x = (e.clientX - r.left) * canvas.width / r.width;
    const y = (e.clientY - r.top) * canvas.height / r.height;
    if (game.pointer(x, y)) return;
    if (game.phase === 'ready' || game.phase === 'over') game.keydown('Enter');
    else game.dropBomb(x < W / 2 ? -1 : 1);
  });
  const releases = new Set<() => void>();
  // Pointer capture permits simultaneous steering + bombing on a touch screen.
  const bindHold = (id: string, code: string) => {
    const button = document.getElementById(id)!;
    let timer: ReturnType<typeof setInterval> | undefined;
    let pointer: number | null = null;
    const release = () => { clearInterval(timer); timer = undefined; pointer = null; button.classList.remove('held'); };
    releases.add(release);
    button.addEventListener('pointerdown', e => {
      e.preventDefault(); if (pointer !== null) return;
      pointer = e.pointerId; button.setPointerCapture(e.pointerId); button.classList.add('held');
      unlockAudio(); game.keydown(code);
      timer = setInterval(() => game.keydown(code, true), 150);
    });
    for (const type of ['pointerup', 'pointercancel', 'lostpointercapture']) button.addEventListener(type, release);
    button.addEventListener('click', e => { if (e.detail === 0) { unlockAudio(); game.keydown(code); } });
  };
  bindHold('btn-left', 'ArrowLeft'); bindHold('btn-right', 'ArrowRight');
  bindHold('btn-bl', 'KeyZ'); bindHold('btn-br', 'KeyX');
  for (const [id, action] of [['new-game', 'new'], ['pause', 'pause'], ['sound', 'mute'], ['help', 'controls']]) {
    document.getElementById(id)!.addEventListener('click', () => { unlockAudio(); game.menuAction(action); sync(); });
  }
  const suspend = () => {
    releases.forEach(release => release());
    if (game.phase !== 'over' && !(game.phase === 'ready' && game.needStart)) game.paused = true;
    sync();
  };
  window.addEventListener('blur', suspend);
  document.addEventListener('visibilitychange', () => { if (document.hidden) suspend(); });

  // A hidden tab cannot accumulate time or consume lives on its return.
  let acc = 0, last = performance.now();
  function frame(now: number) {
    const elapsed = Math.min(now - last, 200); last = now;
    if (!document.hidden && !game.paused && !game.overlay && !game.openMenu) {
      acc += elapsed;
      while (acc >= STEP_MS) { game.update(); acc -= STEP_MS; }
    } else acc = 0;
    game.draw(); sync(); requestAnimationFrame(frame);
  }
  game.draw(); sync(); requestAnimationFrame(frame);
}

main().catch(error => {
  const loading = document.getElementById('loading')!;
  loading.hidden = false;
  loading.textContent = 'The game could not load. Reload the page to try again.';
  console.error(error);
});
