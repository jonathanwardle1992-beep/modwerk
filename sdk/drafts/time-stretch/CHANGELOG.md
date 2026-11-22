# Time Stretch changelog

Draft notes only. Community `src/community/module-changelogs/` entries are
added when the module is catalog-listed.

## 0.1.0-experimental — 2026-11-22

- Draft: SRC SETUP TSTR (timestretch mode) as LFO PMTR destination TSTR (index 38). Maps LFO high byte to OFF/AUTO/NORM/BEAT and publishes into the live SRC SETUP TSTR byte. Base edit stays on stock SRC SETUP → TSTR.
- PMTR map: 30 PROB, 31 RST, 32 SLIC, 33 SWING, 34 TSPD, 35 TLEN, 36 PHAS, 37 SPOS, 38 TSTR. Alone pokes audio PMTR count 30→39 and sinks 30..37. Documents shared base-table need for multi-module PMTR growth and destination-lea multiplexing.
- Parked under sdk/drafts/time-stretch/ (not sdk/octabam/modules/) until stock_guard spans, packages and evidence exist. Not catalog-listed. Shadow words are DRAM-only; RPCH (mode 4) is not LFO-selected in 0.1.0.
