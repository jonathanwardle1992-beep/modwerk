# Track Speed LFO — draft release notes

Catalog `src/community/module-changelogs/` entries are for listed modules
only. Keep this file until the module is promoted out of `sdk/drafts/` and
listed in `sdk/catalog.json`.

## 0.1.0-experimental — 2026-11-22

- Draft: maps per-track scale/speed (SCALE page, indices 0–6 / 2X–1/8X) to
  LFO PMTR destination TSPD at index 34, with shadow halfwords, dirty
  publish into the pattern track scale byte, and sync from the stock SCALE
  menu when not driven.
- PMTR index 34 follows the coordinated map 30 PROB / 31 RST / 32 SLIC /
  33 SWING / 34 TSPD (reassigned from an earlier 31 draft claim). Documents
  the shared base-owned PMTR extension table needed before several of these
  modules can ship together; alone this draft would grow the count to 35
  and sink 30..33.
- Staged in `sdk/drafts/track-speed-lfo/` so the publication check does not
  require qualification evidence before listing. **Not** force-listed.
- Documentation (same version): private USB RAM Undo of a ColdFire
  `pad_to=8` dest stub is recorded under `evidence/` (MOP-16; package
  `3a83ba0a…`, base `6d23e888…`). Linked `unit.s` is that stub (temporary
  index 31 / count 32); production TSPD=34 remains in `unit.full.s`. No
  Keep, no audible TSPD=34 claim, no catalog list.
