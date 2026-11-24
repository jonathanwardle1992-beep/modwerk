# Slice Num changelog

Draft notes only. Community `src/community/module-changelogs/` entries are
added when the module is catalog-listed.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-162)

- Tip-docs: restamp catalog-gate / README / TESTING / INVESTIGATION pointers
  at MOP-162 / MOP-113 checklist (8/9 audibleProven after #130/#131; pin
  still **SHUT**; #9 PROB mop160 miss — **not** 9/9). No USB twin /
  Accept / catalog force-list.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-152)

- Tip-docs honesty: USB-audibleProven under coexist Keep-safe Undo (#114 /
  mop135), but catalog listing remains **SHUT** until publishability
  criteria elsewhere are met — do not invent readiness; never force-list
  `sdk/catalog.json`. Cross-link MOP-152 / MOP-113 checklist; README /
  TESTING / INVESTIGATION / catalog-gate pointers restated.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-135)

- Keep-safe Undo coexist WAV A/B after mop141/mop128 tips: PMTR **32**,
  peeks moved (live SRC SLIC samples in 0..63), onset Δ **+860** samples
  → audibleProven (peaks near-null). Use mop72 tip-matched `slice-num`
  452 B (268 B stub misses dest). `evidence/usb-audible-mop135-2026-11-24.md`.
  No Accept / catalog pin. Next queue lever: TLEN.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-142)

- Tip-only post-SLIC handoff pointer: after SLIC Undo peeks/WAV + Undo `[]`
  + Jon PC, next USB is queue #4 TLEN (MOP-129; coexist dest **35**). Hub
  `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-142). No USB twin / Accept /
  catalog pin; no invented audible claims.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-141)

- Tip-only one-page Keep-safe Undo **peeks** cheat for queue #3 SLIC under
  coexist MWMS (dest **32**) — mop117-style; USB operator path after Jon
  PC unmistakable. Hub `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-141)
  cross-links mop105 peeks + MOP-117 #3 + MOP-128 WAV trial. No USB twin /
  Accept / catalog pin; leave siblings alone; no invented audible claims.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-128)

- Tip-only executable Keep-safe Undo trial sheet for queue #3 SLIC — next
  USB after the TSPD session once SWING #1 is audibleProven (#97) and the
  TSPD tip landed (#98 / MOP-126). Prefer tip-matched coexist MWMS when dial
  needs peers (alone dial-max 30 vs dest **32**; #95/#96), mop105 peeks +
  WAV plan. Hub `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-128). Fixture
  envelope updated to prefer coexist. No USB twin / Accept / catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-96)

- Hygiene: drop stale “fill/plan `0x4000d07a` → sn_after_store” / “until store
  sites guarded” tips in INVESTIGATION, manifest, archive `unit.full.s`.
  MOP-72 `sn_on_store` is the publish path. Tip docs only — no twin / Accept /
  catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-105)

- Tip-only Keep-safe Undo audible protocol for lever #3 SLIC:
  `evidence/next-audible-fixture-mop105-2026-11-24.md` (preflight peeks on
  live SRC SETUP / `after_store`, WAV A/B compare plan, MOP-76 twin trap).
  Links MOP-100 queue + MOP-84 catalog gate. No USB twin / Accept / catalog
  pin; leaves mop102 / mop98 / mop104 alone.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-93)

- `fill_guards.py`: store span is hash-only; footer says do **not** private-detour
  `0x4000d07a` (contribute `sn_on_store`). Tip docs only — no twin / Accept /
  catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-82)

- Archive `unit.full.s` ColdFire assemble: dbra→subq/bpl, movem lea-frame,
  lsr.l / addi.l, immediate-to-indexed via moveq (scratch preserved), and
  (track-len) `PAT_*` via `adda.l` for >±32K An displacement. Linked `unit.s`
  unchanged. Cloud assemble only — no USB twin / Accept / catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-72)

- Contribute ABI 2: `sn_lfo_pmtr.after_store` → `sn_on_store` publishes the
  high byte (clamped 0..63) into live SRC SETUP SLIC
  (`0x80000830 + 72·t + 1`). Base `mw_lfo_pmtr_store` calls it; this package
  does not claim `0x4000d07a`. Keep-safe Undo twin evidence in Project store
  `mop72-remaining-after-store`. No Accept / catalog pin / elemod flash.

## 0.1.0-experimental — 2026-11-22

- Draft: stock SRC SETUP SLIC as LFO PMTR destination SLIC (index 32). Full publish path (high byte → live SRC SETUP SLIC at `0x80000830 + 72·t + 1`) retained in `unit.full.s`. Base edit stays on stock SRC SETUP → SLIC.
- PMTR map (coordinator lock): 30 PROB, 31 RST, **32 SLIC**, 33 SWING, 34 TSPD, 35 TLEN, 36 PHAS, 37 SPOS, 38 TSTR. Alone pokes audio PMTR count 30→33 and sinks 30–31. Documents shared base-table need for multi-module PMTR growth and destination-lea multiplexing.
- Parked under `sdk/drafts/slice-num/` (not `sdk/octabam/modules/`). Not catalog-listed.
- MOP-16 (22 Nov 2026, self-hosted, base `6d23e888…`, not `--dev`): `fill_guards` from local 1.40C; ColdFire-safe shipped `unit.s` is a **pad_to=8** dest stub (count poke → 32, own index **31**, sink 30) for USB load; private package 282 B `826d3e57…`; RAM **Undo** 10 s OK. **No Keep / no force-list.** Audible LFO→SLIC **not observed** (base without `--dev`). Production index 32 stays deferred until a base-owned destination table exists and audible behaviour is proven.
