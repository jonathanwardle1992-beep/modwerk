# Track Phase Offset

USB packages contribute `ot_lfo_pmtr_dest` (MOP-48) and drop base-owned count/formatter/beq alone-sink sites. Dest lea dropped (MOP-61); base owns `0x4000d042` (`mw_lfo_pmtr_dest`).

Version: `0.1.0-experimental` · author: [@jonathanwardle1992-beep](https://github.com/jonathanwardle1992-beep)

Per-track sequencer phase offset (−64..+63) that any audio-track LFO can
modulate through a new PMTR destination, **PHAS**. ColdFire only (no DSP,
no effect slot). Original OS 1.40C.

**Draft.** Lives under `sdk/drafts/track-phase-offset/` (outside the
publication tree). Production **PHAS = index 36** with PMTR count poke **37**
is wired (`pad_to=8` dest). Keep-safe Undo coexist WAV is
**USB-audibleProven**
([#126](https://github.com/jonathanwardle1992-beep/modwerk/pull/126) /
mop154) — catalog listing stays **SHUT** until publishability criteria
elsewhere are met (`tests.qualification` + owner review); do **not**
force-list `sdk/catalog.json` and do **not** invent readiness. Checklist:
[MOP-113 / MOP-162](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#catalog-gate-checklist-mop-113).
Keep-safe audible protocol tip:
[MOP-109 fixture](evidence/next-audible-fixture-mop109-2026-11-24.md)
(queue lever #7 after MOP-100; catalog gate MOP-83; links MOP-89 + MOP-99).
See [INVESTIGATION.md](INVESTIGATION.md) and [TESTING.md](TESTING.md).

![Track Phase Offset thumbnail: track clocks feeding LFO PMTR PHAS](presentation/thumbnail.svg)

## Overview

Stock Octatrack has per-step micro-timing and track swing, but no
continuous per-track phase offset that LFOs can address. Track Phase
Offset adds one:

- Each audio track has a bipolar offset stored as 0–127 with **64 = 0**.
- Default **64 (0 offset)**: installing the module alone does not change
  when trigs fire.
- Move the value (or modulate it) to advance (negative) or delay
  (positive) that track’s scheduled fire times relative to the master.
- On LFO SETUP, **PMTR** gains **PHAS** (index 36). Point an LFO at it and
  use DEP / WAVE / MULT / TRIG as usual; p-locks and scenes that move DEP
  or the destination path apply through stock. Indices 30–35 and 37 are reserved for sibling drafts
  (PROB, RST, SLIC, SWING, TSPD, TLEN, SPOS).

Tempo, track speed, swing and per-step micro-timing stay stock. The
offset is applied after stock has scheduled a fire time for the track
(provisional site; see INVESTIGATION.md). Units are provisional sub-step
ticks until hardware confirms the musical scale.

## Controls

| Control | Access | Values | Default |
| --- | --- | --- | --- |
| PHAS (per track) | Hold **FUNC** + **TRACK n**, turn **A** | −64..+63 (internal 0–127, centre 64) | 0 |
| LFO → PHAS | LFO SETUP → **PMTR = PHAS** | stock LFO page | — |

No effect slot and no Part knob page of its own. The live value LFOs write
is the destination halfword for that track (`poff_w`); the panel edits
the base byte and refreshes that word.

## Usage

### Quick tutorial

1. Include Track Phase Offset in a private/native build once guards are
   filled (not yet offered in the public configurator). Put a steady kick
   on T1 and a matching pattern on T2.
2. Hold FUNC and TRACK 2, turn encoder A positive. T2 should lag T1; the
   toast reads `T2 PHAS +nn`.
3. Hold FUNC and press LFO on T2. Set PMTR to PHAS, WAVE to TRI or SQR,
   DEP up. The lag now moves with the LFO. Return PHAS to centre (toast
   `+00` / `-00`) to restore stock alignment.

### What changes in a stock flow

- **What changes.** LFO SETUP’s PMTR list gains **PHAS**. FUNC+TRACK+A
  edits the base offset while the module is installed.
- **Why.** There is no stock continuous track-phase destination for LFOs.
- **Opt out.** Omit the module from the build. Empty/default centre is
  stock-identical timing.
- **Neighbouring flows.** Trig Prob cannot be chosen together (shared LFO
  destination lea / PMTR count). Micro Timing, Play Modes and Mute Modes
  use different sites or gestures. Play Modes / Seq Pos remappers (MOP-92
  `ev_audio_step` at `0x400a2d6a`) do not share PHAS’s fire-time Detour;
  see [evidence/audio-step-remapper-relation-mop99-2026-11-24.md](evidence/audio-step-remapper-relation-mop99-2026-11-24.md).

## Compatibility and limitations

- OS 1.40C. Audio tracks T1–T8 only in 0.1.0; MIDI tracks and MIDI LFOs
  are not wired.
- **Conflicts with Trig Prob** while both would claim the audio LFO
  destination lea (`0x4000d042`) and the PMTR count poke. A future
  base-owned PMTR-extend event should replace that conflict.
- Not the same as per-step MICRO TIMING, track SWING, sample STRT, or LFO
  waveform phase. Fire-time apply and tick scale are **unverified**.
- Panel bases are DRAM-only in this draft (do not survive reboot).
- Hardware, `ot_emu`, USB Keep/Undo and chip timing: **not tested**.

## Tests and measurements

See [TESTING.md](TESTING.md). No performance record or hardware report
yet; `evidence/performance.json` is a coldfire template placeholder.

## Authorship and licences

jonathanwardle1992-beep: design, ColdFire unit, documentation and
thumbnail. MIT, [LICENSE](LICENSE). Site plan cites published octabam
LFO and playmodes notes (addresses and SHA-256 guards only; no stock
bytes). No Elektron firmware or extracted tables are included.

## Screens and audio

UI captures of FUNC+TRACK+A and LFO SETUP with PMTR=PHAS are not made
yet. They must be real black-and-white LCD pixels (emulator framebuffer
or hardware). The module makes no sound of its own; it changes when
trigs fall.
