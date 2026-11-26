# SPOS reverse remapper USB dig (MOP-298 / mop286)

Europe/London · 26 November 2026. Tracker **MOP-298**. Host
DESKTOP-JH92J0W. After [mop295](usb-reverse-tempo-open-mop295-2026-11-26.md)
reverse **Open**/forwardish, [mop296](usb-tempo-dial-clamp-pass-mop296-2026-11-26.md)
TEMPO dial clamp **PASS** with PROB, and [mop297](tempo-dial-clamp-tip-mop297-2026-11-26.md)
reverse-remapper tip **clean** (`sp_map` monotonic). Jon PC done; tip24
Keep → tip twin `cdfb0c2755afedfd…`. Focus: **reverse** under latch-only.
dens **parked**. **No Accept. No Proven invent. No upstream.**

## Verdict

| Gate | Result |
| --- | --- |
| Keep tip24 → twin | OK (`eb667962…` → `cdfb0c2755afedfd…`) |
| Inventory | Play Modes + SEQ POS tip-matched + Tempo LFO + peers (PM dual) |
| Stage (`sp_ui_shown` 0 then 15 @ len=16) | **PASS** |
| Rising-drive ratchet reconfirm | **Open** — highUnique **23** / shownUnique **12**; reverseish under rising max (meanEarly≈68.1 → meanLate≈59) — do not invent PASS |
| Reverse dig (4 attempts; sample each) | **PASS** on best attempt A — highUnique **36**; reverseish; meanEarly≈65.4 → meanLate≈59.8; desc **39** / asc **32** |
| Isolation TEMPO (PM dual) | **Open** — dial-max **38**; dest 39 present; mop296 PROB path PASS stands — not invent dial-39 here |
| Isolation TSPD | **Open** — words stable (highUnique **1**); `sp_ui_shown` shownUnique **6** under TSPD sample |
| Isolation overall | **Open** |
| Overall / Proven | **Open** / **No** |
| dens Proven / Accept | **No** (parked) / **none** |
| Leave | Undo `[]`; twin on RAM → **ASK JON PC** |

## Numbers (honest)

| Attempt | highUnique | meanEarly → meanLate | forwardish | reverseish | desc / asc |
| --- | ---: | --- | --- | --- | ---: |
| A invert-zero-then-func-raise | **36** | ≈65.4 → ≈59.8 | false | **true** | **39** / **32** |
| B seed127-wave-depneg | 30 | ≈58.9 → ≈63.9 | true | false | 37 / 32 |
| C seed120-func-wave-dep-neg | 1 | 64 → 64 | — | — | 0 / 0 (frozen) |
| D seed127-max-depneg | 1 | 64 → 64 | — | — | 0 / 0 (frozen) |

Best = **A**. Reverse gate **PASS** only on that peek. B remains
forwardish; C/D frozen at high=64. Do **not** invent overall Proven from
one reverseish pass.

### Context vs mop294–297

- mop294/295: reverse **Open**/forwardish (highUnique up to **35**).
- mop296: TEMPO dial clamp **PASS** with PROB (dial-max **39**; isolation
  PASS) — dens parked; reverse deferred.
- mop297 tip: remapper `sp_map` **clean** (monotonic; no invert); reverse
  Open attributed to **LFO drive**, not remapper invert.
- mop298 USB: LFO-drive reverseish peek **PASS** on attempt A; isolation
  on PM dual still **Open**; peer ratchet overall still **not** Proven.

## Honesty

- Latch-only publish path **stands**. dens playhead **parked**.
- Reverse gate PASS ≠ peer ratchet Proven (isolation Open; mop296 TEMPO
  PASS with PROB is a different set).
- Stock PLAYHEAD / `0x800065b5` ignored as PASS metric.
- No Accept / lifecycle / upstream first-release.

## Artifacts

- Private: `Projects/modwerk-builds/mop298-spos-reverse/publish/`
- Store media: project store `media/mop298-spos-reverse/`
- Protocol: [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
- Prior: [`usb-reverse-tempo-open-mop295-2026-11-26.md`](usb-reverse-tempo-open-mop295-2026-11-26.md),
  [`usb-tempo-dial-clamp-pass-mop296-2026-11-26.md`](usb-tempo-dial-clamp-pass-mop296-2026-11-26.md),
  [`tempo-dial-clamp-tip-mop297-2026-11-26.md`](tempo-dial-clamp-tip-mop297-2026-11-26.md)
- Tip path: [`reverse-invert-remapper-tip-mop299-2026-11-26.md`](reverse-invert-remapper-tip-mop299-2026-11-26.md)
