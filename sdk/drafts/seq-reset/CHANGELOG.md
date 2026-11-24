# Seq Reset changelog

Draft notes only. Community `src/community/module-changelogs/` entries are
added when the module is catalog-listed.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-162)

- Tip-docs honesty: USB-audibleProven under coexist Keep-safe Undo (#123 /
  mop153), but catalog listing remains **SHUT** until publishability
  criteria elsewhere are met — do not invent readiness; never force-list
  `sdk/catalog.json`. Cross-link MOP-162 / MOP-113 checklist; README /
  TESTING / INVESTIGATION / catalog-gate pointers restated.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-153)

- USB Keep-safe Undo audible claim for queue #6 RST: tip-matched coexist
  MWMS hit PMTR **31**; peeks moved (high `0…64`; step saw 0); WAV onset Δ
  **+571** samples → audibleProven (peaks/edges near-null disclosed). Undo
  → `[]`. No Accept / lifecycle / catalog pin. Evidence
  `evidence/usb-audible-mop153-2026-11-24.md`. Next: #7 PHAS after Jon PC.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-149)

- Tip-only post-TSTR handoff: after TSTR Undo peeks/WAV + Undo `[]` + Jon
  PC, next USB is queue #6 RST (MOP-131 tip; coexist dest **31**). Hub
  `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-149). No USB twin / Accept /
  catalog pin; no invented audible claims.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-144)

- Tip-only post-RST handoff pointer: after RST Undo peeks/WAV + Undo `[]`
  + Jon PC, next USB is queue #7 PHAS (MOP-132; coexist dest **36**). Hub
  `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-144). No USB twin / Accept /
  catalog pin; no invented audible claims.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-131)

- Tip-only executable Keep-safe Undo trial sheet for queue #6 RST — after
  TSTR in MOP-100 order. Prefer tip-matched coexist MWMS when dial needs
  peers (alone dial-max 30 vs dest **31**; #95/#96), mop108 peeks + WAV
  plan. Hub `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-131). Fixture
  envelope updated to prefer coexist. No USB twin / Accept / catalog pin;
  leaves TSPD / SLIC / TLEN / TSTR / PHAS siblings alone.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-108)

- Tip-only Keep-safe Undo audible protocol for lever #6 RST:
  `evidence/next-audible-fixture-mop108-2026-11-24.md` (preflight peeks on
  `sr_on_store` / rising-edge, WAV A/B compare plan, MOP-76 twin trap).
  Links MOP-100 queue + MOP-84 catalog gate. No USB twin / Accept / catalog
  pin; leaves TSPD / TLEN / TSTR siblings alone.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-96)

- Hygiene follow-up: manifest docstring still said “Deferred store… not wired”;
  now matches MOP-72 `sr_on_store` / base-owned store. Tip docs only — no twin /
  Accept / catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-94)

- Hygiene: drop stale “wire `sr_lfo_store` / store deferred” tips in TESTING,
  fill_guards, manifest, INVESTIGATION, octamod, verify. MOP-72 `sr_on_store`
  is the publish path; next gate is audible RST (MOP-84). Tip docs only — no
  USB twin / Accept / catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-72)

- Contribute ABI 2: `sr_lfo_pmtr.after_store` → `sr_on_store` rising-edge
  detect on the high byte across THRESH clears that track's step/sub-step
  (`0x800064d0` / `0x800064f0`). Base `mw_lfo_pmtr_store` calls it; this
  package does not claim `0x4000d07a`. Keep-safe Undo twin evidence in
  Project store `mop72-remaining-after-store`. Audible RST still unverified.
  No Accept / catalog pin / elemod flash.
