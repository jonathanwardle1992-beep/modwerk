# SPOS same-set dial-39 closeout USB (MOP-302 / mop301 tip)

Europe/London · 26 November 2026. Tracker **MOP-302**. Host
DESKTOP-JH92J0W. Consumes [mop301](publishability-gates-hub-mop301-2026-11-26.md)
tip-named Keep-safe Undo on mop296-B dial-39 inventory (SPOS + Tempo +
Trig Prob; **no** Play Modes). dens **parked**. Optional reverse A only.
**No Accept. No Proven invent. No upstream.**

## Verdict

| Gate | Result |
| --- | --- |
| Keep tip twin on RAM | OK (`cdfb0c2755afedfd…`; tip Keep was `eb667962…` before boot) |
| Inventory dial-39 | SPOS + Tempo + Trig Prob; no Play Modes; tip-matched |
| Dial-max / PMTR TEMPO | **39** / reached **39** |
| Stage (`sp_ui_shown` 0 then 15 @ len=16) | **PASS** (modes 0/15; share 1.0; steps 0 then 15) |
| Rising-drive ratchet (PMTR=SPOS) | **PASS** — highUnique **20**; shownUnique **17**; forwardish |
| Reverse A (optional; invert-zero-then-func-raise) | **Open** — highUnique **31**; **forwardish** this dig (meanEarly≈62.8 → meanLate≈70.3); mop298/300 A PASS stands as prior slice — not invent same-set reverse PASS |
| Isolation TEMPO (PMTR=39) | **PASS** — SPOS words/shown stable; bpmUnique **20** |
| Isolation TSPD (PMTR=34) | **PASS** — SPOS words/shown stable; scaleUnique **7** (0..6) |
| Isolation overall | **PASS** |
| Overall / Proven | **Open** / **No** (reverse Open on this set) |
| dens Proven / Accept | **No** (parked) / **none** |
| Leave | Undo `[]`; twin on RAM → **ASK JON PC** |

## Numbers (honest)

| Peek | highUnique | shownUnique | note |
| --- | ---: | ---: | --- |
| Ratchet | 20 | 17 | forwardish meanEarly≈57.3 → meanLate≈59.1 |
| Reverse A | 31 | 26 | forwardish — Open (desc 36 / asc 33) |
| Isolation TEMPO | 1 | 1 | bpmUnique 20; SPOS stable |
| Isolation TSPD | 1 | 1 | scaleUnique 7 |

Stage stick: modeB=0 / modeC=15; share 1.0; lenT1=16; steps 0 then 15.

## Honesty

- Same-set closeout observed stage + rising ratchet + TEMPO/TSPD isolation
  **PASS** on dial-39. Reverse A was **forwardish** this dig → reverse
  **Open**; do **not** invent reverse/overall Proven from mop298/300 A
  slice PASSes alone.
- mop296 TEMPO dial clamp PASS and mop298/300 reverse A PASS remain prior
  slices; this dig is the dial-39 inventory named by mop301.
- dens **parked**. Stock PLAYHEAD / `0x800065b5` ignored as PASS metric.
- dens park tip after this dig:
  [`dens-sample-mixer-recipe-tip-mop303-2026-11-26.md`](dens-sample-mixer-recipe-tip-mop303-2026-11-26.md)
  (mop294 loud-proof FAIL → ASK JON sample/mixer; no dens invent).
- No Accept / lifecycle / upstream first-release.

## Artifacts

- Private: `Projects/modwerk-builds/mop302-spos-dial39-closeout/publish/`
- Store media: project store `media/mop302-spos-dial39-closeout/`
- Protocol: [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
- Tip hub: [`publishability-gates-hub-mop301-2026-11-26.md`](publishability-gates-hub-mop301-2026-11-26.md)
- Dens sample/mixer tip: [`dens-sample-mixer-recipe-tip-mop303-2026-11-26.md`](dens-sample-mixer-recipe-tip-mop303-2026-11-26.md)
