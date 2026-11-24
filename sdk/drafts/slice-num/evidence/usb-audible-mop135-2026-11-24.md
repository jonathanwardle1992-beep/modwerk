# USB audible SLIC — MOP-135 coexist WAV A/B (DESKTOP, 24 Nov 2026)

Host tip after #111 / mop141 (`7967828d8`; main then #112 handoff). Keep-safe
Undo only. Twin: RAM `--dev` `5dc7059cb2564384…`. Tip-matched MWMS using
mop72 after_store packages (`slice-num` **452 B** — stub 268 B peers miss
dest 32). **No Accept. No lifecycle.** Protocol: mop105 + mop141 + mop128.

## Keep

Base `eb667962…`, **24**, Screen Off + Mute Modes. Media: store
`media/mop135-slic-undo/00-keep-before.json`.

## Preflight (coexist)

| Check | Result |
| --- | --- |
| Count | `0x27` |
| Dial max | **38** |
| PMTR → 32 | **Hit** |
| after_store | `0x40d2382c` |
| Peek A (PMTR 12) | idle (expected) |
| Peek B (PMTR 32) | **moved** — words 11 unique; live `0x80000831` `0,7,11,20,24,33,37,47,51,60,63` |
| afterStoreCalls | 26145 |
| Counter gate | **pass** |

First attempt with stub `slice-num` 268 B: dest/after_store missing → Undo
recovered to `[]`, then mop72 452 B peers re-run.

## WAV A/B (T1, 6 s, WDM-KS)

| Pair | Peak T1 | First onset |
| --- | --- | --- |
| A stock PMTR 12 | 0.04759 | 20068 |
| B SLIC PMTR 32 | 0.04757 | 20928 |
| Δ | ~null | **+860 samples** (~19.5 ms @ 44.1 kHz) |

Peaks near-null. Onset lag crosses ≥200-sample threshold →
**audibleProven**. Honest: timing lag; multi-slice Flex addressing colour
not separately verified this session.

## Undo / leave

Undo → `[]`. Twin on RAM → **ASK JON power-cycle**. Next queue lever:
**#4 TLEN** (mop129 / mop142 handoff). Catalog still closed (MOP-84).
Media: store `media/mop135-slic-undo/`.
