# SinkSub — browser reconstruction

A playable TypeScript/canvas reconstruction of **SinkSub for Windows v1.1**
(Anders Wihlborg, 1993), using the original executable's graphics, sounds,
level tables, and recovered gameplay rules.

The original files are in `original/`. There is no original high-level source in
this checkout. This is a reimplementation, not an emulator; see
[the reconstruction notes](docs/reverse-engineering/README.md) for code addresses,
corrected assumptions, verification, and remaining differences.

## Play

- **Enter** or click the game to begin.
- **← / →** changes boat speed. It coasts after release; tap the opposite arrow to brake.
- **Z / X** or **End / Page Down** drops a bomb off the left / right hull.
- **, / .**, numeric **1 / 3**, and **Space / ↓** are also supported.
- **N / F2** starts a new game at any time. **P** pauses, **M** toggles sound, **F1** shows help.
- On-screen steering and bomb buttons support mouse, keyboard, and simultaneous touch.

Lead moving submarines: bombs sink slower than enemy mines rise. Bombs reload
after exploding. Clear every submarine to advance; losing a life restarts the
current level while retaining your score. Each 25,000 points earns a life (up to
nine). The browser offers all 20 recovered level configurations; level 20 repeats.

The game automatically pauses when its window loses focus. Press Resume or P to
continue. It works standalone and reports its level to the Old Games iframe shell.

## Develop and verify

```sh
npm install
npm run dev       # http://localhost:5180
npm test          # recovered rules and full lifecycle regression checks
npm run build     # TypeScript check + production build to dist/
```

Recover the machine-code evidence and exact level data with Python + Capstone:

```sh
python3 tools/recover-source.py
```

Regenerate the original art and sounds with icoutils and Pillow installed:

```sh
python3 tools/extract-assets.py
```

The existing Cloudflare deployment configuration remains in place. Build command:
`npm run build`; static output: `dist`; configured Node version: 20. Local changes
are not published until deployed or pushed through the existing deployment flow.

The original shareware files are retained for provenance. All rights to the
original game, artwork, and sounds remain with their author.
