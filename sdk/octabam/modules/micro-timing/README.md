# Micro Timing per track

Version: `0.1.0-experimental` · author: [@jonathanwardle1992-beep](https://github.com/jonathanwardle1992-beep)

**TRACK TRIG EDIT gains a MICRO T row.** LEVEL sets the micro timing of every step on the selected track, in the stock fraction, as the pot turns.

**Experimental.** Catalog-listed under `sdk/octabam/modules/micro-timing/` (MOP-238). The author reported this behaviour on a private MICRO T9 card. A private package of this tip was USB Undo'd (MOP-25) with mid-trial TRACK TRIG EDIT showing MICRO T on grid; LEVEL ±offset LCD PASS on USB (MOP-207); MIDI Shape A LEVEL− PASS (MOP-210); Shape B MIDI LEVEL+ PASS (MOP-215); audio stock MICRO TIMING open PASS (MOP-220); MIDI stock open + field 0 vs 2 PASS (MOP-222); Keep Accept inventory/card-save **PASS** + reboot persistence **PASS** (MOP-230); ColdFire `cycles.static` **12720** (MOP-214); measured **12688** + load/stress (MOP-234); `tests.qualification` **placed** (MOP-237 owner review G). Catalog **PINNED** (MOP-238; cite Keep mop230 + measured mop234 + qual place mop237) — [mop238](evidence/catalog-pin-mop238-2026-11-25.md) / [mop237](evidence/qualification-place-mop237-2026-11-25.md) / [mop234](evidence/otemu-cycles-mop234-2026-11-25.md). See [BUILDABILITY.md](BUILDABILITY.md) and [MOP-230 Keep](evidence/usb-hw-mop230-keep-2026-11-25.md).

## Overview

While grid recording, FUNC+BANK opens TRACK TRIG EDIT (FUNCTION on MKI). MICRO T sits under TRIGS and above SLIDE. The window still shows four rows, so REC.TRG scrolls into view and TRIGS scrolls off the top.

LEVEL writes the stock per-trig micro timing of all 64 steps on the current track. MIDI button off writes the audio track. MIDI button on writes the MIDI track of the same number, and does not write the audio track. One byte is kept per bank, pattern and track. The pattern is the one on the screen. Audio and MIDI share that byte, and the pot writes only the side on screen.

The footer shows the stock fraction next to the track (`MT1:+1/384`, or `MT1:ON GRID`). The lane is sixteen dashes, a 0 fixed at the centre, and a cursor on that 0 when the value is on grid. Editing one trig in the MICRO TIMING page does not move the row. The next turn of LEVEL sets every step to the row's value.

The module does not run a clock of its own. Playback uses the trig words the stock writer stored, so tempo, track speed and swing stay the instrument's. The remembered number is battery RAM and is lost at power-off. It is not stored in the project. Trigs already rewritten stay in the pattern, including on a build that does not include this module.

No effect slot. Leaving the module out of the build removes the row and leaves the pattern as it was saved.

## Controls

| Control | Default | Values |
|---|---|---|
| MICRO T | on grid (0) | −23 to +23, the stock micro-timing steps |

LEVEL changes it only while MICRO T is the selected row. Other rows keep their own LEVEL behaviour.

## Usage

Anyone with the module can set a whole track's micro timing from TRACK TRIG
EDIT. Audio and MIDI stay separate. The same offset lands on every step
without opening MICRO TIMING once per trig. One extra row stays in the
four-row window; the fraction sits in the footer. Omit the module to stop
using it — there is no separate off switch; trig values already written
remain in the pattern. TRIGS, SLIDE, SWING and REC.TRG stay. Play Start and
Track Mutes use a different menu and can be chosen with this one.

## Quick tutorial

1. Grid record, then FUNC+BANK (FUNCTION on MKI). Highlight MICRO T, under TRIGS.
2. Turn LEVEL. The footer fraction moves, and every step on this track takes that micro timing.
3. Press the MIDI button and turn LEVEL again to set the MIDI track. The audio track keeps the value it already had.

## Compatibility and limitations

- OS 1.40C. The reported behaviour pass is a private MICRO T9 card (different image). This tip: USB Undo done (MOP-25); LEVEL ±offset LCD PASS (MOP-207); MIDI Shape A LEVEL− PASS (MOP-210); Shape B MIDI LEVEL+ PASS (MOP-215); audio stock MICRO TIMING open PASS (MOP-220); MIDI stock open + field 0 vs 2 PASS (MOP-222); Keep Accept + reboot persistence PASS (MOP-230); measured **12688** + load/stress (MOP-234). Catalog **PINNED** ([mop238](evidence/catalog-pin-mop238-2026-11-25.md); after mop237 place). Headless `ot_emu` frames in `media/` are from a private image built before commit `13d33940`.
- One byte is kept per bank, the pattern on the screen, and track. Audio and MIDI share it. Power-off clears it, and it is not in the project file.
- The battery table is named in the source. There is no declaration slot for a draft's battery words, so the memory rationale records the addresses and the 2048-byte clear.
- An individual trig edit does not update the row. The next LEVEL turn overwrites all 64 steps, including empty ones.
- MKI opens the same menu with FUNCTION. That path is untested on this package.

## Tests and measurements

See [TESTING.md](TESTING.md). The reported behaviour pass is the private MICRO T9 card. This tip has USB Undo + on-grid MICRO T LCD (MOP-25), LEVEL ±offset LCD PASS (MOP-207), MIDI Shape A LEVEL− PASS (MOP-210), Shape B MIDI LEVEL+ PASS (MOP-215), audio stock MICRO TIMING open PASS (MOP-220), and MIDI stock open + field 0 vs 2 PASS (MOP-222). Keep Accept + reboot persistence PASS (MOP-230); measured + load/stress PASS (MOP-234); catalog **PINNED** (mop238; after mop237 place).

## Authorship and licences

jonathanwardle1992-beep: behaviour, ColdFire source and documentation. MIT, [LICENSE](LICENSE). No firmware, stock code, built image or card is included.

## Screens and audio

Real LCD captures from the headless emulator on a private native build of this
source (before commit `13d33940`). They show the interface, not hardware
behaviour or sound. LEVEL was not turned, so neither frame shows an offset.
The module makes no sound of its own; it changes when notes and locks fall.

1. ![TRACK TRIG EDIT with MICRO T highlighted under TRIGS, cursor on the centre mark, footer MT1:ON GRID.](media/ot-micro-t.png)
   While grid recording, press FUNC+BANK (FUNCTION on MKI) and highlight MICRO T under TRIGS. The pictured row is still on grid.
2. ![TRACK TRIG EDIT scrolled so MICRO T, SLIDE and SWING sit above a highlighted REC.TRG row.](media/ot-rec-trg.png)
   From MICRO T, press DOWN until the list scrolls. REC.TRG appears on the bottom row of the same four-row window.
