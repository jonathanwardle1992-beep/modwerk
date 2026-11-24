# Time Stretch

USB packages contribute `ot_lfo_pmtr_dest` (MOP-48) and drop base-owned count/formatter/beq alone-sink sites. Dest lea dropped (MOP-61); base owns `0x4000d042` (`mw_lfo_pmtr_dest`).

Version: `0.1.0-experimental` · author: [@jonathanwardle1992-beep](https://github.com/jonathanwardle1992-beep)

Exposes each audio track’s **SRC SETUP → TSTR** value as LFO **PMTR**
destination **TSTR**, so stock LFOs can address timestretch mode. ColdFire
only (no DSP, no effect slot). Original OS 1.40C.

**Draft.** Parked under `sdk/drafts/time-stretch/` (not `sdk/octabam/modules/`)
until stock-guard hashes, native packages, emulator and hardware evidence
exist. Keep-safe Undo coexist WAV is **USB-audibleProven**
([#119](https://github.com/jonathanwardle1992-beep/modwerk/pull/119) /
mop147) — catalog listing stays **SHUT** until publishability criteria
elsewhere are met (`tests.qualification` + owner review); do **not**
force-list `sdk/catalog.json` and do **not** invent readiness. Checklist:
[MOP-113 / MOP-162](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#catalog-gate-checklist-mop-113).
Keep-safe audible protocol tip:
[MOP-107 fixture](evidence/next-audible-fixture-mop107-2026-11-24.md)
(queue lever #5 after MOP-100; catalog gate MOP-84). See
[INVESTIGATION.md](INVESTIGATION.md) and [TESTING.md](TESTING.md).

![Time Stretch thumbnail: stretch modes feeding LFO PMTR TSTR](presentation/thumbnail.svg)

## Overview

Stock Octatrack lets you set timestretch from SRC SETUP → TSTR, but that
mode is not an LFO destination. Time Stretch adds that link:

- Each Flex/Static track’s live TSTR stays the stock SRC SETUP byte
  (`0x80000830 + 72·t + 4`) that playback already reads.
- On LFO SETUP, **PMTR** gains **TSTR** at **index 38**. Point an LFO at it
  and use DEP / WAVE / MULT / TRIG as usual; p-locks and scenes that move
  DEP apply through stock.
- After the LFO stores the destination word, the module maps the high byte
  to **OFF / AUTO / NORM / BEAT** (0..3) and publishes into the live TSTR
  byte so stretch mode follows.
- When no LFO has written TSTR for a track, the shadow re-syncs from the
  live byte so SRC SETUP remains the base editor.

Tempo, track speed, swing and stock stretch playback stay stock. This
module only addresses **which stretch mode**.

### PMTR index choice

Coordinator lock assigns **38** to TSTR after PROB/RST/SLIC/SWING/TSPD/TLEN/PHAS/SPOS
(30–37). Growing the audio PMTR count alone would poke **30 → 39**, leaving
30–37 reserved (possibly unlabeled) until a **base-owned LFO-destination
table** assigns contiguous indices and labels. Prefer that shared table over
pairwise lea/count conflicts.

## Controls

| Control | Access | Values | Default |
| --- | --- | --- | --- |
| Timestretch mode | Stock **SRC SETUP → TSTR** | OFF / AUTO / NORM / BEAT | project’s existing value |
| LFO → TSTR | LFO SETUP → **PMTR = TSTR** (index 38) | 0–127 → modes 0..3 | — |

No effect slot, no new Part knob page, and no FUNC+TRACK gesture.

## Usage

### Quick tutorial

1. Include Time Stretch in a private/native build once guards are filled (not
   yet offered in the public configurator). Load a Flex or Static sample on
   an audio track and set SRC SETUP → TSTR so a stretch mode is audible.
2. Hold FUNC and press LFO. Set **PMTR** to **TSTR**, raise **DEP**, pick
   WAVE (for example RND or SQR) and TRIG (FREE or HOLD).
3. Press PLAY: the track’s stretch mode should step with the LFO. Set DEP to
   0 or change PMTR away from TSTR to leave the last published mode;
   re-edit in SRC SETUP after the destination is no longer driven.

## Compatibility and limitations

- OS 1.40C. Audio tracks T1–T8 only in 0.1.0; MIDI tracks and MIDI LFOs
  are not wired. Aimed at Flex / Static; Pickup and machines without SRC
  SETUP TSTR are unwired.
- **PMTR index 38** follows the coordinator map; the shared lea at
  `0x4000d042` and count poke at `0x400d38a8` still need a base-owned
  destination table (or declared conflicts) before several PMTR-extend
  modules can ship together.
- Live TSTR only; Part / battery-backed SRC SETUP copies are not rewritten
  in this draft.
- Maps to stock modes 0..3 only; Repitch’s RPCH (4) is not selected by the
  LFO map in 0.1.0.
- Shadow words are DRAM-only and do not survive reboot.
- MOP-16: private USB load+Undo of pad_to=8 dest stub OK (`evidence/usb-ram-trial-2026-11-22.md`). Audible TSTR / panel / Keep / ot_emu not observed; no force-list.
- Linked `unit.s` is the production TSTR=38 pad_to=8 dest stub; full publish draft is `unit.full.s`. Index-31 stub archived as `unit.evidence-stub.s`. Twin Undo of production-index package `e8d00ee0479fd276…` recorded (MOP-16/18/22); audible/Keep not observed.
- **Not** listed in `sdk/catalog.json` until stock_guard hashes, packages and
  evidence exist (no force-list).

## Tests and measurements

See [TESTING.md](TESTING.md). fill_guards + USB Undo stub done (MOP-16); native
verify of the production path, emulator, audible/panel and Keep remain open.

## Authorship and licences

Original work by jonathanwardle1992-beep, MIT ([LICENSE](LICENSE)). Site plan
uses published addresses and SHA-256 guards only. No Elektron firmware,
extracted routines or tables.

## Screens and audio

No LCD captures or audio preview yet. Planned: SRC SETUP → TSTR and LFO
SETUP with PMTR=TSTR.
