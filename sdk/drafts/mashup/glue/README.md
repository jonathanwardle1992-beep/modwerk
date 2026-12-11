# MASHUP render glue (first slice)

Clean-room, 11 December 2026: written from PLAN.md, `docs/module-guides/machines.md`, `HOOKS.md` and the base headers, without reading AMIGA's `amiga.c` or the 8 December `mashup.c`. Built on the base flag `MODWERK_MACHINE_OWN_RETRIG` (branch `base/native-flex-own-retrig`).

## What it does

- **The view** (`glue.c`): around stock's START and render, stock sees a plain FLEX track (MASHUP's PTCH, STRT, LEN, RATE, RTRG, RTIM in stock's places; LEN as TIME; RATE on pitch; TSTR and TSNS off), and MASHUP's bytes are put back exactly afterwards.
- **Own retrigs:** at a trig the count comes from MASHUP's RTRG (SRC C) and the interval from its RTIM (SRC D). Before each native render they go into stock's render state; after it the count is taken back, so a countdown carries over. The SPD value stock latches from SRC+8 never reaches stock as a count. With the base flag the base keeps the count; an interval of 0 never arms (#1051).
- **The reverse crawl:** after each render the real RATE goes into the DSP's SRC slot 3 halfword, where MASHUP keeps RTIM.
- `machine.c`: `mashup_start` and `mashup_render` put the pieces together. `msh_stretch()` is a no-op in this slice: until the reader plumbing (sample length, reader position) is settled, a MASHUP track plays as FLEX with MASHUP's layout and its own retrigs. This is enough to check the two fixes on a unit before the stretch is wired.

## Slice 2 (11 December 2026)

- `registration.c`: the `ot_machines` descriptor (signature `MU`, flags PROTECT, SETUP_ALL, START, NATIVE_FLEX, OWN_RETRIG), the START record, and the page: stock's FLEX page cloned at run time, LEN, RTRG, RTIM, STRT and RATE moved to MASHUP's places with stock's ranges and drawing, SPD, GRN, STR and RPT from `modwerk_page_control()`. New tracks start at PTCH 0, LEN 127 (H1), RTRG 0, RTIM 79, SPD 64, GRN 64, STRT 0, RATE 127, STR SYNC, RPT ANCH.
- `../runtime-build.json`: builds these three files into the package `runtime.json` names, with `python3 scripts/source-runtime-package.py --recipe sdk/drafts/mashup/runtime-build.json --output FILE`. It needs the repo's GCC 15 m68k toolchain (WSL); the old `generate.py` and `mashup.c` are not used by it.
- The base branch `base/native-flex-own-retrig` is merged in, so the header has the flag.

## Still not done

- The stretch: `msh_stretch()` is a no-op. The engine needs the sample's length in frames and stock's reader position, which no doc or base API gives: Jannik's reader-plumbing answer, or an emulator session that finds them.
- Retrig-repeat detection for `msh_repeat`, and the stock sample pool on MASHUP's row (no POOL flag: the track's double tap is expected to open stock's pool; check it).

## Hypotheses to check first (emulator, then unit)

| | Hypothesis | Check |
| --- | --- | --- |
| H1 | LEN mode byte 1 is TIME | LEN on SRC B shortens a note |
| H2 | `0x400aae0c` holds one long per RTIM value | on a stock FLEX track, render state +24 equals the table entry for its RTIM at 1/16, 1/32 and 1 step |
| H3 | the crawl is the DSP reading slot 3 as RATE | RATE backwards on a MASHUP track plays at normal speed |
| H4 | stock runs the count down between renders, or not | with RTRG 4, RTIM 1/16: four repeats, then none |

## Host and ColdFire checks

- `gcc -std=c11 -Wall -Wextra test_glue.c && ./a.out`: the view, its exact restore on both pings and all eight tracks, own retrigs (count, interval, countdown, RTRG 0, interval 0), the RATE mirror, and a lane that is not the track's. All pass (11 December 2026).
- `m68k-linux-gnu-gcc -mcpu=54455 -Os -ffreestanding -c glue.c machine.c`: builds, 834 bytes of text, no libgcc calls.
