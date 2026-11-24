# Seq Reset

USB packages contribute `ot_lfo_pmtr_dest` (MOP-48) and drop base-owned count/formatter/beq alone-sink sites. Dest lea dropped (MOP-61); base owns `0x4000d042` (`mw_lfo_pmtr_dest`).

Version: `0.1.0-experimental` · author: [@jonathanwardle1992-beep](https://github.com/jonathanwardle1992-beep)

Per-track sequencer playhead reset that any audio-track LFO can drive
through a new PMTR destination, **RST**. ColdFire only (no DSP, no effect
slot). Original OS 1.40C.

**Draft.** Source and documentation are in the tree; stock-guard hashes,
native packages, emulator and hardware evidence for publication are not
done yet. Keep-safe Undo coexist WAV is **USB-audibleProven**
([#123](https://github.com/jonathanwardle1992-beep/modwerk/pull/123) /
mop153) — catalog listing stays **SHUT** until publishability criteria
elsewhere are met (`tests.qualification` + owner review); do **not**
force-list `sdk/catalog.json` and do **not** invent readiness. Checklist:
[MOP-113 / MOP-162](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#catalog-gate-checklist-mop-113).
Keep-safe audible protocol tip:
[MOP-108 fixture](evidence/next-audible-fixture-mop108-2026-11-24.md) ·
executable Undo trial
[MOP-131](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-6-undo-trial-rst-after-tstr-peeks-mop-131)
(prefer coexist MWMS)
(queue lever #6 after MOP-100; catalog gate MOP-84). See
[INVESTIGATION.md](INVESTIGATION.md) and [TESTING.md](TESTING.md).

![Seq Reset thumbnail: LFO rising edge resetting a track playhead to step 1](presentation/thumbnail.svg)

## Overview

Stock Octatrack restarts the playhead from transport (PLAY) or pattern
change. Seq Reset adds a continuous, LFO-addressable path:

- On LFO SETUP, **PMTR** gains **RST** (index **31**; Trig Prob keeps 30).
- Point an LFO at it; when the modulated high byte rises through 64, that
  track’s step-in-pattern counter clears and the playhead returns to the
  start on the next tick.
- Square, random and trigged LFO shapes become rhythmic or occasional
  resets without leaving the stock tempo, track speed or swing grid.
- Hold **FUNC + TRACK n** and press **YES** for a one-shot reset (`Tn RST`).

Installing the module alone changes nothing until PMTR is set to RST or
the one-shot is used. Tempo, track speed, swing, length and trig
conditions stay stock; this module never keeps a second clock.

## Controls

| Control | Access | Values | Default |
| --- | --- | --- | --- |
| LFO → RST | LFO SETUP → **PMTR = RST** | rising edge across 64 | — |
| One-shot | Hold **FUNC** + **TRACK n**, press **YES** | toast `Tn RST` | — |

No effect slot and no Part knob page of its own. The live value LFOs write
is the destination halfword for that track (`sr_rst_w`).

## Usage

### Quick tutorial

1. Include Seq Reset in a private/native build once guards are filled (not
   yet offered in the public configurator). Select an audio track with a
   steady pattern and press PLAY.
2. Hold FUNC and press LFO. Set PMTR to RST, WAVE to SQR, DEP up, MULT so
   the square period is a few bars. The playhead should jump back to step 1
   on each rising edge.
3. Hold FUNC and the track’s TRACK key, press YES for a one-shot reset
   (toast `Tn RST`). Clear PMTR away from RST to stop automatic resets.

## Compatibility and limitations

- OS 1.40C. Audio tracks T1–T8 only in 0.1.0; MIDI tracks and MIDI LFOs
  are not wired.
- **PMTR allocation:** 30=PROB (Trig Prob), **31=RST (this)**, 32+=Swing
  and later. Alone, count becomes 32 and index 30 sinks. Every extender
  still shares the lea/count sites — a **base-owned LFO-destination table**
  is required before co-listing; do not force-list without evidence.
- Play Modes is expected to compose (it remaps after the stock counter);
  not verified on a unit.
- Opening a project that somehow stored PMTR=31 without the module is
  undefined until the label/count behaviour without the module is
  measured (expected: stock clamps or draws an empty label).
- Hardware, `ot_emu`, USB Keep/Undo and chip timing: **not tested**.

### What changes in a stock flow

- **What changes and for whom.** LFO SETUP’s PMTR list grows through index
  31 (RST), with 30 reserved/sunk when PROB is absent. Everyone with the
  module in the build can target RST; omit the module to restore the stock
  list.
- **Why.** Sequencer reset needs an LFO-addressable path; a dedicated page
  would cost more presses than extending PMTR.
- **What you see and do differently.** Extra PMTR names. Playhead jumps
  only when an LFO targets RST (or the one-shot is used).
- **Turning it off.** Set PMTR away from RST, or omit the module.
- **Neighbouring flows.** FUNC+TRACK+LEVEL stays free for Trig Prob;
  TRACK+UP/DOWN stays with Play Modes. FUNC+TRACK+YES is claimed here.

## Tests and measurements

See [TESTING.md](TESTING.md). No performance record or hardware report
yet; `evidence/performance.json` is a coldfire template placeholder.

## Authorship and licences

jonathanwardle1992-beep: design, ColdFire unit, documentation and
thumbnail. MIT, [LICENSE](LICENSE). Site plan cites published octabam
LFO and playmodes notes (addresses and SHA-256 guards only; no stock
bytes). No Elektron firmware or extracted tables are included.

## Screens and audio

UI captures of FUNC+TRACK+YES and LFO SETUP with PMTR=RST are not made
yet. They must be real black-and-white LCD pixels (emulator framebuffer
or hardware). The module makes no sound of its own.
