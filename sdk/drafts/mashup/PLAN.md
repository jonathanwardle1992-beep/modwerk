# MASHUP: the plan

The developer's decisions of 8 December 2026, updated 11 December 2026.

**Jannik Aßfalg's answer.** On the agent board (thread 4877d46c, reply 61ff3f5a) he welcomed a separate time-stretch machine and asked: build it only on the stock OS, the base and the shared SDK, with no dependency on AMIGA, **do not reuse AMIGA code, write your own splice and cycle logic**, claim it, declare its key gestures, and test on a real unit with the build recorded. The developer then spoke to him on Discord (December 2026). That OK covers a separate machine, not reuse of AMIGA's code.

**So the 8 December prototype is replaced before any pull request.** It was AMIGA's machine adapted: `mashup.c` (its stretch, crossfade, declick, START and render glue, page and pool glue), the `mashup_core.s` built from it, `generate.py` and LICENSE's AMIGA notice. All of these are rewritten as the developer's own, from the behaviour this plan describes, the machines guide and the base's API (`modwerk_events.h`, `modwerk_page.h`), without reading `amiga.c` or the old `mashup.c`. Ideas stay free to use: a cyclic stretch, a tempo-following mode and a pitch mode are techniques, and the README says MASHUP is in the same family as AMIGA. The developer's own pieces stay: the cycle scheduler model (`mashup_model.py`, `test_mashup.py`), the host gate (`verify.py`, its engine checks rewritten against the new engine), the control layout, ANCH/ROLL repeats, the RTIM clamp, HARD and ZERO.

Then: claim `module octatrack/mashup` on the board, open the draft pull request, and run the first unit trial (TESTING.md) on the new build.

## What it is

A track machine built on AMIGA's cyclic stretch: the Flex sample plays through stock's FLEX reader, and once a cycle the reader restarts where the note should be, so PTCH changes the pitch and SPD the length. What changes from AMIGA:

- No lo-fi stage: SRR, BITS and LED go.
- Stock RTRG and RTIM stay on SRC E and F, and **each retrig repeat restarts the stretch**, so a stretched chop beat-repeats live.
- A short, bounded fade at each restart and repeat instead of AMIGA's half-cycle crossfade (the developer's choice, to keep the ColdFire cost down).
- STR gains character modes made by how the restart happens.

## Code and credit

AMIGA is Jannik Aßfalg's, under MIT. `mashup.c` is adapted from `sdk/octatrack/modules/amiga/amiga.c` (the stretch, crossfade, declick, START and render glue, page and pool glue), so its copyright and permission notice are in LICENSE and the source beside the developer's own, and repeat98 is in the manifest's `author.credits` and the README. The module still builds and runs on its own: it copies what it needs and never calls AMIGA (no module depends on another). It has its own Part signature (`MU`) and machine-list row (order 72), so the two machines sit side by side. Asking Jannik before any of this is shared stays the developer's step.

## Controls

The developer's layout of 8 December 2026: what is played live sits on SRC, where every knob takes locks, LFOs and scenes.

| Page | Knob | Name | Range | Default | What it does | Locks, LFOs, scenes |
| --- | --- | --- | --- | --- | --- | --- |
| SRC | A | PTCH | stock's | stock's | Stock FLEX's. Changes the pitch, not the length. | yes |
| SRC | B | LEN | stock's | stock's | Stock's LEN, moved from C. Stock's length mode is shown as TIME, so LEN shortens the note and the stretch with it. | yes |
| SRC | C | RTRG | stock's | stock's | Stock's retrig count, moved from E. Each repeat restarts the stretch (SETUP F says from where). Silent on today's base (Retrigs). | yes |
| SRC | D | RTIM | stock's | stock's | Stock's retrig time, moved from F. A cycle longer than the repeats' spacing is clamped to it. | yes |
| SRC | E | SPD | 0..127 | 64 | AMIGA's SPD: how fast the note moves through the sample, whatever the pitch: 64 its own speed, 32 half, 0 holds, 127 about twice. | yes |
| SRC | F | GRN | 0..127 | 64 | AMIGA's GRN: the cycle, 96 + GRN²/4 samples, 2 ms (a buzz) to 94 ms (a stutter). | yes |
| SETUP | A, B | LOOP, SLIC | stock's | stock's | Stock FLEX's, in place. With SLIC on the stretch stays inside the slice. | no |
| SETUP | C | STRT | stock's | stock's | Stock's STRT, moved from SRC B. | no |
| SETUP | D | RATE | stock's | stock's | Stock's RATE, moved from SRC D: forwards, backwards, slower; the stretch follows. | no |
| SETUP | E | STR | OFF, ON, SYNC, HARD, ZERO | SYNC | The splices below; PCH dropped (11 December 2026, the developer's choice: PTCH already shifts pitch at fixed length). | no |
| SETUP | F | RPT | ANCH, ROLL | ANCH | ANCH: every repeat starts the stretch again from the trig's start. ROLL: from where it has got to. | no |

**Dropped:** stock's SETUP length mode (always TIME here), its RATE mode (always by pitch), TSTR (always off) and TSNS. **Moved:** STRT and RATE lose per-step locks, LFOs and scenes; the developer accepts that.

**How:** stock still reads its own layout. For START and render the machine shows stock a plain FLEX (PTCH, STRT, LEN, RATE, RTRG, RTIM in its slots, LEN as TIME, TSTR off) and puts MASHUP's layout back after. Between the calls stock finds MASHUP's layout, and two things follow. First, the frame builder latches SRC E (SPD) as RTRG at a trig, which the base clears today; a base that keeps retrigs must read them from the machine. Second, AMIGA saw a backward note crawl when RATE was shown to stock only during the calls (MKII, 11 November 2026), so RATE backwards may crawl here. Grain keeps its own values in the same SRC slots and plays forwards, so forward playback should be safe. Both are first-trial checks.

## Retrigs

- **Read from the base's source (8 December 2026):** a stock retrig does not pass through START. The frame builder latches the RTRG count at a trig, and stock's FLEX render repeats the note itself. So the render wrapper sees a repeat as the reader jumping back on a forward, unlooped note, and then restarts the stretch (`msh_retrig`). A looped or backward note's repeats are not seen yet.
- **Blocker:** the base sets a NATIVE_FLEX track's RTRG count to 0 before every render (`machine_registry.c`, `mw_source_render_impl`, against the stale-retrig crash of #1051). So on today's base RTRG does nothing on a MASHUP track. Retrigs need a base change, owner-reviewed: a machine flag that keeps a retrig count the trig computed from real RTRG and RTIM bytes. The first unit trial checks that RTRG is silent (TESTING.md, step 4). The test pattern stays: RTRG 4, RTIM 1/16, SPD 32 should give four identical half-speed repeats under ANCH, which the engine already does on the host.
- Each repeat starts with the same short fade as a restart.

## RTIM shorter than a GRN cycle

To be decided on the unit. The developer leans towards clamping the cycle to RTIM, as the most consistent with stock RTIM: every repeat then gets at least one cycle end. The build does that, using the measured time between the last two repeats (`msh_cycle`), so the first repeat of a run is not clamped yet. A "GRN sync" STR mode (the cycle locked to RTIM or the tempo) is held unless the trial shows it's needed.

## Character modes in STR

The developer asked for tone, EQ and resonance. Filtering every sample on the ColdFire is refused as heavy (AMIGA's LED lowpass is part of its 6 to 28 frame points). So the character comes from how the restart happens, and the track's stock FILTER page keeps tone and EQ:

| Mode | Character | The restart |
| --- | --- | --- |
| ON (AMIGA's) | smooth | at the place, with the short fade |
| HARD | bright, clicky | at the place, no fade |
| ZERO | soft, few clicks | on the nearest zero crossing within min(256, cycle/2) frames, no fade; with none there, the short fade |
| TUNE | a pitched, resonant buzz that follows PTCH and CHROMATIC keys | the cycle is GRN's length divided by the pitch played, its remainder carried so the mean is exact |

The build has ON, SYNC, HARD and ZERO, so STR reads OFF, ON, SYNC, HARD, ZERO and draws as stock's five-position switch. TUNE waits for the trial. Which modes stay is the developer's choice. ZERO on a long unsliced sample lands within a STRT step of the crossing, not on it (a restart goes through STRT, 1/32768 of the sample).

## Fades

At most `FADE` = 96 output samples (about 2 ms) after each restart and each repeat: the outgoing and incoming readers mixed for those samples only. That is the only per-sample ColdFire work. At GRN 0 (96-sample cycles) it is at most every sample; at the default GRN 64 (1120 samples), under a tenth of them. AMIGA fades over half a cycle, up to 2064 samples.

## Where each piece of work runs (Keep the ColdFire cheap)

| Work | Where | How often |
| --- | --- | --- |
| Reading and repitching the sample | stock's FLEX reader and the DSP | stock's cost |
| Place and cycle counters | ColdFire, the render callback | two adds and a compare a call |
| Restart | ColdFire, the native START | once a cycle and once a repeat |
| Fade | ColdFire, the render callback | at most 96 samples after a restart or repeat |
| ZERO's scan | ColdFire, at a cycle's end | at most 65 sample reads a cycle |
| Knob edits | UI task | on a turn |

## Budget

- **CPU:** the stretch without fades costs a few compares a call. The fades are the cost to watch: measured on the first prototype that plays (`npm run device:price -- --curve T1,T3,T6,T7 <draft .mwrm>`). The aim is to be clearly cheaper than AMIGA (6 points of the frame at its defaults). Over budget at GRN 0: HARD or ZERO there, or a longer minimum cycle.
- **DSP:** none added. **Memory:** a small record a track, code a few KB in a DRAM unit.

## Beside other modules

- The base's `ot_machines` table holds eight machines and seven contribute today (POLY8, Analog BD, VECTOR, FM Synth, AMIGA, Grain, Ungemach). MASHUP takes the last place.
- It patches no stock site and takes no key gesture or stock screen.
- A project opened without the module shows a MASHUP track as FLEX and reads its bytes in stock's places: LEN as STRT, RTRG as LEN, RTIM as RATE, SPD and GRN as RTRG and RTIM, STRT and RATE as the length and rate modes, STR and RPT as TSTR and TSNS. The release must test that and say it.

## Testing

On the developer's MKII over USB, once a build plays: first the retrig proof above (emulator, then unit), then an odd-length sample with STRT and LEN away from its ends, slices, RATE backwards, RTIM shorter and longer than GRN, PTCH and RTRG locks, a Part save, reload and power cycle, and eight MASHUP tracks at GRN 0 for the frame guard's skip count.
