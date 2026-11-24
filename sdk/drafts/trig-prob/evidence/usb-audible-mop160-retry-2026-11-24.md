# USB audible PROB — MOP-160 retry (DESKTOP, 24 Nov 2026)

After [#132](https://github.com/jonathanwardle1992-beep/modwerk/pull/132)
honest not-proven + Jon PC. Keep tip24 → RAM-boot twin `5dc7059c…`
(`dev-twin-mop71`). Alone `trig-prob` **1122 B**. **No Accept.**

## Keep / twin

| Step | Result |
| --- | --- |
| Keep tip24 | `eb667962…`, inv **24**, Screen Off + Mute Modes (+ Play Modes, FM Synth, …) |
| Twin boot | `npm run device -- boot …/dev-twin-mop71-2026-11-24 --socket 47811` → `5dc7059c…` |

## Fix vs prior mop160

Prior stall: words T1 stuck `4000` from load; toast LCD yes but gate fail.
Root: project LFO restamping `tp_prob_w[0]` to mid (`0x4000`).

**Retry:** park T1 LFO SETUP PMTR → **0** (and floor DEP) **before** toast.
Then toast writes stick.

| Check | Result |
| --- | --- |
| words after load | `7f00…` (clean init) |
| words after LFO park | `7f00…` (pmtr 0) |
| Toast 00% held/after | **`0000`** / `00007f00…` |
| Toast 100% held/after | **`7f00`** |
| Δdrops @ 00% | **+16289** (hits +96371) |
| Δdrops @ 100% | **0** (hits +96954) |
| Counter gate | **pass** |
| Dial max / PMTR 30 | **30** / hit |
| Trig jmp | yes |

## WAV A/B (T1, 5 s, WDM-KS) — honest

| Pair | Peak T1 | Edges | First onset |
| --- | --- | --- | --- |
| A 00% | 0.04761 | 27 | 23861 |
| B 100% | 0.04764 | 27 | 24342 |
| Δ | ~null | 0 | +481 |

Counter gate proven; peaks/edges identical (mop75/87 class). Onset Δ is
**not** a PROB fire-gate energy claim → **honestNullAudible**, 
**audibleProven false**. Catalog stays SHUT.

## Undo / leave

Undo → `[]`. Twin on RAM → **ASK JON power-cycle**. Media:
store `media/mop160-prob-retry/`.
