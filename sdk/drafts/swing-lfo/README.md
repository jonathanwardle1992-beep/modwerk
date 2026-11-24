# Swing LFO

USB packages contribute `ot_lfo_pmtr_dest` (MOP-48) and drop base-owned count/formatter/beq alone-sink sites. Dest lea dropped (MOP-61); base owns `0x4000d042` (`mw_lfo_pmtr_dest`).

Version: `0.1.0-experimental` · author: [@jonathanwardle1992-beep](https://github.com/jonathanwardle1992-beep)

Maps each audio track’s **swing amount** to a new LFO **PMTR** destination,
**SWING**, so stock LFOs can modulate track swing. ColdFire only (no DSP, no
effect slot). Original OS 1.40C.

**Draft** under `sdk/drafts/swing-lfo/` (outside the publication tree).
Production target is PMTR **SWING = 33**. MOP-71 publish uses contribute
`after_store` → `sw_on_store` (base owns the dest store). Early USB Undo
of an index-31 stub is retained under
`evidence/usb-ram-trial-2026-11-22.md`. Keep-safe Undo coexist WAV is
**USB-audibleProven** ([#97](https://github.com/jonathanwardle1992-beep/modwerk/pull/97)
/ mop125) — catalog listing stays **SHUT** until publishability criteria
elsewhere are met (`tests.qualification` + owner review); do **not**
force-list `sdk/catalog.json` and do **not** invent readiness. Checklist:
[MOP-113 / MOP-152](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#catalog-gate-checklist-mop-113).
Keep-safe audible protocol tip: [MOP-103 fixture](evidence/next-audible-fixture-mop103-2026-11-24.md)
(queue lever #1 after MOP-100; catalog gate MOP-84). See
[INVESTIGATION.md](INVESTIGATION.md) and [TESTING.md](TESTING.md).

![Swing LFO thumbnail: track swing grid feeding LFO PMTR SWING](presentation/thumbnail.svg)

## Overview

Stock Octatrack swing is set per track in **TRACK TRIG EDIT → SWING** (or
**SWING ALL**), but it is not an LFO destination. Swing LFO adds that link:

- Each audio track’s swing amount (internal 0–30, shown as 50–80%) stays the
  stock sequencer value Euclid and the transport already follow.
- On LFO SETUP, **PMTR** gains **SWING** (index **33**). Point an LFO at it
  and use DEP / WAVE / MULT / TRIG as usual; p-locks and scenes that move DEP
  apply through stock.
- After the LFO stores the destination word, the module publishes the high
  byte (clamped 0–30) into the track’s swing byte so timing follows live.
- When no LFO has written SWING for a track, the shadow re-syncs from the
  track byte so the stock SWING menu remains the base editor.

Tempo, track speed, swing **masks** (which steps swing) and trig conditions
stay stock. This module only addresses the **amount**.

## Controls

| Control | Access | Values | Default |
| --- | --- | --- | --- |
| Track swing amount | Stock **TRACK TRIG EDIT → SWING** (LEVEL; FUNC+LEVEL = SWING ALL) | 50–80% (internal 0–30) | project’s existing value |
| LFO → SWING | LFO SETUP → **PMTR = SWING** | stock LFO page | — |

No effect slot and no new Part knob page. No FUNC+TRACK+LEVEL gesture (that
belongs to Trig Prob’s PROB editor when that module is present).

## Usage

### Quick tutorial

1. Include Swing LFO in a private/native build once guards are filled (not
   yet offered in the public configurator). Put a clear rhythm on an audio
   track and set track swing above 50% in TRACK TRIG EDIT so the groove is
   audible.
2. Hold FUNC and press LFO. Set **PMTR** to **SWING**, raise **DEP**, pick
   WAVE (for example TRI or SQR) and TRIG (FREE or HOLD).
3. Press PLAY: the track’s swing amount should move with the LFO (straighter
   ↔ more swung). Set DEP to 0 or change PMTR away from SWING to leave the
   amount at the last published value; re-edit in TRACK TRIG EDIT after the
   destination is no longer driven.

## Compatibility and limitations

- OS 1.40C. Audio tracks T1–T8 only in 0.1.0; MIDI tracks and MIDI LFOs
  are not wired.
- **PMTR index 33** for SWING. Sibling drafts: 30=PROB (`trig-prob`),
  31=RST (`seq-reset`), 32=SLIC (`slice-num`). See
  [INVESTIGATION.md](INVESTIGATION.md) for the assignment table. Count-word
  growth still overlaps until a base-owned LFO-destination table exists.
- Swing **step masks** are not LFO destinations in this version.
- While an LFO is writing SWING for a track, stock SWING menu edits to that
  track are overwritten on publish (same class of behaviour as modulating
  any live param). Clear dirty by leaving PMTR≠SWING and letting sync run.
- Opening a project that stored PMTR=33 without the module is undefined
  until label/count behaviour without the module is measured.
- Hardware, `ot_emu`, USB Keep/Undo and chip timing: **not tested**.

## Tests and measurements

See [TESTING.md](TESTING.md). No performance record or hardware report
yet; `evidence/performance.json` is a coldfire template placeholder.

## Authorship and licences

jonathanwardle1992-beep: design, ColdFire unit, documentation and
thumbnail. MIT, [LICENSE](LICENSE). Site plan cites published octabam LFO
notes and Euclid’s sequencer-record offsets (addresses and SHA-256 guards
only; no stock bytes). No Elektron firmware or extracted tables are
included.

## Screens and audio

UI captures of TRACK TRIG EDIT → SWING and LFO SETUP with PMTR=SWING are
not made yet. They must be real black-and-white LCD pixels (emulator
framebuffer or hardware). The module makes no sound of its own; it only
moves timing.

## Draft release notes (0.1.0-experimental)

Catalog notes are added only when the module is listed. Until then:

- Maps per-track swing amount (TRACK TRIG EDIT → SWING, internal 0–30) to
  LFO PMTR destination SWING (index 33), with shadow halfwords, dirty
  publish into the pattern track byte, and sync from the stock menu when
  not driven.
- PMTR assignment: 30=PROB, 31=RST, 32=SLIC, 33=SWING (next free ≥ 34).
  Alone sinks 30..32; count poke ≥ 34. Dest uses pad_to=8; publish via contribute after_store (MOP-71).
- Prefer LFO dest-store publish over Euclid’s post-LFO frame site.
