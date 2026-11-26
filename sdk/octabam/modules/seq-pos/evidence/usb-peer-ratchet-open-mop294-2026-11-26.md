# SPOS peer ratchet Keep-safe Undo USB (MOP-294 / mop286)

Europe/London · 26 November 2026. Tracker **MOP-294**. Host
DESKTOP-JH92J0W. Consumes [mop286](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
under [mop287](usb-resume-order-tip-mop287-2026-11-26.md) resume order #1
(latch-only). tip24 Keep restored after Jon PC; twin
`cdfb0c2755afedfd…`. **No Accept. No dens invent. No ratchet Proven
invent.**

## Verdict

| Gate | Result |
| --- | --- |
| Keep tip24 → twin | OK (`eb667962…` → `cdfb0c2755afedfd…`) |
| Inventory dual | Play Modes + SEQ POS (tip-matched) |
| Dial-max | **37** (TEMPO dest **39** not on twin dial) |
| Stage (`sp_ui_shown` 0 then 15 @ len=16) | **PASS** |
| Ratchet (PMTR=SPOS; DEP/SPD max; PLAY) | **PASS** — highUnique **29**; shownUnique **22**; stepUnique **18**; forwardish |
| Reverse (invert-drive attempt) | **Open** — words/shown moved (highUnique **30**) but still forwardish; not invent reverse PASS |
| Isolation TEMPO (want PMTR=39) | **Open** — `pmtrTempo` clamped **37** (dial-max); SPOS still moved; BPM unique **1** |
| Isolation TSPD (PMTR=34) | **PASS** — SPOS words/shown stable; `tr+0x51` scale **0..6** |
| Isolation overall | **Open** (TEMPO unreachable on twin dial) |
| Overall | **Open** — do not invent ratchet Proven |
| dens Proven / Accept | **No** / **none** |
| Leave | Undo `[]`; twin on RAM → **ASK JON PC** |

## Numbers (honest)

| Peek | highUnique | shownUnique | note |
| --- | --- | --- | --- |
| Ratchet | 29 | 22 | forwardish meanEarly≈56.7 → meanLate≈62.8 |
| Reverse attempt | 30 | 20 | still forwardish — Open |
| Isolation TEMPO | 22 | 17 | SPOS moved; bpmUnique 1; pmtr=37 |
| Isolation TSPD | 1 | 1 | scaleUnique 7 (0..6) |

Stage stick: modeB=0 / modeC=15; share 1.0; lenT1=16; steps 0 then 15.

## Honesty

- Latch-only publish path **stands**. dens playhead **not** Proven (separate dens session).
- Ratchet USB peeks **PASS** on forward walk; reverse + TEMPO isolation **Open** → overall **Open**, not Proven.
- Twin dial-max **37** — Keep may list Tempo LFO, but tip-twin SETUP PMTR does not reach dest **39**.
- Stock PLAYHEAD / `0x800065b5` ignored as PASS metric.
- No Accept / lifecycle / upstream first-release.

## Artifacts

- Private: `Projects/modwerk-builds/mop294-spos-usb-resume/publish/`
- Store media: project store `media/mop294-spos-usb-resume/`
- Protocol: [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
- Resume order: [`usb-resume-order-tip-mop287-2026-11-26.md`](usb-resume-order-tip-mop287-2026-11-26.md)
- Dens optional second: [`usb-dens-loud-proof-open-mop294-2026-11-26.md`](usb-dens-loud-proof-open-mop294-2026-11-26.md)
