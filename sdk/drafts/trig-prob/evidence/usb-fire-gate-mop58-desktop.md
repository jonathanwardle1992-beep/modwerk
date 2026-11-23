# Trig Prob — MOP-58 DESKTOP Undo twin (audible fire-gate)

Cloud source wire only. **No audible proof claimed here.** DESKTOP-JH92J0W
(or equivalent with OS 1.40C + Elekloader + WDM-KS) must run Keep-safe Undo.

## Why

MOP-52: DEP0≡DEP127 hit rates while panel LEVEL was unwired (defaults 127 =
always fire). MOP-58 lands FUNC+TRACK+LEVEL so `tp_base` / `tp_prob_w` can
leave 127 and `tp_trig` can drop.

## Sites (package after this PR)

| Address | Symbol | Notes |
| --- | --- | --- |
| `0x40006844` | `tp_trig` | fire-gate |
| `0x40040250` | `tp_track_key` | TRACK held (conflicts playmodes) |
| `0x4004eb24` pad 8 | `tp_level_enc` | FUNC+TRACK+LEVEL |
| contribute | `tp_lfo_pmtr` | PROB index 30 |

## Keep-safe steps (Undo only — no Accept, no catalog, no elemod flash)

1. Confirm production Keep; note base + inventory. Prefer Jon power-cycle first.
2. Build / reuse a `--dev` twin of current fork `main` tip (same recipe family as mop49 `b20f20f1…`).
3. Rebuild private lea-free+panel package from this branch (`manifest.py` three detours).
4. `try` the package under Undo (no Accept). Inventory should show TRIG PROB alone (clear mute-modes first — trig conflict).
5. Panel: hold **FUNC** + **TRACK 1**, turn **LEVEL** down until toast `T1 PROB xx%` with xx well below 100 (aim ~0–50%).
6. PLAY a track with dense trigs; capture WDM-KS MAIN (~8–10 s) at low PROB, then raise to ~100% and capture again.
7. Compare hit rates / IOI — expect a clear drop at low PROB. Optional: LFO PMTR=PROB DEP sweep after panel base is mid-range.
8. Undo → inventory `[]`. Leave unit for Jon power-cycle. **No Accept.**

## Record

| Field | Value |
| --- | --- |
| Twin configHash | _(DESKTOP)_ |
| Package sha / bytes | _(DESKTOP)_ |
| Toast seen | _(DESKTOP)_ |
| Hit-rate low vs 100% | _(DESKTOP — do not invent)_ |
| Accept | **none** |

## Honesty

Cloud cannot hear the unit. A green PR with this wire is not audible proof.
Only a DESKTOP capture with differing hit rates (or an explicit hardware
limit) closes the fire-gate evidence gap.
