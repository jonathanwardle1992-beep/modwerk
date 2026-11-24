# USB audible PHAS — MOP-154 coexist WAV A/B (DESKTOP, 24 Nov 2026)

Host tip after #123 (`2425956ee`; main later moved). Keep-safe Undo only.
Twin: RAM `--dev` `5dc7059cb2564384…`. Tip-matched MWMS with mop74
`track-phase-offset` **564 B**. **No Accept. No lifecycle.** Protocol:
mop109 + mop132.

## Keep

Base `eb667962…`, **24**, Screen Off + Mute Modes. Media: store
`media/mop154-phas-undo/00-keep-before.json`.

## Preflight (coexist)

| Check | Result |
| --- | --- |
| Count | `0x27` |
| Dial max | **38** |
| PMTR → 36 | **Hit** |
| Fire Detour `0x400a2e12` | **jmp** (`4ef9…`) |
| after_store | `0x40d244ba` |
| Peek A (PMTR 12) | words idle; fire still advances (transport) — expected |
| Peek B (PMTR 36) | **moved** — words 10 unique; fire Δ **+119**; biases **−64..0** (10); broadcastOk |
| afterStoreCalls | 27991 |
| Counter gate | **pass** |

## WAV A/B (T1, 6 s, WDM-KS)

| Pair | Peak T1 | First onset |
| --- | --- | --- |
| A stock PMTR 12 | 0.04762 | 20025 |
| B PHAS PMTR 36 | 0.04762 | 20732 |
| Δ | ~null | **+707 samples** (~16.0 ms @ 44.1 kHz) |

Peaks near-null. Onset lag crosses ≥200-sample threshold →
**audibleProven**. Honest: timing lag under fire-time bias LFO; two-track
misalignment colour not separately verified this session. Bias counters
alone are not the audible claim.

## Undo / leave

Undo → `[]`. Twin on RAM → **ASK JON power-cycle**. Next queue lever:
**#8 SPOS**. Catalog still closed (MOP-83/84). Media: store
`media/mop154-phas-undo/`.
