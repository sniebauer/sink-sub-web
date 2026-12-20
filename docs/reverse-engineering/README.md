# SinkSub executable reconstruction

The repository contains **SINKSUB.EXE v1.1**, its uncompressed Windows Help manual,
and original assets, but no original C/Pascal source. This revision re-reads the
16-bit x86 machine code instead of treating comments in the previous browser port
as proof. `evidence.asm` is reproducible with `python3 tools/recover-source.py`
(Python + Capstone). The same command extracts all 20 level rows into
`src/levels.json`. `npm test` independently checks these rows against the EXE.

Addresses below are **code segment 1 offsets**. Add `0x0a00` for EXE file offsets.
Earlier comments used file offsets without saying so (e.g. `3a3f` meant `1:303f`).
The assembly includes unrelocated import calls; `0:ffff` is not their runtime target.

## What the earlier port got wrong

| System | Executable evidence | Rebuilt behavior |
| --- | --- | --- |
| Submarines | `342d–367e`: eight 40-byte sub slots, random entry edge, depth `115 + floor(random * (height - 135))`, velocity `1 + floor(random * 3)` | Up to eight subs enter from both edges, with speeds 1–3 and fixed depths. |
| Turns | `23b9–2682`: x bounds 0 and 576; bitmap cursor steps through 103, 105, 107, 109, 111; turn delay 2; velocity reverses | Patrol and turn at the edges. The narrow image 107 is a front-on turning pose, not a surfaced sub. No teleporting. |
| Mines | `2280–23b9` decrements `DS:025c` on launch; **`337b` increments it on retirement** | Level table column one limits concurrent mines; it is not a total ammunition budget. Every active sub can fire at its current depth. |
| Fire | `22c9–230a` compares sub and boat centres within 55px, otherwise `floor(random * fireDivisor) == 0`; `23a8` resets cooldown | Near shots plus random distant shots, a 30-update initial cooldown, then the table cooldown. |
| Boat | `13b7/13d0`: increment/decrement velocity once per keyboard message; `2686–273f`: move and clamp left edge to 0..530 | Key presses/repeats change speed; release keeps coasting. An opposite tap can stop the boat. |
| Bombs | `13e9–154b`: launch at boat x or x+105, y=98; `2740`: y += 1 | Bombs visibly leave opposite hull ends. Retain their slot until explosion retirement (`2ce5`). |
| Collisions | `280f–28ad`: bomb anchor strictly inside 64×20 sub box; `3118–31a1`: mine y -= 2; collision at y <= 109 with hull x range | Source collision conditions and movement order, matching the artwork's waterline at 108. |
| Scoring | `2b28–2b71`: `trunc((y-115)/(height-135)*10+1) * abs(vx) * 100` | Depth and individual speed both matter; maximum spawn depth yields 3000 at speed 3. Score after the explosion, once per sub. |
| Reinforcements | `2c29–2c39`: if pre-decrement remaining count >8, reinitialize the destroyed sub slot | Replace cleared slots until the quota is accounted for. |
| Lives | `2b7a–2bb9`: threshold 25000, cap 9; `367f–36e2`: death frames, decrement life, restart current level | Extra lives, same-level retry with retained score, terminal game over, no multiple-life loss from simultaneous mines. |
| Timing | `0e2b–0e87`: 50ms game timer plus 5000ms sonar/sky timer | 50ms fixed browser simulation; sonar every 100 steps. |
| Level limit | `18e1–1926`: unregistered ends after 8; registered progresses to 20, then repeats 20 | Retains the previous browser port's access to all 20 recovered table rows; repeats 20 rather than incrementing a fictitious level 21. |
| Plane | `3b56–3ca2`: three 64px objects, first at 640, banners at +74/+138; `3ca3`: animated plane, static banners | Restore extracted 147/149 banner art; the three plane bitmaps are animation frames. |
| Bird collision | `3f5b–4037`: plane/bird collision plays 170 and divides score by two | Restore this unusual shareware behavior. |

## Evidence limits and deliberate browser adaptations

- This is a **reimplementation**, not an emulator or a native execution parity claim.
  This pass statically inspected the shipped binary and manual; it did not run a
  Windows 3.x reference session. The isolated engine tests verify recovered rules
  and transitions, and browser checks verify the input/display integration.
- The original computes client height as 480 minus Windows caption/menu metrics
  (`0cf0–0cff`). The browser uses the full 640×450 extracted background, with a
  separate 26px HUD. Height-dependent formulas use 450 consistently.
- The native five-second callback also traverses the object update loop. The
  browser keeps simulation at exactly 20Hz without that extra timer update.
- The browser starts on an input-gated ready screen; subsequent ready periods
  are 50 steps and level-clear feedback lasts 30 steps. Native ready text is
  erased by a timer while its world already runs. Pausing on blur and freezing
  modal dialogs prevent hidden-tab deaths and stuck touch controls.
- At each round start, the browser places the first submarine just inside its
  entry edge so movement is visible immediately. Others keep the random offshore
  spacing. All enter facing inward and only animate a turn on the way out.
- Random sample ranges are recovered; default browser randomness is not the
  Borland PRNG. Tests inject a seeded generator for reproducible scenarios.
- Sky objects use separate browser arrays instead of borrowing vacant submarine
  and mine records. The plane's original registration flag and exact slot/timer
  scheduling are not replicated. Their presentation does not block reinforcements.
- The old port already exposed 20 levels. That remains a browser adaptation of
  the shipped shareware executable, not a claim that its default native mode
  exposes all 20. Military-rank/high-score dialogs and registration UI are not ported.
- Keyboard aliases, on-screen buttons, a visible restart/pause/help toolbar,
  browser audio mixing, and explicit simultaneous-death handling are browser UX.
  Original End / Page Down and numeric 1 / 3 remain supported.

## Verification

`npm test` covers source-table bytes, spawns, bidirectional turn traces, per-press
velocity and edge clamps, mine replenishment, delayed bomb reload, scoring and
reinforcements, extra lives, death/clear races, pause, full reset, and the 20-level
transition sequence. The level-transition test deliberately forces explosion
completion; it does not claim an unassisted 20-level playthrough.

`npm run build` typechecks the presentation and engine and builds the production game.
