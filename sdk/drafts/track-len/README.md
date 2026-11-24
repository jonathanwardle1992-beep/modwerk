# Track Len

USB packages contribute `ot_lfo_pmtr_dest` (MOP-48) and drop base-owned count/formatter/beq alone-sink sites. Dest lea dropped (MOP-61); base owns `0x4000d042` (`mw_lfo_pmtr_dest`).

Version: 0.1.0-experimental · author: [@jonathanwardle1992-beep](https://github.com/jonathanwardle1992-beep)

**Draft.** Parked under `sdk/drafts/track-len/` (not `sdk/octabam/modules/`).
Keep-safe Undo coexist WAV is **USB-audibleProven**
([#116](https://github.com/jonathanwardle1992-beep/modwerk/pull/116) /
mop145) — catalog listing stays **SHUT** until publishability criteria
elsewhere are met (`tests.qualification` + owner review); do **not**
force-list `sdk/catalog.json` and do **not** invent readiness. Checklist:
[MOP-113 / MOP-162](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#catalog-gate-checklist-mop-113).

## Overview

Track Len exposes track (or pattern) length as an LFO **PMTR** destination,
**TLEN** (index **35**), so stock LFOs can address length with DEP, WAVE,
MULT, TRIG, p-locks and scenes. When apply is on, the live high byte maps to
**1–64** steps and is written into the playing pattern. Default off: installing
the module alone leaves stock lengths unchanged.

PMTR draft-family map: **30 PROB**, **31 RST**, **32 SLIC**, **33 SWING**,
**34 TSPD**, then **TLEN ≥ 35** (this module uses **35**). See
[Compatibility](#compatibility-and-limitations) for the shared base-table need
before several custom PMTR modules can coexist.

## Controls

| Control | Default | Range | Notes |
| --- | --- | --- | --- |
| TLEN | off / 0 | 0–127 → length 1–64 | LFO PMTR destination; FUNC+TRACK+LEVEL edits and enables |

## Usage

1. Select an audio track. Prefer **SCALE MODE = PER TRACK** so each track has
   its own length byte.
2. Hold **FUNC + TRACK n** and turn **LEVEL** to set TLEN (toast `Tn TLEN nn`)
   and enable apply for that track.
3. Hold **FUNC** and press **LFO**; set **PMTR = TLEN** and raise **DEP** so
   the LFO sweeps length. Hold **FUNC + TRACK** and press **NO** to restore
   the saved length and disable apply (`Tn TLEN OFF`).

## Compatibility and limitations

- Firmware **1.40C**. ColdFire-only; no DSP, no effect slot.
- **Not** listed in `sdk/catalog.json` — audibleProven is not a catalog pin
  (no force-list; see MOP-162 / MOP-113 checklist).
- Audio tracks only; MIDI lengths / MIDI LFOs unwired in 0.1.0.
- In **NORMAL** scale mode, TLEN writes the shared pattern length (`+0x8e53`),
  so every track shares that write.
- Enable / length words are **DRAM-only** in this draft (do not survive reboot).
- Intended UI-claim overlap with Trig Prob / Seq Pos drafts on
  `FUNC+TRACK+LEVEL` (and Seq Pos on `FUNC+TRACK+NO`); list those conflicts
  once the modules are in-tree.
- **Shared base-table need:** the audio PMTR count poke (`0x400d38a8`) and
  destination lea (`0x4000d042`) cannot be owned by each custom-PMTR module.
  A base-owned PMTR-extension table is required before catalogue coexistence
  with Trig Prob / Seq Reset / Seq Pos.
- MOP-16: private USB load+Undo of pad_to=8 dest stub OK (`evidence/usb-ram-trial-2026-11-22.md`). Early stub trial: audible TLEN / panel / Keep / ot_emu not observed; no force-list.
- Linked `unit.s` is the production TLEN=35 pad_to=8 dest stub; full length/apply draft is `unit.full.s`. Index-31 stub archived as `unit.evidence-stub.s`. Twin Undo of production-index package `0b625b535ec50884…` recorded (MOP-16/18/22).
- Keep-safe Undo audible claim:
  [mop145](evidence/usb-audible-mop145-2026-11-24.md) / [#116](https://github.com/jonathanwardle1992-beep/modwerk/pull/116)
  (onset Δ +526; peaks near-null). Protocol tip:
  [MOP-106 fixture](evidence/next-audible-fixture-mop106-2026-11-24.md)
  (queue lever #4 after MOP-100; catalog gate MOP-84).

## Tests and measurements

See [TESTING.md](TESTING.md). fill_guards + USB Undo stub done (MOP-16); native
verify of the production path, emulator, audible/panel and Keep remain open.

## Authorship and licences

Original work by jonathanwardle1992-beep, MIT ([LICENSE](LICENSE)). Site plan
uses published addresses and SHA-256 guards only. No Elektron firmware,
extracted routines or tables.

## Screens and audio

No LCD captures or audio preview yet. Planned: FUNC+TRACK+LEVEL toast and
LFO SETUP with PMTR=TLEN.
