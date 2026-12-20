# Rebuild verification — 2026-09-07

- `npm test`: **15 passed, 0 failed, 0 skipped**. Includes 20 seeded runs of
  4,000 simulation steps each and the transition sequence through all 20 table rows.
- `npm run build`: TypeScript and Vite production build passed.
- `git diff --check`: passed.
- Chrome browser runtime log: **0 errors, 0 warnings** during the checks.
- Keyboard playthrough, using a seeded random stream and an accelerated browser
  clock but **only ordinary UI/keyboard inputs**: cleared level 1, entered level 2,
  **4,000 points, all 3 lives retained**. No direct game-state mutations.
- Pause: compared complete canvas pixels before and after five simulated seconds;
  world stayed identical after the pause overlay rendered.
- Help: opened and closed, visually inspected with all instructions inside the dialog.
- Sound: toolbar toggles and ARIA state verified. This verifies controls and asset
  decoding, not a listening comparison against Windows audio playback.
- Actual emulated touch events: held steering and bombing simultaneously, then
  released both; no stuck pointer state.
- Portrait **390×844**: canvas **390×290.0625**, no horizontal overflow.
- Landscape **844×390**: canvas **422.171875×313.984375**, controls fully visible,
  no overflow. Both preserve the 640:476 display aspect ratio.
- Focus loss during play pauses the game. The level-ready countdown also supports
  pause/resume so a background window cannot silently start the next round.

Local audit scripts and screenshots are in `output/playwright/` (gitignored).
The source reconstruction and regression tests are retained in the repository.
The build has not been published. Native Windows execution was not performed;
see `README.md` in this directory for the exact scope and differences.
