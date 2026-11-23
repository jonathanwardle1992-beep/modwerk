# Trig Prob — MOP-60 DESKTOP audible fire-gate (honest blocker)

Host: DESKTOP-JH92J0W · Europe/London · 23 November 2026  
Tip: `f3151d642` (main after #31–#33). Keep-safe Undo only.

## Keep (post Jon power-cycle)

Base `6d23e888…`, Mute Modes `73bab3b1…` + Screen Off `66166c56…`, nothing missing.

## Twin

| Field | Value |
| --- | --- |
| Twin | RAM `--dev` `b20f20f14e72a195…` |
| Package | `2dd3f8d8…` / 1074 B |
| Toast | **`T1 PROB 00%`** (TRACK then FUNC then LEVEL) |
| Track | SRC•STATIC, pattern A04, sample `~key gabout` |
| Accept | **none** — Undo → `[]` |

## Audible result — not proven

WDM-KS MAIN (device 21) peak **0.022069 (−33 dBFS)** was identical for:

- PLAY with **no module** loaded
- PLAY under TRIG PROB at toast **00%**
- PLAY after driving PROB back toward high / floor

Raw −40 dBFS onset counts stayed in the same ballpark (~11/s; ~3/s with 30 ms debounce). Nothing at −32 dBFS. Stopped transport is silence, so the energy is real playback, but it is **not** a PROB-gated hit-rate delta.

## Trig-path probe

Mute-modes documents a per-track trig counter at `VOICE_BASE + track·0xA8 + 0x90` (`0x800001a0` for T1). Bytes there stayed `00004000 00004000 0f001900 7f000000` across STOP → several seconds of PLAY. Mid-trial peeks during PROB 00% / high were likewise frozen. On this fixture, MAIN play is **not** dominated by new-trig starts through `0x40006844` / `tp_trig`.

## Honesty

Panel fire-gate edit is proven. Audible drop through `tp_trig` remains open until a project/pattern produces new-trig voice starts (counter advances) and a low-vs-100% MAIN hit-rate delta under Undo. Do not treat toast alone, or −40 dBFS residual onsets on this STATIC A04 card, as behavioural proof. No catalog pin.
