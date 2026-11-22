# Track Len changelog

Draft notes only. Community `src/community/module-changelogs/` entries are
added when the module is catalog-listed.

## 0.1.0-experimental — 2026-11-22

- Draft: track/pattern length as LFO PMTR destination TLEN (index 35), FUNC+TRACK+LEVEL panel edit, FUNC+TRACK+NO restore.
- PMTR map: 30 PROB, 31 RST, 32 SLIC, 33 SWING, 34 TSPD, then TLEN at ≥35 (this module uses 35). Alone pokes audio PMTR count 30→36. Documents shared base-table need for multi-module PMTR growth and destination-lea multiplexing.
- Not listed in the configurator yet: stock_guard spans, native packages, emulator and hardware evidence are still required. Enable/length words are DRAM-only in this draft (do not survive reboot).
- Parked under sdk/drafts/track-len/ (not sdk/octabam/modules/) until stock_guard spans, packages and evidence exist.
