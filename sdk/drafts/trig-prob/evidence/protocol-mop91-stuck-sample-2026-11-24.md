# Protocol — MOP-91 stuck non-`RECORDING1` (prep, tip-only)

Host tip: `e62bab59e` (main after MOP-90 / later hygiene). **Docs prep only** while
unit waits Keep restore. **No twin in this commit.** No Accept, no lifecycle,
**no** `sdk/catalog.json` force-list.

Later Keep-safe Undo protocol (consolidates this + histogram + drop-preflight):
[`next-audible-fixture-mop111-2026-11-24.md`](next-audible-fixture-mop111-2026-11-24.md)
(MOP-111; queue lever #9 after MOP-100). Executable after-SPOS trial sheet:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md` MOP-134](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-9-undo-trial-prob-after-spos-tip-mop-134)
(**MOP-143** stick-abort honesty). Cite mop98 abort; do not re-run that twin.

## Why this lever

MOP-87 proved FLEX `tp_drops` 00%/100% (+14239→0) under Undo, then ran WAV on a
fixture that still showed **`RECORDING1`** on SRC — assign did not stick — and
T1/hot peaks matched the mop75/78/80/85 class. MOP-90 closed the catalog and
named this as the next concrete gate: **prove the sample sticks**, then
preflight, then WAV.

Do **not** repeat another FLEX/`RECORDING1` peak compare.

## Keep gate (before any twin)

**Resume order after power-cycle:** see
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md` Keep-safe twin resume (MOP-114)](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#keep-safe-twin-resume-after-power-cycle-mop-114)
— confirm Keep first, run this stuck-sample Undo next, then MOP-100 queue
#1 SWING (mop103). Blocked hour-push context: Project store
`internal/mop98-blocked-keep.md`.

Confirm over USB:

| Check | Required |
| --- | --- |
| Base | starts with `eb667962` |
| Inventory | **24** |
| Screen Off | present (MOP-76: twin without it softs UP+NO) |
| Mute Modes | present |

Save `media/mop91-stuck-sample/00-keep-before.json`. If still RAM twin
`5dc7059c…` / inventory 0 → **ASK JON power-cycle**; do not boot twin.

## Twin (Undo-only)

1. Branch `cursor/mop91-stuck-sample-6268` tip of current `main`.
2. RAM-boot mop71 twin `5dc7059cb2564384…` (`--resident-on-demand --dev`).
3. Trial tip-matched TRIG PROB package (`fd8c97…` / 1122 B) — **Undo path only**.

## Fixture: stuck assign is the product

| Step | Pass criteria |
| --- | --- |
| Machine | SRC **FLEX** |
| Sample | Browser YES assign a short **non-`RECORDING1`** one-shot |
| Stick check | Re-open SRC (still) — sample name **must not** be `RECORDING1` |
| Abort | If still `RECORDING1` → **stop**; record stills; **no** drop preflight WAV claim from this assign |
| Playback params | RTRG/RTIM floor, LOOP OFF, short LEN, sparse trigs |

MOP-87 failure mode to avoid: YES on the list without a later SRC still that
proves the name changed.

## Drop-counter preflight (only after stick)

Probe PROB words / counters (`tp_hits` +16, `tp_keeps` +20, `tp_drops` +24):

| Setting | Required |
| --- | --- |
| 00% (`wordsT1` ≈ `0000`) | `deltaDrops` ≫ 0 (target >100) and `deltaHits` > 0 |
| 100% (`wordsT1` ≈ `7f00`) | `deltaDrops` === 0 |

If the gate fails → honest miss; **skip WAV**.

## WAV (only after stick + drop gate)

Compare MAIN / T1 / hot USB peaks at 00% vs 100%. Catalog pin still forbidden
unless peaks move with PROB. Document identical peaks as non-result.

## Leave

Undo trial → inventory `[]` → **ASK JON power-cycle** (twin softs Screen Off).
Never Accept / never `device lifecycle`.

## After hardware

**MOP-98 ran this protocol (24 Nov 2026):** STATIC assign stuck `key gabout`;
FLEX select reset to `RECORDING1` → stick abort; drop/WAV skipped. See
`usb-audible-mop98-2026-11-24.md`. Keep `sdk/catalog.json` untouched until
audible proof.
