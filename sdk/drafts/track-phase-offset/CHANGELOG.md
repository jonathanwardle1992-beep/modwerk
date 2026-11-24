# Track Phase Offset changelog

Draft notes only. Community `src/community/module-changelogs/` entries are
added when the module is catalog-listed.

## 0.1.0-experimental — 2026-11-24 (MOP-73 fire-time bias)

- Detour `0x400a2e12` pad_to=10 → `po_fire`: after stock's `lea 0x80001904` +
  `move.l d0,(a0,a1.l*4)` on the audio tick, add signed offset
  `(high byte of poff_w[t]) - 64` (−64..+63) onto that fire-time long.
- `po_lfo_pmtr.after_store` stays **NULL** — live effect is the fire-time
  site, not a continuous field publish (honest after MOP-72).
- Keep-safe Undo twin prove records the installed jmp and fire-time movement
  under PLAY when PMTR=PHAS. Audible micro-timing / Keep still open. Still
  under `sdk/drafts/`; **not** catalog-listed.

## 0.1.0-experimental — 2026-11-22

- Draft: per-track phase offset as LFO PMTR destination PHAS (index 36).
- Parked under `sdk/drafts/`; not catalog-listed.
