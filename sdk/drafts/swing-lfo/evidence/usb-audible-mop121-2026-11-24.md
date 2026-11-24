# USB audible SWING — MOP-121 first MOP-100 Undo (DESKTOP, 24 Nov 2026)

Host tip after #92 (`a95a1b543`). Keep-safe Undo only. Protocol: mop103 +
mop120. Twin: RAM `--dev` `5dc7059cb2564384…` (mop71). Package alone
`8b0a0b1f…` / **704 B**. **No Accept. No lifecycle.**

## Keep (pre-twin)

Base `eb6679620d0c9ed7…`, **24** (Mute Modes + Screen Off). Media: store
`media/mop121-swing-undo/00-keep-before.json`.

## Preflight peeks

| Check | Result |
| --- | --- |
| after_store | non-NULL `0x40d230ba` |
| store | base `4ef940ac7d4e` |
| SETUP PMTR → 33 | **Failed** — dial landed **30** (alone dial-max; mop103 warned) |
| `sw_swing_w` under PLAY | **not** moved |
| `tr+0x52` under PLAY | **not** moved (`[0]`) |
| Peek gate | **Failed** |

## WAV A/B (not claimable)

Captured stock-ish PMTR≈12 vs PMTR≈30 under matched PLAY. MAIN silent; T1
peaks ~0.0476 both sides. First-onset Δ ~1453 samples observed — **not** a
SWING audible claim without peeks (LFO never drove SWING word / track byte).

## Verdict

First MOP-100 SWING Undo ran. Peek gate failed on alone package (PMTR 33
unreachable). Audible **not** proven. Catalog stays closed (MOP-84). Undo →
`[]`. Twin left on RAM → **ASK JON power-cycle**.

Next: coexist MWMS so PMTR hits **33**, then re-run peeks before WAV claim.
Why alone after_store looked OK but dial stopped at 30:
[`dial-max-diagnosis-mop122-2026-11-24.md`](dial-max-diagnosis-mop122-2026-11-24.md).

Media: store `media/mop121-swing-undo/`.
