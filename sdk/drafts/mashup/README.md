# MASHUP

Version 0.1.0-experimental · by @jonathanwardle1992-beep · a private prototype: built and host-tested, not yet tried on a unit.

## Overview

MASHUP is a track machine for cyclic time-stretch, built on AMIGA's stretch by Jannik Aßfalg. The Flex sample plays through stock's reader and restarts once a cycle where the note should be, so PTCH changes the pitch and SPD the length. Unlike AMIGA it has no lo-fi stage. Everything you play live sits on the SRC page with locks, LFOs and scenes: PTCH, LEN, RTRG, RTIM, SPD and GRN.

The plan, with the open decisions, is in [PLAN.md](PLAN.md).

## Controls

| SRC knob | Name | What it does |
| --- | --- | --- |
| A | PTCH | Stock's pitch. The length stays. |
| B | LEN | Stock's length: shortens the note and its stretch. |
| C | RTRG | Stock's retrig count: each repeat restarts the stretch. |
| D | RTIM | Stock's retrig time. A longer cycle is clamped to it. |
| E | SPD | 0..127, default 64. How fast the note moves through the sample, whatever the pitch: 64 its own speed, 32 half, 0 holds. |
| F | GRN | 0..127, default 64. The cycle, 2 ms (a buzz) to 94 ms (a stutter). |

| SRC SETUP knob | Name | What it does |
| --- | --- | --- |
| A | LOOP | Stock's. |
| B | SLIC | Stock's. With slices on, the stretch stays inside the slice. |
| C | STRT | Stock's start, moved here from SRC. |
| D | RATE | Stock's rate (forwards, backwards, slower), moved here from SRC. The stretch follows it. |
| E | STR | OFF, ON, SYNC, HARD or ZERO (default SYNC), a five-position switch. ON splices with a crossfade of at most 2 ms. SYNC does the same and follows the project tempo against the sample's ORIGINAL TEMPO (set in the audio editor's ATTRIBUTES); with none set it plays as ON. HARD splices with no fade. ZERO splices with no fade on a zero crossing within half a cycle, and with the fade when there is none. There is no PCH mode: PTCH already shifts the pitch at a fixed length. Projects saved with the unreleased 0.1.0 builds, which had six STR values, are not migrated. |
| F | RPT | ANCH or ROLL (default ANCH). Retrig repeats start the stretch from the trig's start (ANCH) or from where it has got to (ROLL). |

## Usage

Built, not yet tried on a unit:

1. Double-tap a track key (or open SRC SETUP), choose MASHUP in the machine list and press YES.
2. Double-tap the track key again and pick a Flex sample.
3. On SRC, set SPD for the length and GRN for the cycle, and lock them per step. PTCH transposes; RTRG and RTIM repeat the note.

## Quick tutorial

1. Put a drum loop on a MASHUP track and play it.
2. Turn PTCH up an octave: the loop keeps its length. Set SPD to 32 for half speed at the same pitch.
3. Lock SPD and GRN to different values on a few steps, and LEN shorter on some, for a mashed-up loop.

## Compatibility and limitations

- USB only, on a base with the machine table, START dispatch and NATIVE_FLEX.
- On today's base RTRG does nothing on a MASHUP track: the base clears the retrig count of this kind of machine (PLAN.md, Retrigs).
- STRT and RATE are on SRC SETUP: one value a Part, with no per-step locks, LFOs or scenes.
- RATE backwards may crawl. AMIGA saw this when stock didn't find RATE in its own slot between the machine's calls; here that slot holds RTIM.
- Stock's length mode, TSTR and TSNS have no knob: the track always plays with LEN as TIME and stock's time-stretch off.
- It takes the eighth and last place in the base's machine table today.
- A project opened without the module reads a MASHUP track's values in stock's places (PLAN.md, Beside other modules).
- No hardware results yet.

## Tests and measurements

See [TESTING.md](TESTING.md). `python3 -B verify.py` runs the engine's host gate and the cycle scheduler's model test.

## Authorship and licences

Adapted from AMIGA by Jannik Aßfalg (MIT): its notice is kept in LICENSE and mashup.c. @jonathanwardle1992-beep's changes are under the same licence. No firmware, stock routines or tables.

## Screens and audio

None yet.

## Develop

- Build it: in WSL, `node scripts/module-dev.mjs mashup --build-only --out FILE`; with the unit, `npm run module:dev -- mashup`.
- Check it: `npm run module:doctor -- --draft mashup`.
- Before ColdFire code: the traps in sdk/octabam/AGENTS.md and docs/OCTATRACK_HARDWARE_TRAPS.md, and docs/module-guides/machines.md for NATIVE_FLEX, START and the frame guard.
