# Slice Num

USB packages contribute `ot_lfo_pmtr_dest` (MOP-48) and drop base-owned count/formatter/beq alone-sink sites. Dest lea dropped (MOP-61); base owns `0x4000d042` (`mw_lfo_pmtr_dest`).

Version: `0.1.0-experimental` · author: [@jonathanwardle1992-beep](https://github.com/jonathanwardle1992-beep)

Exposes each audio track’s **SRC SETUP → SLIC** value as LFO **PMTR**
destination **SLIC**, so stock LFOs can address slice number. ColdFire only
(no DSP, no effect slot). Original OS 1.40C.

**Draft.** Parked under `sdk/drafts/slice-num/` (not `sdk/octabam/modules/`).
Guards are filled; linked `unit.s` is the production SLIC=32 `pad_to=8` dest
stub (index-31 stub archived as `unit.evidence-stub.s`). Twin USB **Undo** of
production-index package `4aba505cdf7a47f8…` is recorded (MOP-16/18/22).
Keep-safe Undo coexist WAV is **USB-audibleProven**
([#114](https://github.com/jonathanwardle1992-beep/modwerk/pull/114) /
mop135) — catalog listing stays **SHUT** until publishability criteria
elsewhere are met (`tests.qualification` + owner review); do **not**
force-list `sdk/catalog.json` and do **not** invent readiness. Checklist:
[MOP-113 / MOP-152](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#catalog-gate-checklist-mop-113).
Keep-safe audible protocol tip:
[MOP-105 fixture](evidence/next-audible-fixture-mop105-2026-11-24.md)
(queue lever #3 after MOP-100; catalog gate MOP-84). Coexist peeks cheat
after Jon PC:
[MOP-141](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-3-slic-coexist-peeks-cheat-mop-141).
Full publish logic remains in `unit.full.s`. See
[INVESTIGATION.md](INVESTIGATION.md) and [TESTING.md](TESTING.md).

![Slice Num thumbnail: slice grid feeding LFO PMTR SLIC](presentation/thumbnail.svg)

## Overview

Stock Octatrack lets you pick a slice from SRC SETUP → SLIC, but that index
is not an LFO destination. Slice Num adds that link:

- Each audio track’s live slice index stays the stock SRC SETUP SLIC byte
  (`0x80000830 + 72·t + 1`) that playback already reads.
- On LFO SETUP, **PMTR** gains **SLIC** at **index 32**. Point an LFO at it
  and use DEP / WAVE / MULT / TRIG as usual; p-locks and scenes that move
  DEP apply through stock.
- After the LFO stores the destination word, the module publishes the high
  byte (provisional clamp 0–63) into the live SLIC byte so the played slice
  follows.
- When no LFO has written SLIC for a track, the shadow re-syncs from the
  live byte so SRC SETUP remains the base editor.

Tempo, track speed, swing and stock slice playback stay stock. This module
only addresses **which** slice.

### PMTR index choice

Coordinator lock (`internal/lfo-pmtr-index-allocation.md`): Slice Num owns
**index 32 / SLIC** (30 PROB, 31 RST, 33 SWING, 34 TSPD, 35 TLEN, 36 PHAS,
37 SPOS, 38 TSTR). Alone, poke the audio PMTR count **30 → 33** and sink
indices 30–31 so those holes do not index off a stock record. A
**base-owned LFO-destination table** is still required before several
custom destinations can coexist.

## Controls

| Control | Access | Values | Default |
| --- | --- | --- | --- |
| Slice index | Stock **SRC SETUP → SLIC** | provisional 0–63 | project’s existing value |
| LFO → SLIC | LFO SETUP → **PMTR = SLIC** (index 32) | stock LFO page | — |

No effect slot, no new Part knob page, and no FUNC+TRACK gesture (those
claims belong to other sequencer drafts when present).

## Usage

### Quick tutorial

1. Include Slice Num in a private/native build once guards are filled (not
   yet offered in the public configurator). Load a Flex or Static sample
   with several slices on an audio track and set SRC SETUP → SLIC so a
   slice is audible.
2. Hold FUNC and press LFO. Set **PMTR** to **SLIC**, raise **DEP**, pick
   WAVE (for example RND or SQR) and TRIG (FREE or HOLD).
3. Press PLAY: the track’s slice index should move with the LFO. Set DEP to
   0 or change PMTR away from SLIC to leave the last published index;
   re-edit in SRC SETUP after the destination is no longer driven.

## Compatibility and limitations

- OS 1.40C. Audio tracks T1–T8 only in 0.1.0; MIDI tracks and MIDI LFOs
  are not wired. Aimed at Flex / Static with slices; Pickup and unsliced
  samples are unmeasured.
- **PMTR index 32** is locked for SLIC; the shared lea at `0x4000d042` and
  count poke at `0x400d38a8` still need a base-owned destination table
  before several PMTR-extend modules can ship together.
- Live SLIC only; Part / battery-backed SRC SETUP copies are not rewritten
  in this draft.
- Clamp 0–63 is provisional; stock OFF encoding and per-sample slice count
  are unmeasured.
- While an LFO is writing SLIC for a track, SRC SETUP edits to that track’s
  SLIC are overwritten on publish. Clear dirty by leaving PMTR≠SLIC and
  letting sync run.
- Opening a project that stored PMTR=32 without the module is undefined
  until label/count behaviour without the module is measured.
- Hardware, `ot_emu`, USB Keep/Undo and chip timing: **not tested**.

## Tests and measurements

See [TESTING.md](TESTING.md). No performance record or hardware report
yet; `evidence/performance.json` is a coldfire template placeholder.

## Authorship and licences

jonathanwardle1992-beep: design, ColdFire unit, documentation and
thumbnail. MIT, [LICENSE](LICENSE). Site plan cites published octabam LFO
notes and poly8 SRC SETUP offsets (addresses and SHA-256 guards only; no
stock bytes). No Elektron firmware or extracted tables are included.

## Screens and audio

UI captures of SRC SETUP → SLIC and LFO SETUP with PMTR=SLIC are not made
yet. They must be real black-and-white LCD pixels (emulator framebuffer or
hardware). The module makes no sound of its own; it only moves the slice
index.
