# Time Stretch changelog

Draft notes only. Community `src/community/module-changelogs/` entries are
added when the module is catalog-listed.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-162)

- Tip-docs honesty: USB-audibleProven under coexist Keep-safe Undo (#119 /
  mop147), but catalog listing remains **SHUT** until publishability
  criteria elsewhere are met — do not invent readiness; never force-list
  `sdk/catalog.json`. Cross-link MOP-162 / MOP-113 checklist; README /
  TESTING / INVESTIGATION / catalog-gate pointers restated.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-149)

- Tip-only post-TSTR handoff pointer: after TSTR Undo peeks/WAV + Undo
  `[]` + Jon PC, next USB is queue #6 RST (MOP-131 tip; coexist dest
  **31**). Hub `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-149). Cites
  mop147 claim only; no USB twin / Accept / catalog pin; no invented
  audible claims.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-147)

- USB Keep-safe Undo audible claim for queue #5 TSTR: tip-matched coexist
  MWMS hit PMTR **38**; peeks moved (`0x80000834` `0,1,2`); WAV onset Δ
  **+1903** samples → audibleProven (peaks/ZC near-null disclosed). Undo
  → `[]`. No Accept / lifecycle / catalog pin. Evidence
  `evidence/usb-audible-mop147-2026-11-24.md`. Next: #6 RST after Jon PC.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-146)

- Tip-only post-TLEN handoff: after TLEN Undo peeks/WAV + Undo `[]` + Jon
  PC, next USB is queue #5 TSTR (MOP-130 tip; coexist dest **38**). Hub
  `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-146). No USB twin / Accept /
  catalog pin; no invented audible claims.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-130)

- Tip-only executable Keep-safe Undo trial sheet for queue #5 TSTR — after
  TLEN tip (#100 / MOP-129). Prefer tip-matched coexist MWMS when dial
  needs peers (alone dial-max 30 vs dest **38**; same ABI as SWING / TSPD
  / SLIC / TLEN), mop107 peeks + WAV plan. Hub
  `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-130). Fixture envelope
  updated to prefer coexist. No USB twin / Accept / catalog pin; leaves
  sibling tip drafts alone.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-107)

- Tip-only Keep-safe Undo audible protocol for lever #5 TSTR:
  `evidence/next-audible-fixture-mop107-2026-11-24.md` (preflight peeks on
  live SRC SETUP / `after_store`, WAV A/B compare plan, MOP-76 twin trap).
  Links MOP-100 queue + MOP-84 catalog gate. No USB twin / Accept / catalog
  pin; leaves mop104 TSPD / mop106 TLEN / mop98 alone.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-96)

- Hygiene: drop stale “fill/plan `0x4000d07a` → xs_after_store” / “until store
  sites guarded” tips in INVESTIGATION, manifest, archive `unit.full.s`.
  MOP-72 `xs_on_store` is the publish path. Tip docs only — no twin / Accept /
  catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-93)

- `fill_guards.py`: store span is hash-only; footer says do **not** private-detour
  `0x4000d07a` (contribute `xs_on_store`). Tip docs only — no twin / Accept /
  catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-82)

- Archive `unit.full.s` ColdFire assemble: dbra→subq/bpl, movem lea-frame,
  lsr.l / addi.l, immediate-to-indexed via moveq (scratch preserved), and
  (track-len) `PAT_*` via `adda.l` for >±32K An displacement. Linked `unit.s`
  unchanged. Cloud assemble only — no USB twin / Accept / catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-72)

- Contribute ABI 2: `xs_lfo_pmtr.after_store` → `xs_on_store` maps the high
  byte onto TSTR mode 0..3 (OFF/AUTO/NORM/BEAT) and publishes into live SRC
  SETUP TSTR (`0x80000830 + 72·t + 4`). Base `mw_lfo_pmtr_store` calls it;
  this package does not claim `0x4000d07a`. Keep-safe Undo twin evidence in
  Project store `mop72-remaining-after-store`. No Accept / catalog pin /
  elemod flash.

## 0.1.0-experimental — 2026-11-22

- Draft: SRC SETUP TSTR (timestretch mode) as LFO PMTR destination TSTR (index 38). Maps LFO high byte to OFF/AUTO/NORM/BEAT and publishes into the live SRC SETUP TSTR byte. Base edit stays on stock SRC SETUP → TSTR.
- PMTR map: 30 PROB, 31 RST, 32 SLIC, 33 SWING, 34 TSPD, 35 TLEN, 36 PHAS, 37 SPOS, 38 TSTR. Alone pokes audio PMTR count 30→39 and sinks 30..37. Documents shared base-table need for multi-module PMTR growth and destination-lea multiplexing.
- Parked under sdk/drafts/time-stretch/ (not sdk/octabam/modules/) until stock_guard spans, packages and evidence exist. Not catalog-listed. Shadow words are DRAM-only; RPCH (mode 4) is not LFO-selected in 0.1.0.
- MOP-16 (22 Nov 2026): fill_guards from local 1.40C; ColdFire pad_to=8 dest stub in unit.s; private USB package 282 B `e9181201…`; 10 s RAM trial + Undo on base `6d23e888…`. No Keep / no force-list. Production TSTR=38 logic retained in unit.full.s (pad_to=8 rejoin). Audible/panel behaviour not observed.

