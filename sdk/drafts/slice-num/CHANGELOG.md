# Slice Num changelog

Draft notes only. Community `src/community/module-changelogs/` entries are
added when the module is catalog-listed.

## 0.1.0-experimental — 2026-11-22

- Draft: stock SRC SETUP SLIC as LFO PMTR destination SLIC (index 32). Publishes the LFO high byte into the live SRC SETUP SLIC byte at `0x80000830 + 72·t + 1`. Base edit stays on stock SRC SETUP → SLIC.
- PMTR map (coordinator lock): 30 PROB, 31 RST, **32 SLIC**, 33 SWING, 34 TSPD, 35 TLEN, 36 PHAS, 37 SPOS, 38 TSTR. Alone pokes audio PMTR count 30→33 and sinks 30–31. Documents shared base-table need for multi-module PMTR growth and destination-lea multiplexing.
- Parked under `sdk/drafts/slice-num/` (not `sdk/octabam/modules/`) until stock_guard spans, packages and evidence exist. Not catalog-listed.
