# Timestrx

Version 0.1.0-experimental · by @jonathanwardle1992-beep · a private prototype (working title): the plan and the cycle scheduler's model exist, and the build is still an empty scaffold.

## Overview

Timestrx is a track machine for cyclic time-stretch, built on AMIGA's stretch by Jannik Aßfalg. The Flex sample plays through stock's reader and restarts once a cycle where the note should be, so PTCH changes the pitch and SPD the length. Unlike AMIGA it has no lo-fi stage, keeps stock RTRG and RTIM, and restarts the stretch on every retrig repeat, so a stretched chop beat-repeats live.

The plan, with the open decisions, is in [PLAN.md](PLAN.md).

## Controls

The SRC page is stock FLEX's: PTCH, STRT, LEN, RATE, RTRG and RTIM. LOOP and SLIC on SRC SETUP are stock's too.

| SRC SETUP knob | Name | Range | Default | What it does |
| --- | --- | --- | --- | --- |
| C | RPT | ANCH, ROLL | ANCH | Retrig repeats start the stretch from the trig's start (ANCH) or from where it has got to (ROLL). |
| D | SPD | 0..127 | 64 | How fast the note moves through the sample, whatever the pitch: 64 its own speed, 32 half, 0 holds. |
| E | STR | OFF, ON, PCH, SYNC and character modes | SYNC | How the stretch works and sounds (PLAN.md). |
| F | GRN | 0..127 | 64 | The cycle, 2 ms to 94 ms. |

These are SETUP values, one setting a Part, without locks or LFOs.

## Usage

Planned, not built yet:

1. Double-tap a track key (or open SRC SETUP), choose the machine in the machine list and press YES.
2. Double-tap the track key again and pick a Flex sample.
3. On SRC SETUP, set SPD for the length and GRN for the cycle. On SRC, PTCH transposes and RTRG and RTIM repeat it.

## Quick tutorial

1. Put a drum loop on a Timestrx track and play it.
2. Turn PTCH up an octave: the loop keeps its length. Set SPD to 32 for half speed at the same pitch.
3. Set RTRG to 4 and RTIM to 1/16 on a trig: four identical half-speed repeats. Set PTCH back to 0 and SPD to 64 to get back to where you started.

## Compatibility and limitations

- USB only, on a base with the machine table, START dispatch and NATIVE_FLEX.
- It takes the eighth and last place in the base's machine table today.
- SPD, GRN, STR and RPT are SETUP values: no locks or LFOs.
- No hardware results yet.

## Tests and measurements

See [TESTING.md](TESTING.md). `python3 -B test_timestrx.py` runs the cycle scheduler's host test.

## Authorship and licences

@jonathanwardle1992-beep's own code under the licence in LICENSE. The stretch builds on AMIGA by Jannik Aßfalg (MIT): when its code comes in, its notice and credit come with it. No firmware, stock routines or tables.

## Screens and audio

None yet.

## Develop

- Hear it: `npm run module:dev -- timestrx` builds it and tries it on your unit over USB.
- Check it: `npm run module:doctor -- --draft timestrx`.
- Before ColdFire code: the traps in sdk/octabam/AGENTS.md and docs/OCTATRACK_HARDWARE_TRAPS.md, and docs/module-guides/machines.md for NATIVE_FLEX, START and the frame guard.
