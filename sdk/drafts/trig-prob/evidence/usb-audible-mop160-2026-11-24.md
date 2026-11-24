# USB audible PROB — MOP-160 queue #9 (DESKTOP, 24 Nov 2026)

Host tip after #130 (`47c0a05f8`; main later moved). Keep-safe Undo only.
Twin: RAM `--dev` `5dc7059cb2564384…`. Tip-matched `trig-prob` **1122 B**
(`fd8c97d7…`, mop75/87 class). **No Accept. No lifecycle.** Protocol:
mop111 / mop134 / mop143. Alone dest **30** (catalog conflicts with
TLEN/SPOS peers on `FUNC+TRACK+LEVEL`; coexist MWMS left the same T1-word
stall).

## Keep

Base `eb667962…`, **24**, Screen Off + Mute Modes. Confirmed after Jon PC
before this lever.

## Preflight / peeks

| Check | Result |
| --- | --- |
| Package | **1122 B** / sha `fd8c97d7…` |
| Trig site `0x40006844` | `4ef9…` (**trigJmp**) |
| Dial max (alone) | **30** |
| PMTR → 30 | **Hit** (LCD PROB) |
| words at load | T1 **`4000`**, T2–8 `7f00…` |
| Toast LCD 00% | **`T1 PROB 00%`** (PNG) |
| Toast LCD 100% | **`T1 PROB 100%`** (PNG) |
| Toast → words T1 | **stuck `4000`** (never `0000` / `7f00`) |
| Δdrops @ “00%” | +6987 (hits +94298) |
| Δdrops @ “100%” | +7057 (hits +94304) — **not** 0 |
| Counter gate | **fail** |

Honest: panel toast LCD path runs; `tp_prob_w[0]` does not follow the toast
on this tip24 Keep twin (load already shows T1=`4000`). Prior mop75/87 on
an earlier tip got words `0000`/`7f00` and a FLEX drops gate — **not**
reproduced here. Do not treat LCD toast alone as the mop111 word/gate proof.

## WAV A/B (T1, 5 s, WDM-KS)

| Pair | Peak T1 | Edges | First onset |
| --- | --- | --- | --- |
| A (toast 00% arm) | 0.04761 | 27 | 23990 |
| B (toast 100% arm) | 0.04760 | 27 | 24341 |
| Δ | ~null | 0 | +351 samples |

Peaks/edges near-null. Onset Δ present but **not** claimed: counter gate
failed, so `audibleProven` stays **false** (no honestNullAudible either —
gate never opened).

## Undo / leave

Undo → `[]`. Twin on RAM → **ASK JON power-cycle**. Queue #9 was the last
Keep-safe Undo audible lever. Catalog still closed (MOP-81/86/90). Media:
store `media/mop160-prob-undo/`.
