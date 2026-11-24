# Catalog gate — MOP-90 (honest furtherance, no twin)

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

Do **not** repeat another FLEX/`RECORDING1` peak compare. Pick one:

1. **Stuck non-`RECORDING1` assign under FLEX** — prove sample name on SRC
   still before play; drop-preflight then WAV only if assign stuck.
2. **STATIC keeps≈hits diagnosis** — docs/package note: STATIC path did not
   advance `tp_drops` at 00% despite toast/words; investigate whether
   `tp_trig` sees STATIC fires (code/site) before more STATIC WAV.
3. **PHAS bias audible** — separate LFO-peer lever if PROB WAV stays blocked.

Warn: twin without Screen Off softs UP+NO until Keep returns (MOP-76).
Undo-only; never lifecycle.

## Docs touched

- `TESTING.md`, `INVESTIGATION.md`, `evidence/README.md`

No catalog entry, no public package, **no twin**.

