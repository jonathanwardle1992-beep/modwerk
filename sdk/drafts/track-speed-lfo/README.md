# Track Speed LFO

USB packages contribute `ot_lfo_pmtr_dest` (MOP-48) and drop base-owned count/formatter/beq alone-sink sites. Dest lea dropped (MOP-61); base owns `0x4000d042` (`mw_lfo_pmtr_dest`).

Version: `0.1.0-experimental` · author: [@jonathanwardle1992-beep](https://github.com/jonathanwardle1992-beep)

Maps each audio track’s **scale (speed)** to a new LFO **PMTR** destination,
**TSPD**, so stock LFOs can address track speed. ColdFire only (no DSP, no
effect slot). Original OS 1.40C.

**Draft** under `sdk/drafts/track-speed-lfo/` (outside the publication
tree). Linked `unit.s` is the **production TSPD=34** ColdFire unit.
MOP-71 publish uses contribute `after_store` → `ts_on_store` (base owns
the dest store; do not private-detour `ts_lfo_store`). A prior private USB
RAM **Undo** of an index-31 stub is retained as `unit.stub.s`
([evidence/usb-ram-trial-2026-11-22.md](evidence/usb-ram-trial-2026-11-22.md)).
Keep-safe Undo coexist WAV is **USB-audibleProven**
([#101](https://github.com/jonathanwardle1992-beep/modwerk/pull/101) /
mop127) — catalog listing stays **SHUT** until publishability criteria
elsewhere are met (`tests.qualification` + measured cycles / stronger
PER-TRACK evidence if required + owner review); do **not** force-list
`sdk/catalog.json` and do **not** invent readiness. Checklist:
[MOP-113 / MOP-137](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#catalog-gate-checklist-mop-113).
Keep-safe audible protocol tip: [MOP-104 fixture](evidence/next-audible-fixture-mop104-2026-11-24.md)
(queue lever #2 after MOP-100; catalog gate MOP-84). Release notes:
[CHANGELOG.md](CHANGELOG.md). See
[INVESTIGATION.md](INVESTIGATION.md) and [TESTING.md](TESTING.md).

![Track Speed LFO thumbnail: scale steps feeding LFO PMTR TSPD](presentation/thumbnail.svg)

## Overview

Stock Octatrack track speed is set on the **SCALE** page (2X … 1/8X), but it
is not an LFO destination. Track Speed LFO adds that link:

- Each audio track’s scale index (0–6) stays the stock sequencer value
  Euclid and playmodes already follow (`tr+0x51`).
- On LFO SETUP, **PMTR** gains **TSPD** (**index 34**). Point an LFO at it
  and use DEP / WAVE / MULT / TRIG as usual; p-locks and scenes that move
  DEP apply through stock.
- After the LFO stores the destination word, the module maps the high byte
  onto the seven stock speeds and publishes into the track’s scale byte so
  timing follows live.
- When no LFO has written TSPD for a track, the shadow re-syncs from the
  track byte so the stock SCALE page remains the base editor.

Tempo, swing and trig conditions stay stock. This module only addresses
**track scale/speed**.

### Why index 34

Coordinated draft map: **30 PROB**, **31 RST**, **32 SLIC**, **33 SWING**,
**34 TSPD**. This module takes **34** so it does not collide. Growing the
PMTR count and sharing the destination `lea` still need a **base-owned
extension table** before several of those modules can ship in one remix;
see [INVESTIGATION.md](INVESTIGATION.md).

## Controls

| Control | Access | Values | Default |
| --- | --- | --- | --- |
| Track scale / speed | Stock **SCALE** page (PER TRACK for per-track effect) | 2X, 3/2X, 1X, 3/4X, 1/2X, 1/4X, 1/8X | project’s existing value |
| LFO → TSPD | LFO SETUP → **PMTR = TSPD** | stock LFO page | — |

No effect slot and no new Part knob page. No FUNC+TRACK+LEVEL gesture
(reserved by other drafts for different editors).

## Usage

### Quick tutorial

1. Include Track Speed LFO in a private/native build once guards are filled
   (not yet offered in the public configurator). Put a clear rhythm on an
   audio track, open SCALE, choose **PER TRACK**, and set that track away
   from 1X so speed changes are audible.
2. Hold FUNC and press LFO. Set **PMTR** to **TSPD**, raise **DEP**, pick
   WAVE (for example TRI or SQR) and TRIG (FREE or HOLD).
3. Press PLAY: the track’s scale should move with the LFO (faster ↔
   slower). Set DEP to 0 or change PMTR away from TSPD to leave the scale
   at the last published value; re-edit on the SCALE page after the
   destination is no longer driven.

## Compatibility and limitations

- OS 1.40C. Audio tracks T1–T8 only in 0.1.0; MIDI tracks and MIDI LFOs
  are not wired.
- **PMTR index 34** by design (map: 30 PROB, 31 RST, 32 SLIC, 33 SWING).
  Alone, this draft would grow the count to 35 and sink dials of 30..33
  into a harmless halfword until those modules / a base table fill them.
- Under **NORMAL** scale mode the pattern scale still wins; switch to
  **PER TRACK** for per-track LFO effect. 0.1.0 does not auto-switch.
- While an LFO is writing TSPD for a track, SCALE edits to that track are
  overwritten on publish. Clear dirty by leaving PMTR≠TSPD and letting
  sync run.
- USB RAM **Undo** for the temporary pad_to=8 stub (index 31): reported
  (no Keep). Production TSPD=34 unit is linked; audible behaviour, store
  publish wiring, `ot_emu` and chip timing: **not tested**.

## Tests and measurements

See [TESTING.md](TESTING.md) and [evidence/hardware.md](evidence/hardware.md).
`evidence/performance.json` remains a coldfire template placeholder.

## Authorship and licences

jonathanwardle1992-beep: design, ColdFire unit, documentation and
thumbnail. MIT, [LICENSE](LICENSE). Site plan cites published octabam LFO
notes and Euclid / playmodes sequencer-record offsets (addresses and
SHA-256 guards only; no stock bytes). No Elektron firmware or extracted
tables are included.

## Screens and audio

UI captures of the SCALE page and LFO SETUP with PMTR=TSPD are not made
yet. They must be real black-and-white LCD pixels (emulator framebuffer or
hardware). The module makes no sound of its own; it only moves timing.
