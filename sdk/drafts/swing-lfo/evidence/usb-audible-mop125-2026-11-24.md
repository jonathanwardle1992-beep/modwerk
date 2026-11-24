# USB audible SWING — MOP-125 coexist WAV A/B (DESKTOP, 24 Nov 2026)

Host tip after #95 (`acea12467`). Keep-safe Undo only. Twin: RAM `--dev`
`5dc7059cb2564384…`. Tip-matched MWMS (9 peers). **No Accept. No lifecycle.**

## Keep

Base `eb667962…`, **24**, Screen Off + Mute Modes. Media: store
`media/mop125-swing-wav/00-keep-before.json`.

## Preflight (coexist)

| Check | Result |
| --- | --- |
| Count | `0x27` |
| Dial max | **38** |
| PMTR → 33 | **Hit** |
| after_store | `0x40d23aea` |
| Peek A (PMTR 12) | words/track idle (expected) |
| Peek B (PMTR 33) | **moved** — words 7 unique; `tr+0x52` `0,13,26,30` |
| afterStoreCalls | 11740 |
| Counter gate | **pass** |

## WAV A/B (T1, 6 s, WDM-KS)

| Pair | Peak T1 | First onset |
| --- | --- | --- |
| A stock PMTR 12 | 0.04757 | 18979 |
| B SWING PMTR 33 | 0.04756 | 21092 |
| Δ | ~null peak | **+2113 samples** (~47.9 ms @ 44.1 kHz) |

Peaks near-identical (groove colour, not mute). Onset lag crosses the
≥200-sample claim threshold → **audibleProven**. WAV not blocked → TSPD
queue #2 not started this session. Next USB after Jon PC: tip-docs
[MOP-126 TSPD trial](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-2-undo-trial-tspd-after-swing-peeks-mop-126)
(coexist MWMS + mop104 peeks/WAV).

## Undo / leave

Undo → `[]`. Twin on RAM → **ASK JON power-cycle**. Catalog still closed
(MOP-84). Media: store `media/mop125-swing-wav/`.
