# Track Len changelog

Draft notes only. Community `src/community/module-changelogs/` entries are
added when the module is catalog-listed.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-162)

- Tip-docs: restamp catalog-gate / README / TESTING / INVESTIGATION pointers
  at MOP-162 / MOP-113 checklist (8/9 audibleProven after #130/#131; pin
  still **SHUT**; #9 PROB mop160 miss — **not** 9/9). No USB twin /
  Accept / catalog force-list.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-152)

- Tip-docs honesty: USB-audibleProven under coexist Keep-safe Undo (#116 /
  mop145), but catalog listing remains **SHUT** until publishability
  criteria elsewhere are met — do not invent readiness; never force-list
  `sdk/catalog.json`. Cross-link MOP-152 / MOP-113 checklist; README /
  TESTING / INVESTIGATION / catalog-gate pointers restated.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-146)

- Tip-only post-TLEN handoff pointer: after TLEN Undo peeks/WAV + Undo `[]`
  + Jon PC, next USB is queue #5 TSTR (MOP-130 tip; coexist dest **38**).
  Hub `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-146). No USB twin /
  Accept / catalog pin; no invented audible claims.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-145)

- Keep-safe Undo coexist WAV A/B after mop129 tip: PMTR **35**, peeks
  moved (`tr+0x50` samples in 1..64), onset Δ **+526** samples →
  audibleProven (peaks near-null). `evidence/usb-audible-mop145-2026-11-24.md`.
  No Accept / catalog pin. Next queue lever: TSTR.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-142)

- Tip-only post-SLIC handoff: after SLIC Undo peeks/WAV + Undo `[]` + Jon
  PC, next USB is queue #4 TLEN (MOP-129 tip; coexist dest **35**). Hub
  `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-142). No USB twin / Accept /
  catalog pin; no invented audible claims.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-129)

- Tip-only executable Keep-safe Undo trial sheet for queue #4 TLEN — next
  USB after SLIC #3 peeks (mop105; leave SLIC sibling tip alone). Prefer
  tip-matched coexist MWMS when dial needs peers (alone dial-max 30 vs
  dest **35**; #95/#96), mop106 peeks + WAV plan. Hub
  `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-129). Fixture envelope
  updated to prefer coexist. No USB twin / Accept / catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-106)

- Tip-only Keep-safe Undo audible protocol for lever #4 TLEN:
  `evidence/next-audible-fixture-mop106-2026-11-24.md` (preflight peeks on
  `tr+0x50` / `after_store`, WAV A/B compare plan, MOP-76 twin trap).
  Links MOP-100 queue + MOP-84 catalog gate. No USB twin / Accept / catalog
  pin; leaves mop104 TSPD and mop98 twin alone.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-96)

- Hygiene: drop stale “provisional → tl_lfo_store fill” / “until store sites
  guarded” tips in INVESTIGATION, manifest, archive `unit.full.s`. MOP-72
  `tl_on_store` is the publish path. Tip docs only — no twin / Accept /
  catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-93)

- `fill_guards.py`: rename stale `tl_lfo_store` site label; footer says do **not**
  private-detour `0x4000d07a` (contribute `tl_on_store`). Tip docs only — no twin /
  Accept / catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-82)

- Archive `unit.full.s` ColdFire assemble: dbra→subq/bpl, movem lea-frame,
  lsr.l / addi.l, immediate-to-indexed via moveq (scratch preserved), and
  (track-len) `PAT_*` via `adda.l` for >±32K An displacement. Linked `unit.s`
  unchanged. Cloud assemble only — no USB twin / Accept / catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-72)

- Contribute ABI 2: `tl_lfo_pmtr.after_store` → `tl_on_store` maps the high
  byte onto length 1..64 and publishes into pattern track length
  (`tr+0x50`). Base `mw_lfo_pmtr_store` calls it; this package does not claim
  `0x4000d07a`. Keep-safe Undo twin evidence in Project store
  `mop72-remaining-after-store`. NORMAL scale-mode shared pattern length and
  panel enable/restore remain in `unit.full.s`. No Accept / catalog pin /
  elemod flash.

## 0.1.0-experimental — 2026-11-22

- Draft: track/pattern length as LFO PMTR destination TLEN (index 35), FUNC+TRACK+LEVEL panel edit, FUNC+TRACK+NO restore.
- PMTR map: 30 PROB, 31 RST, 32 SLIC, 33 SWING, 34 TSPD, then TLEN at ≥35 (this module uses 35). Alone pokes audio PMTR count 30→36. Documents shared base-table need for multi-module PMTR growth and destination-lea multiplexing.
- Not listed in the configurator yet: stock_guard spans, native packages, emulator and hardware evidence are still required. Enable/length words are DRAM-only in this draft (do not survive reboot).
- Parked under sdk/drafts/track-len/ (not sdk/octabam/modules/) until stock_guard spans, packages and evidence exist.
- MOP-16 (22 Nov 2026): fill_guards from local 1.40C; ColdFire pad_to=8 dest stub in unit.s; private USB package 282 B `5bb5352f…`; 10 s RAM trial + Undo on base `6d23e888…`. No Keep / no force-list. Production TLEN=35 logic retained in unit.full.s (pad_to=8 rejoin). Audible/panel behaviour not observed.
