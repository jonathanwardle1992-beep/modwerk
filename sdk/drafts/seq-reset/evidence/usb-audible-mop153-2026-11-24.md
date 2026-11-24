# USB audible RST — MOP-153 coexist WAV A/B (DESKTOP, 24 Nov 2026)

Host tip after #119 (`0ee4aa14b`). Keep-safe Undo only.
Twin: RAM `--dev` `5dc7059cb2564384…`. Tip-matched MWMS (mop72 packages,
`seq-reset` **600 B** `755fef58…`). **No Accept. No lifecycle.**
Protocol: mop108 + mop131.

## Keep

Base `eb667962…`, **24**, Screen Off + Mute Modes. Media: store
`media/mop153-rst-undo/00-keep-before.json`.

## Preflight (coexist)

| Check | Result |
| --- | --- |
| Count | `0x27` |
| Dial max | **38** |
| PMTR → 31 | **Hit** |
| after_store | `0x40d23538` |
| Peek A (PMTR 12) | words idle; step advanced (transport) — expected |
| Peek B (PMTR 31) | **moved** — words 10 unique; high byte `0,3,10,15,22,26,33,44,56,64`; step saw **0** |
| afterStoreCalls | 26316 |
| Counter gate | **pass** |

## WAV A/B (T1, 6 s, WDM-KS)

| Pair | Peak T1 | First onset | Onset edges |
| --- | --- | --- | --- |
| A stock PMTR 12 | 0.04758 | 20205 | 29 |
| B RST PMTR 31 | 0.04761 | 20776 | 28 |
| Δ | ~null | **+571 samples** (~12.9 ms @ 44.1 kHz) | −1 |

Peaks / edge-count near-null. Onset lag crosses ≥200-sample threshold →
**audibleProven**. Honest: timing lag under rising-edge RST LFO; abrupt
mid-loop restart colour not separately verified this session. Edge-hook
peeks alone are not the audible claim.

## Undo / leave

Undo → `[]`. Twin on RAM → **ASK JON power-cycle**. Next queue lever:
**#7 PHAS**. Catalog still closed (MOP-84). Media: store
`media/mop153-rst-undo/`.
