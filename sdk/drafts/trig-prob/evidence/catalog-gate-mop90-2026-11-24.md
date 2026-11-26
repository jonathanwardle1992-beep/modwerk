# Catalog gate — MOP-90 (honest furtherance, no twin)

**Superseded for schedule:** MOP-160 dig exhausted the tip “next fixture”
lever (dead-end honestNull). Catalog **SHUT** remains **current** — see
[catalog-gate-honesty-mop291-2026-11-26.md](catalog-gate-honesty-mop291-2026-11-26.md).
Historical dig-time “next = …” rows below are not a current USB schedule.

Host tip: `dcb2465a3` (main after #60 / MOP-87). Docs-only; **no** twin boot,
**no** Accept, **no** lifecycle, **no** `sdk/catalog.json` force-list.

## Why catalog stays closed

| Gate | Status after MOP-87 |
| --- | --- |
| Panel toast | Proven |
| FLEX `tp_drops` 00%/100% | **Proven** (MOP-74/75/78/80/**87** preflight +14239→0) |
| STATIC `tp_drops` | **Not** proven (MOP-85 keeps≈hits at 00%) |
| Audible MAIN/T1 peak delta | **Not** proven — mop87 WAV identical on FLEX/`RECORDING1` (non-recorder assign failed) |
| Catalog | **Must stay absent** |

Drop-counter proof is necessary, not sufficient. MOP-87 shows the gate can
arm on FLEX while USB peaks still refuse to move on the sustaining recorder
buffer.

## Honest next publish gate (different lever)

Do **not** repeat another FLEX/`RECORDING1` peak compare. Consolidated
Keep-safe Undo fixture (MOP-111; queue lever #9 after MOP-100):
[`next-audible-fixture-mop111-2026-11-24.md`](next-audible-fixture-mop111-2026-11-24.md)
— histogram + stuck non-`RECORDING1` + drop-preflight → WAV. Lineage still:

1. **Stuck non-`RECORDING1` assign under FLEX** — prove sample name on SRC
   still before play; drop-preflight then WAV only if assign stuck (MOP-91).
2. **STATIC keeps≈hits diagnosis** — **answered by MOP-88**
   (`evidence/static-drop-mop88-2026-11-24.md`): with T1 word `0000`, drops+0
   means T1 never entered `tp_trig` (not a roll/toast bug). Histogram under
   Undo is MOP-97; do not schedule more STATIC WAV until T1 shows at the site.
3. **PHAS bias audible** — separate LFO-peer lever if PROB WAV stays blocked
   (see MOP-109).

Warn: twin without Screen Off softs UP+NO until Keep returns (MOP-76).
Undo-only; never lifecycle. Leave mop98 twin alone.

## Docs touched

- `TESTING.md`, `INVESTIGATION.md`, `evidence/README.md`

No catalog entry, no public package, **no twin**.

