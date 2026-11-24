# USB audible TSTR — MOP-147 coexist WAV A/B (DESKTOP, 24 Nov 2026)

Host tip after #116 (`e24438443`). Keep-safe Undo only.
Twin: RAM `--dev` `5dc7059cb2564384…`. Tip-matched MWMS (mop72 packages,
`time-stretch` **464 B** `5472fcc3…`). **No Accept. No lifecycle.**
Protocol: mop107 + mop130.

## Keep

Base `eb667962…`, **24**, Screen Off + Mute Modes. Media: store
`media/mop147-tstr-undo/00-keep-before.json`.

## Preflight (coexist)

| Check | Result |
| --- | --- |
| Count | `0x27` |
| Dial max | **38** |
| PMTR → 38 | **Hit** |
| after_store | `0x40d2487e` |
| Peek A (PMTR 12) | idle (expected) — live TSTR `1` |
| Peek B (PMTR 38) | **moved** — words 7 unique; live `0x80000834` **`0,1,2`** (OFF/AUTO/NORM) |
| afterStoreCalls | 25498 |
| Counter gate | **pass** |

BEAT=`3` not sampled this window (same as MOP-72).

## WAV A/B (T1, 6 s, WDM-KS)

| Pair | Peak T1 | First onset | ZC |
| --- | --- | --- | --- |
| A stock PMTR 12 | 0.04757 | 19860 | 520 |
| B TSTR PMTR 38 | 0.04759 | 21763 | 521 |
| Δ | ~null | **+1903 samples** (~43.2 ms @ 44.1 kHz) | +1 |

Peaks / ZC near-null. Onset lag crosses ≥200-sample threshold →
**audibleProven**. Honest: timing lag under stretch-mode LFO; grain /
colour A/B not separately verified this session. Mode-byte peeks alone
are not the audible claim.

## Undo / leave

Undo → `[]`. Twin on RAM → **ASK JON power-cycle**. Next queue lever:
**#6 RST**. Catalog still closed (MOP-84). Media: store
`media/mop147-tstr-undo/`.
