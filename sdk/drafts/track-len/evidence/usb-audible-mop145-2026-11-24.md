# USB audible TLEN — MOP-145 coexist WAV A/B (DESKTOP, 24 Nov 2026)

Host tip after #114 (`2ca2edff4`; main later #115). Keep-safe Undo only.
Twin: RAM `--dev` `5dc7059cb2564384…`. Tip-matched MWMS (mop72 packages,
`track-len` **516 B**). **No Accept. No lifecycle.** Protocol: mop106 +
mop129.

## Keep

Base `eb667962…`, **24**, Screen Off + Mute Modes. Media: store
`media/mop145-tlen-undo/00-keep-before.json`.

## Preflight (coexist)

| Check | Result |
| --- | --- |
| Count | `0x27` |
| Dial max | **38** |
| PMTR → 35 | **Hit** |
| after_store | `0x40d2420e` |
| Peek A (PMTR 12) | idle (expected) |
| Peek B (PMTR 35) | **moved** — words 7 unique; `tr+0x50` `1,3,10,16,23,30,33` |
| afterStoreCalls | 26265 |
| Counter gate | **pass** |

## WAV A/B (T1, 6 s, WDM-KS)

| Pair | Peak T1 | First onset |
| --- | --- | --- |
| A stock PMTR 12 | 0.04757 | 20212 |
| B TLEN PMTR 35 | 0.04757 | 20738 |
| Δ | ~null | **+526 samples** (~11.9 ms @ 44.1 kHz) |

Peaks near-null. Onset lag crosses ≥200-sample threshold →
**audibleProven**. Honest: timing lag; PER-TRACK loop-wrap colour not
separately verified this session.

## Undo / leave

Undo → `[]`. Twin on RAM → **ASK JON power-cycle**. Next queue lever:
**#5 TSTR**. Catalog still closed (MOP-84). Media: store
`media/mop145-tlen-undo/`.
