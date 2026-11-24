# Catalog gate — MOP-86 (honest furtherance, no twin)

Host tip: `bb20518d8` (main after #58 / MOP-85). Docs-only; **no** twin boot,
**no** Accept, **no** lifecycle, **no** `sdk/catalog.json` force-list. Unit
stays on Keep untouched.

## Why catalog stays closed

| Gate | Status after MOP-85 |
| --- | --- |
| Panel toast `Tn PROB xx%` | Proven (MOP-59/60/63/75/78/80/85) |
| Package `tp_hits` / `tp_keeps` / `tp_drops` + 00%/100% roll gate | Proven on **FLEX** (MOP-74/75/78/80). **Not** on MOP-85 STATIC (`tp_drops` stayed 0 at 00%; keeps ≈ hits) |
| Audible MAIN or isolated-track peak/onset delta 00% vs 100% | **Not proven** — MOP-75/78/80 identical on FLEX/`RECORDING1`; MOP-85 identical on STATIC/`key gabout` + RTRG/RTIM off + LOOP OFF |
| `tests.qualification` filled + owner review | Not started |
| Configurator / `sdk/catalog.json` | **Must stay absent** |

MOP-85 delivered the MOP-81 “different fixture” ask and still failed the
energy-moving gate. Toast/words updated; USB T1/hot peaks bit-matched the
prior class; STATIC did not re-prove the drop-counter gate. Forcing a catalog
pin would contradict the draft publish ceiling.

## Honest next publish gate (not another identical USB fixture)

Do **not** schedule another USB peak compare that only swaps sample/machine
labels while hoping peaks move. Consolidated Keep-safe Undo fixture
(MOP-111; queue lever #9 after MOP-100):
[`next-audible-fixture-mop111-2026-11-24.md`](next-audible-fixture-mop111-2026-11-24.md).
Drop-preflight remains the necessary counter gate:

1. **Preflight on the exact candidate fixture:** under Undo, prove
   `tp_drops` separates at PROB 00% vs 100% (FLEX-class: drops ≫ 0 at 00%,
   drops = 0 at 100%) **before** any WDM-KS WAV claim. Abort WAV if drops do
   not separate — STATIC already showed toast/words without drops.
2. Prefer a **FLEX** path with a **short card one-shot that is not
   `RECORDING1`**, RTRG/RTIM floor, LOOP OFF, and a **verified** sparse grid
   (pattern stills / step presence before play) — or diagnose why STATIC
   keeps ≈ hits at 00% (package/site path) as its own finding before more
   audible takes.
3. Only after (1) passes: capture MAIN/T1 energy 00% vs 100%. Claim audible
   only if peaks/onsets move with PROB. Twin without Screen Off softs UP+NO
   until Keep returns (MOP-76). Undo-only; never lifecycle.

## Docs touched this pass

- `TESTING.md` — catalog row cites MOP-85/86
- `INVESTIGATION.md` — audible/catalog blocker after STATIC miss
- `evidence/README.md` — mop86 gate note

No catalog entry, no public package, no forge approval, **no twin**.
