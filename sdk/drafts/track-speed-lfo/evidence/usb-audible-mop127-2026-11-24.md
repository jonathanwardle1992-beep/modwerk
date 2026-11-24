# USB audible TSPD — MOP-127 coexist WAV A/B (DESKTOP, 24 Nov 2026)

Host tip after #98 / mop126 (`c4a896ccd`). Keep-safe Undo only. Twin: RAM
`--dev` `5dc7059cb2564384…`. Tip-matched MWMS (9 peers). **No Accept. No
lifecycle.** Protocol: mop104 + mop126 (prefer coexist; alone dial-max 30
vs dest **34**).

## Keep

Base `eb667962…`, **24**, Screen Off + Mute Modes. Media: store
`media/mop127-tspd-undo/00-keep-before.json`.

## Preflight (coexist)

| Check | Result |
| --- | --- |
| Count | `0x27` |
| Dial max | **38** |
| PMTR → 34 | **Hit** |
| after_store | `0x40d23e72` |
| Peek A (PMTR 12) | idle (expected) |
| Peek B (PMTR 34) | **moved** — words 12 unique; `tr+0x51` `0,1,2,3` |
| afterStoreCalls | 12686 |
| Counter gate | **pass** |

## WAV A/B (T1, 6 s, WDM-KS)

| Pair | Peak T1 | ZC/2s | First onset |
| --- | --- | --- | --- |
| A stock PMTR 12 | 0.04759 | 172 | 19988 |
| B TSPD PMTR 34 | 0.04759 | 171 | 20562 |
| Δ | ~null | −1 | **+574 samples** (~13.0 ms @ 44.1 kHz) |

Peaks / ZC near-null (rate colour weak). Onset lag crosses ≥200-sample
threshold → **audibleProven** under mop125-style claim rule. Honest: this
is timing lag, not a strong PER-TRACK rate/ZC move. SCALE→PER TRACK panel
step not separately verified this session.

## Undo / leave

Undo → `[]`. Twin on RAM → **ASK JON power-cycle**. Next queue lever:
**#3 SLIC** (mop105). Catalog still closed (MOP-84). Media: store
`media/mop127-tspd-undo/`.
