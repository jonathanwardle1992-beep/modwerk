# Timestrx testing

Record what you ran, on which build and which unit, and what you saw. "Not tested" is a valid answer; never write a result you did not observe, and keep emulator runs apart from hardware ones.

## Host

8 December 2026, WSL (Ubuntu, gcc 15.2, m68k-elf-gcc): `python3 -B verify.py`, all 26 checks passed. These are the engine in `timestrx.c` compiled for the host, `timestrx_core.s` against its source, and `test_timestrx.py` (the cycle scheduler model, 10 tests). The engine covers the cycle and RTIM clamp, the stretch, ANCH and ROLL repeats, the 96-frame crossfade, HARD and ZERO. It does not cover the START and render glue, the page, the machine list or the sample pool: those need the base.

## Build

8 December 2026: `node scripts/module-dev.mjs timestrx --build-only --out …` in WSL, from the source on branch `module/timestrx`.

- Package: module `0c692aa5`, 12,528 bytes on disk. It has 11,796 bytes of code and data (the Octatrack base allows 256 KiB), 1,868 of bss (13,664 in all, of 512 KiB), 126 relocations (of 2,048), 2 hooks (`ot_machines` and `ot_machine_starts`, order 72) and no stock-code sites.
- It is kept outside the checkout, at `C:\Users\Roy Walker\modwerk-builds\timestrx-private\timestrx-0.1.0-dev.mwrm`. Never commit it.
- On Windows, build in WSL with WSL's own Node (`node scripts/module-dev.mjs …`). WSL's `npm` is the Windows one: it runs Windows Python, which has no ColdFire tools and fails with a `charmap` error.

## Before the first trial: what is known to be missing

**Today's base clears the retrig count on this kind of track.** On every render call of a NATIVE_FLEX machine, the base sets the track's RTRG count to 0 (`sdk/machines/octatrack/elekloader/machine_registry.c`, `mw_source_render_impl`). It does that to stop a stale-retrig DSP crash (#1051). Stock repeats a FLEX note inside its own render, not through START, and Timestrx watches for that: it sees a repeat as the reader jumping back. But with the count at 0, stock never repeats. **So on today's base RTRG should do nothing on a Timestrx track.** Step 4 below checks that. Making retrigs work needs a base change, owner-reviewed: a flag that lets a NATIVE_FLEX machine keep a retrig count it computed itself.

## First unit trial (not run yet)

You need the Octatrack connected over USB, on a Modwerk base that AMIGA runs on (it has the machine table, START dispatch and NATIVE_FLEX). Run the commands in PowerShell from the repository folder. The trial loads into RAM only, and a power cycle undoes it.

1. **Check the unit and load the module for 30 minutes:**
   ```
   npm run unit -- status
   npm run device -- try "C:\Users\Roy Walker\modwerk-builds\timestrx-private\timestrx-0.1.0-dev.mwrm" --seconds 1800
   ```
   Note the verdict line it prints. A crash or stall there ends the trial: write it down and stop.
2. **Make a Timestrx track.**
   - Make a new Part, or use a spare one.
   - On T1, open SRC SETUP and choose TIMESTRX in the machine list. Press YES.
   - Double-tap T1 and pick a Flex sample: a drum loop of one or two bars, with LOOP off.
   - Put a trig on step 1 of a 16-step pattern at 120 BPM. Press PLAY.
   - SRC SETUP should read RPT ANCH, SPD 64, STR SYNC, GRN 64. SRC E and F should read stock's RTRG and RTIM.
3. **The stretch.** Listen at each setting and note what you hear.
   - Set STR to ON, SPD 64, PTCH 0. It should sound exactly like plain FLEX.
   - SPD 32: half speed at the same pitch, with a flutter at the cycle.
   - SPD 64 with PTCH +12: an octave up at the same length.
   - Sweep GRN from 0 to 127 with SPD 32. The flutter should run from a buzz at GRN 0 to a stutter at 127.
   - Try STR HARD and then ZERO against ON, at GRN 0 and at GRN 64. HARD should be brighter and clickier. ZERO should be softer, with fewer clicks.
   - Try STR SYNC on a sample whose ORIGINAL TEMPO is set in the audio editor: change the project tempo, and the loop should follow it.
4. **The retrig proof.**
   - On the step-1 trig, set SPD 32 and RPT ANCH. On SRC, set RTRG 4 (E) and RTIM 1/16 (F).
   - On today's base, expect no repeats at all: one stretched note per trig. Write down whether you hear repeats.
   - If you do hear repeats, the base keeps the retrig count after all. Then check:
     - ANCH: four identical half-speed repeats, each starting from the trig's start.
     - Set RPT to ROLL: each repeat goes on from where the last one got to, so the four are different.
5. **RTIM shorter than GRN (only if step 4 gave repeats).**
   - Set GRN 127 (94 ms) and RTIM 1/32 (about 31 ms at 120 BPM). Timestrx then clamps the cycle to the time between repeats, so every repeat still flutters.
   - The alternative is a "GRN sync" mode that follows the tempo instead. It is not built. Note which of the two you would rather have.
6. **A slice and RATE backwards.**
   - Turn SLIC on with a sliced sample and play SPD 32: the stretch should stay inside the slice.
   - Set RATE below 0 (backwards): the stretch should follow it.
7. **Undo it.** Let the trial end, or power-cycle the unit. Then check that T1 opens as FLEX and the project plays as before.

Write here, for each step: the date, the base build, package `0c692aa5`, and what you heard or saw.

## On the unit

Not tested.

## Stock flows

Not tested. List the stock flows you compared with and without the module (docs/module-guides/README.md, Leave stock flows alone).

## Performance

Not measured. Listing it needs evidence/performance.json: `npm run perf:audit -- template coldfire` (docs/MODULE_PERFORMANCE.md). Measure the price once it plays: `npm run device:price -- --curve T1,T3,T6,T7 <package>`.
