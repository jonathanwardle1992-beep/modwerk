# SPOS reverse re-arm USB dig (MOP-300 / mop286 D + mop299)

Europe/London · 26 November 2026. Tracker **MOP-300**. Host
DESKTOP-JH92J0W. After [mop298](usb-reverse-remapper-open-mop298-2026-11-26.md)
reverse gate **PASS** on A (B/C/D Open) and tip
[mop299](reverse-invert-remapper-tip-mop299-2026-11-26.md) / PR **#266**:
reverse = **LFO high-down**, not `sp_map` invert. Prefer mop298 **A**
`invert-zero-then-func-raise`. B/C/D stay Open failure-mode recipes.
dens **parked**. **No Accept. No Proven invent. No upstream.**

## Verdict

| Gate | Result |
| --- | --- |
| Keep tip twin on RAM | OK (`cdfb0c2755afedfd…`; base was `eb667962…` before boot) |
| Inventory | Play Modes + SEQ POS tip-matched + Tempo LFO + peers (PM dual) |
| Stage (`sp_ui_shown` 0 then 15 @ len=16) | **Open** — stick failed (shown mode **8**/8; peeks high stuck **64**/step **8**) |
| Rising-drive ratchet reconfirm | **Open** — highUnique **21** / shownUnique **30**; reverseish under rising max — do not invent PASS |
| Reverse A (preferred) | **PASS** — highUnique **34**; reverseish; meanEarly≈74.9 → meanLate≈59.8; desc **40** / asc **28** |
| Reverse B (failure-mode recipe) | reverseish this run (highUnique **35**; ≈69.1→≈64.8; desc 41/asc 30) — tip still prefers A; not invent B as protocol |
| Reverse C / D (failure-mode) | frozen@64 / frozen@64 — **Open** confirmed |
| Isolation TEMPO (PM dual) | **Open** — dial-max **37**; dest 39 unreachable; mop296 PROB PASS stands |
| Isolation TSPD | **PASS** — words/shown stable; scaleUnique **7** |
| Isolation overall | **Open** |
| Overall / Proven | **Open** / **No** (stage Open; reverse A PASS ≠ Proven) |
| dens Proven / Accept | **No** (parked) / **none** |
| Leave | Undo `[]`; twin on RAM → **ASK JON PC** |

## Numbers (honest)

| Attempt | Role | highUnique | meanEarly → meanLate | forwardish | reverseish | desc / asc |
| --- | --- | ---: | --- | --- | --- | ---: |
| A invert-zero-then-func-raise | preferred | **34** | ≈74.9 → ≈59.8 | false | **true** | **40** / **28** |
| B seed127-wave-cycle-func-dep-neg | failure-mode | 35 | ≈69.1 → ≈64.8 | false | true | 41 / 30 |
| C seed120-spd-max-func-wave-dep-neg | failure-mode | 1 | 64 → 64 | — | — | 0 / 0 (frozen) |
| D seed127-max-then-func-depneg | failure-mode | 1 | 64 → 64 | — | — | 0 / 0 (frozen) |

Best / preferred = **A**. Reverse gate **PASS** on A. C/D remain frozen
failure modes. B was reverseish this USB (mop298 had B forwardish) — tip
still prefers A; do **not** invent overall Proven or promote B.

### mop299 align

- Remapper does **not** invert (`sp_map` monotonic) — mop297/299 stand.
- Reverse ownership = **LFO** high-byte trajectory down.
- Preferred recipe = A `invert-zero-then-func-raise`.
- B/C/D stay Open failure-mode recipe class in tip; USB writes peeks
  honestly (B reverseish here; C/D frozen).

## Honesty

- Latch-only publish path **stands**. dens playhead **parked**.
- Stage **Open** this dig — do not invent latch PASS.
- Reverse A PASS ≠ peer ratchet Proven (stage Open; isolation Open on
  TEMPO/PM dual; mop296 TEMPO PASS with PROB is a different set).
- Stock PLAYHEAD / `0x800065b5` ignored as PASS metric.
- No Accept / lifecycle / upstream first-release.

## Artifacts

- Private: `Projects/modwerk-builds/mop300-spos-reverse-rearm/publish/`
- Store media: project store `media/mop300-spos-reverse-rearm/`
- Protocol: [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
- Tip: [`reverse-invert-remapper-tip-mop299-2026-11-26.md`](reverse-invert-remapper-tip-mop299-2026-11-26.md)
- Prior: [`usb-reverse-remapper-open-mop298-2026-11-26.md`](usb-reverse-remapper-open-mop298-2026-11-26.md)
- Hub tip closeout / next USB: [`publishability-gates-hub-mop301-2026-11-26.md`](publishability-gates-hub-mop301-2026-11-26.md)
