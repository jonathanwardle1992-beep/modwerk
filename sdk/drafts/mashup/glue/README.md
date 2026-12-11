# MASHUP render glue (first slice)

Clean-room, 11 December 2026: written from PLAN.md, `docs/module-guides/machines.md`, `HOOKS.md` and the base headers, without reading AMIGA's `amiga.c` or the 8 December `mashup.c`. Built on the base flag `MODWERK_MACHINE_OWN_RETRIG` (branch `base/native-flex-own-retrig`).

## What it does

- **The view** (`glue.c`): around stock's START and render, stock sees a plain FLEX track (MASHUP's PTCH, STRT, LEN, RATE, RTRG, RTIM in stock's places; LEN as TIME; RATE on pitch; TSTR and TSNS off), and MASHUP's bytes are put back exactly afterwards.
- **Own retrigs:** at a trig the count comes from MASHUP's RTRG (SRC C) and the interval from its RTIM (SRC D). Before each native render they go into stock's render state; after it the count is taken back, so a countdown carries over. The SPD value stock latches from SRC+8 never reaches stock as a count. With the base flag the base keeps the count; an interval of 0 never arms (#1051).
- **The reverse crawl:** the first slice mirrored the real RATE into the halfword at `0x80000a50 + 64 t + 6`. In ot_emu that halfword backs the lane, so the mirror replaced MASHUP's RTIM with RATE and retrigs ran at RATE's interval; it is removed (11 December 2026).
- `machine.c`: `mashup_start` and `mashup_render` put the pieces together. `msh_stretch()` is a no-op in this slice: until the reader plumbing (sample length, reader position) is settled, a MASHUP track plays as FLEX with MASHUP's layout and its own retrigs. This is enough to check the two fixes on a unit before the stretch is wired.

## Slice 2 (11 December 2026)

- `registration.c`: the `ot_machines` descriptor (signature `MU`, flags PROTECT, SETUP_ALL, START, NATIVE_FLEX, OWN_RETRIG), the START record, and the page: stock's FLEX page cloned at run time, LEN, RTRG, RTIM, STRT and RATE moved to MASHUP's places with stock's ranges and drawing, SPD, GRN, STR and RPT from `modwerk_page_control()`. New tracks start at PTCH 0, LEN 127 (H1), RTRG 0, RTIM 79, SPD 64, GRN 64, STRT 0, RATE 127, STR SYNC, RPT ANCH.
- `../runtime-build.json`: builds these three files into the package `runtime.json` names, with `python3 scripts/source-runtime-package.py --recipe sdk/drafts/mashup/runtime-build.json --output FILE`. It needs the repo's GCC 15 m68k toolchain (WSL); the old `generate.py` and `mashup.c` are not used by it.
- The base branch `base/native-flex-own-retrig` is merged in, so the header has the flag.

## Still not done

- The stretch: `msh_stretch()` is a no-op. The engine needs the sample's length in frames and stock's reader position, which no doc or base API gives. ot_emu found candidates on a stock FLEX track (11 December 2026, not yet on a unit): the sample's length in frames at `*(voice + 4) + 16` (voice + 4 points at the slot's record, 44 bytes a slot; LOOPA 176400, LOOPB 100000), the play start at voice +0x28/+0x30/+0x40 and the play end at +0x2c/+0x34/+0x3c (both after STRT and LEN), and the reader at voice +0x44 (frames from the sample's start, +0x48 a copy, +0x50 likely its fraction), with voice = `0x800049d8 + 168 t`. Jannik's reader-plumbing answer should still confirm them.
- Retrig-repeat detection for `msh_repeat`, and the stock sample pool on MASHUP's row (no POOL flag: the track's double tap is expected to open stock's pool; check it).

## Hypotheses, checked in ot_emu (11 December 2026, emulator only; the unit still has to confirm)

| | Hypothesis | Result |
| --- | --- | --- |
| H1 | LEN mode byte 1 is TIME | Confirmed on stock FLEX: SRC SETUP shows TIME, and the play end becomes (LEN + 1) / 4 steps (LEN 0, 16, 32: 1378, 23428, 45478 frames at 120 BPM). LEN 127 is 32 steps, so a longer sample is cut there. |
| H2 | `0x400aae0c` holds one long per RTIM value | False. It is an exponential table, 48 entries an octave. Render state +24 is `table[4 RTIM - 48 k] << k`, exact at RTIM 31 (1/32), 43 (1/16), 79 (1/2) and 91 (1.0), and within 2 at 47 and 63 (stock keeps lower bits). `msh_retrig_interval()` computes that now. |
| H3 | the crawl is the DSP reading slot 3 as RATE | The mirror was harmful (above) and is removed. Reverse RATE: see the emulator report for the reader's speed. |
| H4 | stock runs the count down between renders, or not | Stock does not count +4 down: +4 holds the RTRG target halfword (0x0400 for four repeats) and is zeroed when the run ends; +8 counts repeats up; +12 is a phase, +28 its step a frame, and a repeat restarts the reader when the phase passes +24. |

## Host and ColdFire checks

- `gcc -std=c11 -Wall -Wextra test_glue.c && ./a.out`: the view, its exact restore on both pings and all eight tracks, own retrigs (target, the measured interval formula, the end of a run, RTRG 0, interval 0), the halfwords behind the lane left alone, and a lane that is not the track's. All pass (11 December 2026, after the emulator fixes).
- `m68k-linux-gnu-gcc -mcpu=54455 -Os -ffreestanding -c glue.c machine.c`: builds, 834 bytes of text, no libgcc calls.
