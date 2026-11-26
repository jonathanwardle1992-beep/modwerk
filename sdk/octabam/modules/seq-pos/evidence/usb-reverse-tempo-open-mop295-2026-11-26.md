# SPOS reverse + TEMPO dest/isolation dig (MOP-295 / mop286)

Europe/London · 26 November 2026. Tracker **MOP-295**. Host
DESKTOP-JH92J0W. After [mop294](usb-peer-ratchet-open-mop294-2026-11-26.md)
overall **Open** (reverse Open / TEMPO dial-max 37). Jon PC done; tip24
Keep restored; twin `cdfb0c2755afedfd…`. Focus: **reverse** + **TEMPO
dest/isolation** under latch-only. dens **parked** (loud-proof FAIL —
needs sample/mixer; do **not** re-run dens invent). Latch stands. **No
Accept. No Proven invent. No upstream.**

## Verdict

| Gate | Result |
| --- | --- |
| Keep tip24 → twin | OK (`eb667962…` → `cdfb0c2755afedfd…`) |
| Inventory | Play Modes + SEQ POS tip-matched + Tempo LFO + TSPD peers |
| Dial-max | **38** (Tempo in inventory; dest **39** in LFO row; SETUP clamp stops at TSTR **38**) |
| Stage (`sp_ui_shown` 0 then 15 @ len=16) | **PASS** (latch reconfirm) |
| Ratchet reconfirm (rising-drive) | **Open** — highUnique **22** / shownUnique **25**; **reverseish** under maxLfoPage (meanEarly≈69 → meanLate≈58); do not invent PASS |
| Reverse dig (seed 127 + DEP-neg / invert attempts) | **Open** — follow-up highUnique **35**; forwardish (meanEarly≈59.6 → meanLate≈65.9); descPairs **45** / ascPairs **26**; still not reverseish PASS |
| Isolation TEMPO (want PMTR=39) | **Open** — `pmtrTempo` clamps **38**; dial-max **38**; dest 39 present (flags=1) but **unreachable via dial** on this SPOS+Play Modes+Tempo coexist |
| Isolation TSPD (PMTR=34) | **PASS** — SPOS words/shown stable; `tr+0x51` scaleUnique **6** (0..6) |
| Isolation overall | **Open** (TEMPO dial unreachable) |
| Overall / Proven | **Open** / **No** |
| dens Proven / Accept | **No** (parked) / **none** |
| Leave | Undo `[]`; twin on RAM → **ASK JON PC** |

## Numbers (honest)

| Peek | highUnique | shownUnique | note |
| --- | --- | --- | --- |
| Stage stick | — | mode 0 then 15 @ share 1.0 | PASS; lenT1=16 |
| Ratchet reconfirm | 22 | 25 | reverseish under rising-drive → Open |
| Reverse follow-up | 35 | (moved) | forwardish; desc 45 / asc 26 — Open |
| Isolation TEMPO | — | — | dial-max 38; dest 39 in row; unreachable |
| Isolation TSPD | 1 | 1 | scaleUnique 6 (0..6) — PASS |

### TEMPO dest honesty

- mop294: dial-max **37**, no Tempo peer → dest 39 unreachable.
- mop295: added tip Tempo LFO (`643b46c3…`, 724 B); inventory lists **Tempo LFO**; LFO row dest **39** present (`flags=1`, wordsPtr ok).
- SETUP PMTR dial still clamps at **38** (TIME STRETCH) on this tip-matched SPOS + Play Modes + Tempo coexist — **not** invent dial-39 PASS. (Prior Tempo-alone / trig-prob coexist digs reached 39 on other twins — not this set.)

### Reverse honesty

- Multiple invert / seed-high / FUNC+DEP-neg attempts.
- Words/shown **do** move under reverse-aimed drive (highUnique up to **35**).
- Mean trajectory remains **forwardish**; do **not** invent reverse PASS from descPairs alone.

## Honesty

- Latch-only publish path **stands**. dens playhead **parked** (mop294 loud-proof FAIL; sample/mixer owed — not re-run).
- Peer ratchet overall remains **Open** (reverse + TEMPO isolation Open) — **not** Proven.
- Stock PLAYHEAD / `0x800065b5` ignored as PASS metric.
- No Accept / lifecycle / upstream first-release.

## Artifacts

- Private: `Projects/modwerk-builds/mop295-spos-reverse-tempo/publish/` (+ `followup/`)
- Store media: project store `media/mop295-spos-reverse-tempo/`
- Protocol: [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
- Prior: [`usb-peer-ratchet-open-mop294-2026-11-26.md`](usb-peer-ratchet-open-mop294-2026-11-26.md)
