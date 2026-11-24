# Seq Reset changelog

Draft notes only. Community `src/community/module-changelogs/` entries are
added when the module is catalog-listed.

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
