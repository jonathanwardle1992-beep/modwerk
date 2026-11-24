# Swing LFO — draft release notes

Catalog `src/community/module-changelogs/` entries are for listed modules
only. Keep this file until the module is promoted out of `sdk/drafts/` and
listed in `sdk/catalog.json`.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-162)

- Tip-docs: point README / verify string at MOP-162 / MOP-113 catalog-gate
  checklist (8/9 audibleProven; pin still **SHUT**; #9 PROB mop160 miss —
  **not** 9/9). No USB twin / Accept / catalog force-list.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-152)

- Tip-docs: point README / verify string at MOP-152 / MOP-113 catalog-gate
  checklist after mop148 (four levers audibleProven; pin still SHUT). No
  USB twin / Accept / catalog force-list.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-140)

- Tip-docs honesty: USB-audibleProven under coexist Keep-safe Undo (#97 /
  mop125), but catalog listing remains SHUT until publishability criteria
  elsewhere are met — do not invent readiness; never force-list. README +
  TESTING restated; cross-link MOP-137 / MOP-113 checklist. No USB twin /
  Accept / draft code change.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-137)

- Tip-docs: refresh MOP-84 catalog-gate + MOP-113 hub checklist — mop125
  audibleProven stands; catalog pin still SHUT; coexist dial-max /
  Keep-safe Undo + PC / Screen Off soft traps restated. No USB twin /
  Accept / catalog force-list.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-125)

- Keep-safe Undo coexist WAV A/B after tip24 restore: PMTR **33**, peeks
  moved, onset Δ **+2113** samples → audibleProven (peaks near-null).
  `evidence/usb-audible-mop125-2026-11-24.md`. No Accept / catalog pin.
  TSPD queue #2 not started (WAV not blocked).

## 0.1.0-experimental — docs note 2026-11-24 (MOP-122)

- Tip-only ABI/UI diagnosis after MOP-121 / #94 USB dial probe: alone
  package `after_store` wired, but base SETUP count = 30 + N unique indexes
  so dial max stays **30** while SWING registers at **33** (resolve miss).
  USB coexist peeks already on main (`usb-dial-mop122-…`). See
  `evidence/dial-max-diagnosis-mop122-2026-11-24.md`. Next = audible WAV on
  coexist. No USB twin / Accept / catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-96)

- Archive `unit.full.s` header: drop “store-site detour deferred” tip; linked
  path stays contribute `sw_on_store`. Tip docs only — no twin / Accept /
  catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-103)

- Tip-only Keep-safe Undo audible protocol for lever #1 SWING:
  `evidence/next-audible-fixture-mop103-2026-11-24.md` (preflight peeks,
  WAV A/B compare plan, MOP-76 twin trap). Links MOP-100 queue + MOP-84
  catalog gate. No USB twin / Accept / catalog pin; leaves mop102 / mop98
  alone.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-92)

- Hygiene: drop stale “wire private `0x4000d07a` / store deferred” tips in
  hardware.md, manifest, octamod, README, INVESTIGATION, verify. MOP-71
  `sw_on_store` is the publish path; next gate is audible swing. Tip docs
  only — no USB twin / Accept / catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-71)

- Contribute ABI 2: `sw_lfo_pmtr.after_store` → `sw_on_store` publishes the
  high byte into pattern track swing (`tr+0x52`). Base `mw_lfo_pmtr_store`
  calls it; this package does not claim `0x4000d07a`. Keep-safe Undo twin
  evidence in Project store `mop71-peer-after-store`. No Accept / catalog
  pin / elemod flash.

## 0.1.0-experimental — docs note 2026-11-23 (MOP-67)

- Tip-matched private `.mwrm` Undo-only SETUP contribute on RAM `--dev`
  twin `b20f20f1…` (after #38/#39): alone → PMTR index **30** (planned
  catalog **33**); count `1f`, beq nop, lea stays base; Undo → `[]`.
  No Accept / catalog pin / elemod flash. LCD glyph at 30 matches mop63
  peer pattern (not a clear `SWING` word). See
  `evidence/usb-undo-mop67-2026-11-23.md`.

## 0.1.0-experimental — docs note 2026-11-23 (MOP-66)

- Archive `unit.full.s` ColdFire assemble: same illegal immediate-to-indexed
  dirty marks as MOP-65; `.swing_lea` saves `%d1` around `moveq` + store.
  Linked production `unit.s` unchanged. No catalog pin.

## 0.1.0-experimental — docs note 2026-11-23 (MOP-65)

- ColdFire assemble: `sw_after_store` dirty mark uses `moveq #1,%d1` /
  `move.b %d1,(%a0,%d0.l)` instead of illegal immediate-to-indexed
  `move.b #1,(%a0,%d0.l)`. Lea-free contribute shape unchanged.
