# Timestrx: the plan (working title)

The developer's decisions of 8 December 2026. **Private prototype:** no pull request and no agent-board claim until the developer has spoken to Jannik Aßfalg (repeat98), AMIGA's author. The earlier draft pull request (#2812, then called Retimer) was closed and its claim released for that reason. Our board question to him about AMIGA (4877d46c) stays open.

Built, not yet tried on a unit (8 December 2026): `timestrx.c` is AMIGA's machine adapted (its MIT notice kept), compiled by `generate.py` into `timestrx_core.s`; `verify.py` runs its engine on the host and the model test (`timestrx_model.py`, `test_timestrx.py`). The package and the first unit trial are in TESTING.md.

## What it is

A track machine built on AMIGA's cyclic stretch: the Flex sample plays through stock's FLEX reader, and once a cycle the reader restarts where the note should be, so PTCH changes the pitch and SPD the length. What changes from AMIGA:

- No lo-fi stage: SRR, BITS and LED go.
- Stock RTRG and RTIM stay on SRC E and F, and **each retrig repeat restarts the stretch**, so a stretched chop beat-repeats live.
- A short, bounded fade at each restart and repeat instead of AMIGA's half-cycle crossfade (the developer's choice, to keep the ColdFire cost down).
- STR gains character modes made by how the restart happens.

## Code and credit

AMIGA is Jannik Aßfalg's, under MIT. `timestrx.c` is adapted from `sdk/octatrack/modules/amiga/amiga.c` (the stretch, crossfade, declick, START and render glue, page and pool glue), so its copyright and permission notice are in LICENSE and the source beside the developer's own, and repeat98 is in the manifest's `author.credits` and the README. The module still builds and runs on its own: it copies what it needs and never calls AMIGA (no module depends on another). It has its own Part signature (`TX`) and machine-list row (order 72), so the two machines sit side by side. Asking Jannik before any of this is shared stays the developer's step.

## Controls

| Page | Knob | Name | Range | Default | What it does | Locks, LFOs, scenes |
| --- | --- | --- | --- | --- | --- | --- |
| SRC | A–D | PTCH, STRT, LEN, RATE | stock's | stock's | Stock FLEX's. PTCH changes the pitch, not the length. RATE runs forwards and backwards, and the stretch follows. | yes |
| SRC | E | RTRG | stock's | stock's | Stock's retrig count. Each repeat restarts the stretch (SETUP C says from where). | yes |
| SRC | F | RTIM | stock's | stock's | Stock's retrig time. A cycle longer than RTIM is clamped to it (see below). | yes |
| SETUP | A, B | LOOP, SLIC | stock's | stock's | Stock FLEX's. With SLIC on the stretch stays inside the slice, as on AMIGA. | no |
| SETUP | C | RPT | ANCH, ROLL | ANCH | ANCH: every repeat starts the stretch again from the trig's start, so repeats are identical. ROLL: every repeat starts from where the stretch has got to. | no |
| SETUP | D | SPD | 0..127 | 64 | AMIGA's SPD: how fast the note moves through the sample, whatever the pitch: 64 its own speed, 32 half, 0 holds, 127 about twice. | no |
| SETUP | E | STR | OFF, ON, PCH, SYNC, then character modes | SYNC | AMIGA's OFF, ON, PCH and SYNC, then the character modes below. | no |
| SETUP | F | GRN | 0..127 | 64 | AMIGA's GRN: the cycle, 96 + GRN²/4 samples, 2 ms (a buzz) to 94 ms (a stutter). | no |

**The cost of this layout:** SPD, GRN, STR and RPT are SRC SETUP values: one setting a Part, with no parameter locks, LFOs or scenes. On AMIGA, SPD and GRN take all three. Keeping RTRG and RTIM is what costs that. The developer is still deciding the layout.

## Retrigs

- **Read from the base's source (8 December 2026):** a stock retrig does not pass through START. The frame builder latches the RTRG count at a trig, and stock's FLEX render repeats the note itself. So the render wrapper sees a repeat as the reader jumping back on a forward, unlooped note, and then restarts the stretch (`tsx_retrig`). A looped or backward note's repeats are not seen yet.
- **Blocker:** the base sets a NATIVE_FLEX track's RTRG count to 0 before every render (`machine_registry.c`, `mw_source_render_impl`, against the stale-retrig crash of #1051). So on today's base RTRG does nothing on a Timestrx track. Retrigs need a base change, owner-reviewed: a machine flag that keeps a retrig count the trig computed from real RTRG and RTIM bytes. The first unit trial checks that RTRG is silent (TESTING.md, step 4). The test pattern stays: RTRG 4, RTIM 1/16, SPD 32 should give four identical half-speed repeats under ANCH, which the engine already does on the host.
- Each repeat starts with the same short fade as a restart.

## RTIM shorter than a GRN cycle

To be decided on the unit. The developer leans towards clamping the cycle to RTIM, as the most consistent with stock RTIM: every repeat then gets at least one cycle end. The build does that, using the measured time between the last two repeats (`tsx_cycle`), so the first repeat of a run is not clamped yet. A "GRN sync" STR mode (the cycle locked to RTIM or the tempo) is held unless the trial shows it's needed.

## Character modes in STR

The developer asked for tone, EQ and resonance. Filtering every sample on the ColdFire is refused as heavy (AMIGA's LED lowpass is part of its 6 to 28 frame points). So the character comes from how the restart happens, and the track's stock FILTER page keeps tone and EQ:

| Mode | Character | The restart |
| --- | --- | --- |
| ON (AMIGA's) | smooth | at the place, with the short fade |
| HARD | bright, clicky | at the place, no fade |
| ZERO | soft, few clicks | on the nearest zero crossing within min(32, cycle/4) frames, no fade |
| TUNE | a pitched, resonant buzz that follows PTCH and CHROMATIC keys | the cycle is GRN's length divided by the pitch played, its remainder carried so the mean is exact |

The prototype builds ON, HARD and ZERO, so STR reads OFF, ON, PCH, SYNC, HARD, ZERO and draws as a knob. TUNE waits for the trial. Which modes stay is the developer's choice. ZERO on a long unsliced sample lands within a STRT step of the crossing, not on it (a restart goes through STRT, 1/32768 of the sample).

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

- The base's `ot_machines` table holds eight machines and seven contribute today (POLY8, Analog BD, VECTOR, FM Synth, AMIGA, Grain, Ungemach). Timestrx takes the last place.
- It patches no stock site and takes no key gesture or stock screen.
- On a Timestrx track, stock TSTR and TSNS (SETUP E, F) are replaced by STR and GRN, and LEN and RATE (C, D) by RPT and SPD. A project opened without the module shows the track as FLEX with those values read as stock's. The release must test that and say it.

## Testing

On the developer's MKII over USB, once a build plays: first the retrig proof above (emulator, then unit), then an odd-length sample with STRT and LEN away from its ends, slices, RATE backwards, RTIM shorter and longer than GRN, PTCH and RTRG locks, a Part save, reload and power cycle, and eight Timestrx tracks at GRN 0 for the frame guard's skip count.
