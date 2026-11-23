# Trig Prob — MOP-58/59 DESKTOP Undo twin (fire-gate)

MOP-58 landed the FUNC+TRACK+LEVEL wire. MOP-59 ran Keep-safe Undo on
DESKTOP-JH92J0W (OS 1.40C + Elekloader + WDM-KS).

## Why

MOP-52: DEP0≡DEP127 hit rates while panel LEVEL was unwired (defaults 127 =
always fire). MOP-58 wires FUNC+TRACK+LEVEL so `tp_base` / `tp_prob_w` can
leave 127 and `tp_trig` can drop.

## Sites (package)

| Address | Symbol | Notes |
| --- | --- | --- |
| `0x40006844` | `tp_trig` | fire-gate |
| `0x40040250` | `tp_track_key` | TRACK held (conflicts playmodes) |
| `0x4004eb24` pad 8 | `tp_level_enc` | FUNC+TRACK+LEVEL |
| contribute | `tp_lfo_pmtr` | PROB index 30 |

## Keep-safe steps (Undo only — no Accept, no catalog, no elemod flash)

1. Confirm production Keep; note base + inventory. Prefer Jon power-cycle first.
2. Build / reuse a `--dev` twin of current fork `main` tip (same recipe family as mop49 `b20f20f1…`).
3. Rebuild private lea-free+panel package (`manifest.py` three detours).
4. `try` under Undo (no Accept). Clear mute-modes first (trig conflict).
5. **USB hold order:** hold **TRACK n first**, then **FUNC**, then turn **LEVEL** until toast `Tn PROB xx%`. FUNC-first often skips the TRACK press into `0x40040250` over USB panel-bit keys.
6. PLAY; capture WDM-KS MAIN (~8–10 s) at low PROB, then ~100%, compare hit rates.
7. Undo → inventory `[]`. Leave unit for Jon power-cycle. **No Accept.**

## Record (MOP-59 DESKTOP, 23 Nov 2026 Europe/London)

| Field | Value |
| --- | --- |
| Twin configHash | `b20f20f14e72a195…` |
| Package sha / bytes | `2dd3f8d8…` / 1074 B (tip `ee8e32143`) |
| Toast seen | **yes** — `T1 PROB` 06%, 21%, 37%, 100% (TRACK-then-FUNC) |
| Hit-rate low vs 100% | **no delta** — WDM-KS MAIN ~11 onsets/s at −40 dBFS both ways (T2–T8 LEVEL-minimised; T1 at 06% toast). Not claimed as fire-gate audible proof. |
| Accept | **none** |
| Leave | Undo `[]`; ask Jon power-cycle for Keep `6d23e888…` |

## Honesty

Panel path is proven on hardware. Audible drop through `tp_trig` is still open:
identical MAIN rates under a 06% toast mean the capture did not show gating, or
the audible energy is not dominated by gated new-trig voices on T1. Do not treat
toast alone as behavioural proof.

## MOP-60 follow-up (DESKTOP, tip `f3151d642`)

Reconfirmed Keep, then Undo twin with the same package family. Toast reached
**`T1 PROB 00%`** on SRC•STATIC A04. MAIN peak stayed **0.022069** for PLAY with
no module, PROB 00%, and high/floor attempts. Voice trig counter at
`0x800001a0` did not advance during PLAY. See
`usb-audible-mop60-2026-11-23.md`. Still not claimed as fire-gate audible proof.
