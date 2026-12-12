# MASHUP render glue

Clean-room, 11 December 2026: written from PLAN.md, `docs/module-guides/machines.md`, `HOOKS.md` and the base headers, without reading AMIGA's `amiga.c` or the 8 December `mashup.c`. Built on the base flag `MODWERK_MACHINE_OWN_RETRIG` (branch `base/native-flex-own-retrig`).

## What it does

- **The view** (`glue.c`): around stock's START and render, stock sees a plain FLEX track (MASHUP's PTCH, STRT, LEN, RATE, RTRG, RTIM in stock's places; LEN as TIME; RATE on pitch; TSTR and TSNS off), and MASHUP's bytes are put back exactly afterwards.
- **Own retrigs:** at a trig the count comes from MASHUP's RTRG (SRC C) and the interval from its RTIM (SRC D). Before each native render they go into stock's render state; after it the count is taken back, so a countdown carries over. The SPD value stock latches from SRC+8 never reaches stock as a count. With the base flag the base keeps the count; an interval of 0 never arms (#1051).
- **The reverse crawl:** the first slice mirrored the real RATE into the halfword at `0x80000a50 + 64 t + 6`. In ot_emu that halfword backs the lane, so the mirror replaced MASHUP's RTIM with RATE and retrigs ran at RATE's interval; it is removed (11 December 2026).
- `machine.c`: `mashup_start` and `mashup_render` put the pieces together: after stock's START, `msh_stretch_trig()`; after each native render, `msh_stretch()` (slice 3).

## Slice 2 (11 December 2026)

- `registration.c`: the `ot_machines` descriptor (signature `MU`, flags PROTECT, POOL, SETUP_ALL, START, NATIVE_FLEX, OWN_RETRIG), the START record, and the page: stock's FLEX page cloned at run time, LEN, RTRG, RTIM, STRT and RATE moved to MASHUP's places with stock's ranges and drawing, SPD, GRN, STR and RPT from `modwerk_page_control()`. New tracks start at PTCH 0, LEN 127 (H1), RTRG 0, RTIM 91 (one step: 125 ms at 120 BPM), SPD 64, GRN 64, STRT 0, RATE 127, STR SYNC, RPT ANCH.
- `../runtime-build.json`: builds these three files into the package `runtime.json` names, with `python3 scripts/source-runtime-package.py --recipe sdk/drafts/mashup/runtime-build.json --output FILE`. It needs the repo's GCC 15 m68k toolchain (WSL); the old `generate.py` and `mashup.c` are not used by it.
- The base branch `base/native-flex-own-retrig` is merged in, so the header has the flag.

## Slice 3: the stretch (11 December 2026)

`stretch.c` connects `../engine.c` to stock's FLEX reader. What it relies on was measured in ot_emu (development twin of OS 1.40C, emulator only) and is written at the top of `stretch.c`:

- **The packet.** Each render call appends one packet at the packer cursor (`0x80001c80`): four header longs, then the **source frames** stock read, a left and a right long each, the sample in the high half. Header +0 is `(output samples << 8) | frames`, +8 the reader's speed in Q26. So the packet holds frames, not output samples (16 at PTCH 0, 18 or 19 two semitones up), and the DSP resamples them.
- **Pitch** for `msh_advance` is the header's speed (Q26 to Q16), negative when the voice's +0x24 halfword is (backwards). The reader is voice +0x44 (the next frame stock reads, +0x48 a copy); the note is +0x28 to +0x2c − 1 (after STRT, LEN and slices).
- **Restart:** `e->target` goes into +0x44 and +0x48 after the render, so the next packet starts there; START is never called again. **Over:** the voice's playing byte is cleared, as stock's own end does.
- **Fade:** applied to the next packet, the first that holds the incoming frames, one frame a step (`out_step` ±1.0), against the outgoing reader read from the sample. ON and SYNC fade, HARD does not, ZERO does not when it found a crossing.
- **Reading the sample:** Flex RAM is paged (6 KB pages), so a frame's address comes from stock's own lookup (`0x40095bdc`: voice and frame in, address and the frames left in that page out); a run is cached until the frame leaves it. A frame is read only when the slot is loaded (its +0x08 is 0, its length +0x10 above 0, its load count +0x14 equal to the voice's +0x10) and inside the sample; otherwise it reads 0.
- **Controls** each render, from the lane: `msh_speed(SPD, 1.0, RATE < 64)` scaled by RATE's size (|RATE − 64| / 63, no division), GRN, STR, RPT. `msh_speed`'s tempo is 1.0 except in **SYNC**: project tempo ×24 (`0x8000181c`) over the sample's ORIGINAL TEMPO ×24 (+0x114 of the voice's bound sample settings, voice +0x08), both Repitch's facts, in Q16, one division a render; outside 30..300 BPM either way it is 1.0 (SYNC as ON). STR has five values: OFF, ON, SYNC, HARD, ZERO (PCH dropped 11 December 2026).
- **Repeats:** when stock's repeat count (render state +8) goes up, `msh_repeat` (ANCH or ROLL); in STR OFF stock's own repeat stands.
- **Cost:** no division in the call; the fade (96 frames once a restart) and ZERO's search (at most 65 reads a restart) are the only loops; a page lookup is a call into stock, once per 1536 frames read. Not measured on the frame interrupt.

`runtime-build.json` adds `engine.c` and `glue/stretch.c`. `MSH_DEBUG` (not in the release recipe) adds an emulator probe in `machine.c`.

## Still not done

- **Sample slots on MASHUP's row.** The POOL flag is set (no `pool_open`), so RIGHT on its SRC SETUP row opens stock's sample pool window, as a TRACK double tap already did. In ot_emu (11 December 2026) that window, with or without POOL, is titled `MACHINE:MASHUP` and lists one empty row instead of the FLEX slots (the base hands stock's list the machine's row as the type). RIGHT there opens `LOAD FILE TO FLEX 1`; a load keeps MASHUP on the track and plays, but it replaces slot 1's sample for every track using it, and slots 2-128 cannot be picked. A fix is the base's (show the FLEX list for a NATIVE_FLEX machine), or FRACT's way (its own `chooser_type` and `assign`). Until then: load into slot 1 only on a project where slot 1 is free, or load the sample with the track as FLEX first, then choose MASHUP.
- ZERO's window is half a cycle, at most 256 frames, either side: up to 513 extra sample reads at a splice, none between. With no crossing there it fades like ON.
- Slices, audio as heard and the frame interrupt's cost: not checked in the emulator.

## Hypotheses, checked in ot_emu (11 December 2026, emulator only; the unit still has to confirm)

| | Hypothesis | Result |
| --- | --- | --- |
| H1 | LEN mode byte 1 is TIME | Confirmed on stock FLEX: SRC SETUP shows TIME, and the play end becomes (LEN + 1) / 4 steps (LEN 0, 16, 32: 1378, 23428, 45478 frames at 120 BPM). LEN 127 is 32 steps, so a longer sample is cut there. |
| H2 | `0x400aae0c` holds one long per RTIM value | False. It is an exponential table, 48 entries an octave. Render state +24 is `table[4 RTIM - 48 k] << k`, exact at RTIM 31 (1/32), 43 (1/16), 79 (1/2) and 91 (1.0), and within 2 at 47 and 63 (stock keeps lower bits). `msh_retrig_interval()` computes that now. |
| H3 | the crawl is the DSP reading slot 3 as RATE | The mirror was harmful (above) and is removed. Reverse RATE: see the emulator report for the reader's speed. |
| H4 | stock runs the count down between renders, or not | Stock does not count +4 down: +4 holds the RTRG target halfword (0x0400 for four repeats) and is zeroed when the run ends; +8 counts repeats up; +12 is a phase, +28 its step a frame, and a repeat restarts the reader when the phase passes +24. |

## Host and ColdFire checks

- `gcc -std=c11 -Wall -Wextra test_glue.c && ./a.out`: the view, its exact restore on both pings and all eight tracks, own retrigs (target, the measured interval formula, the end of a run, RTRG 0, interval 0), the halfwords behind the lane left alone, and a lane that is not the track's. All pass (11 December 2026, after the emulator fixes).
- `gcc -std=c11 -Wall -Wextra -Werror -I. -I.. test_stretch.c && ./a.out`: the stretch against a model of stock's reader and packets: SPD 64 restarts nothing, SPD 32 half speed, PTCH +12 keeps the length, fewer restarts as GRN grows, ON fades and HARD does not, ZERO lands on a crossing, ANCH and ROLL, a range with and without LOOP, RATE backwards, STR OFF, a loading slot, and a call without a packet. `test_glue.c` and `test_registration.c` (RTIM 91, STR's five values, POOL with no `pool_open`) also pass (11 December 2026).
- `m68k-elf-gcc -mcpu=54455 -Os -ffreestanding -c glue.c machine.c stretch.c ../engine.c`: text 564 + 308 + 914 + 1040 bytes, no libgcc calls.
