# SPOS latch + dial-39 rising ratchet reconfirm USB (MOP-360 / mop315–356 class)

Europe/London · 27 November 2026. Tracker **MOP-360**. Host
DESKTOP-JH92J0W. Keep-safe Undo **non-dens** mop315–356-class reconfirm of
mop302 / mop308 / mop315–356 latch + dial-39 rising ratchet while dens stays
parked after mop313. Twin `cdfb0c2755afedfd…` (RAM-booted from tip Keep
`eb667962…`; dig-start Keep tip active after Jon `p`). Inventory: SPOS +
Tempo + Trig Prob (**no** Play Modes). dens **parked**. Reverse /
TEMPO·TSPD isolation **skipped**. **No Accept. No Proven invent. No
upstream.**

## Verdict

| Gate | Result |
| --- | --- |
| Keep tip twin on RAM | OK (`cdfb0c2755afedfd…`; tip Keep was `eb667962…` before boot) |
| Inventory dial-39 | SPOS + Tempo + Trig Prob; no Play Modes; tip-matched |
| Dial-max | **39** |
| Stage / latch (`sp_ui_shown` 0 then 15 @ len=16) | **PASS** (modes 0/15; share 1.0; steps 0 then 15) |
| Rising-drive ratchet (PMTR=SPOS) | **PASS** — highUnique **22**; shownUnique **23**; **forwardish** this dig (meanEarly≈55.35 → meanLate≈57.2); do not invent overall Proven |
| Reverse / isolation | **skipped** (out of mop360 scope) |
| dens Proven / Accept | **No** (parked) / **none** |
| Overall / Proven | scoped latch **PASS**; rising ratchet **PASS**; ratchet/overall Proven **No** (not invented) |
| Leave | Undo `[]`; twin on RAM → leave-ask `p`; AFK mop361+ on twin RAM |

## Numbers (honest)

| Peek | highUnique | shownUnique | note |
| --- | ---: | ---: | --- |
| Ratchet | 22 | 23 | forwardish meanEarly≈55.35 → meanLate≈57.2; wordsMoved |

Stage stick: modeB=0 / modeC=15; share 1.0; lenT1=16; steps 0 then 15.

## Honesty

- Latch reconfirm **PASS**. dens **stays parked**.
- Rising ratchet **PASS** (forwardish; meanEarly ≤ meanLate). Do **not**
  invent overall Proven. Open reverseish priors stand as prior slices only.
- Reverse / isolation **not** re-run. Stock PLAYHEAD / `0x800065b5` ignored.
- No Accept / lifecycle / upstream first-release.

## Artifacts

- Private: `Projects/modwerk-builds/mop360-spos-latch-reconfirm/publish/`
- Store media: project store `media/mop360-spos-latch-reconfirm/`
- Protocol: [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
- Prior: [`usb-latch-ratchet-reconfirm-pass-mop356-2026-11-27.md`](usb-latch-ratchet-reconfirm-pass-mop356-2026-11-27.md)
- Prior: [`usb-latch-ratchet-reconfirm-open-mop355-2026-11-26.md`](usb-latch-ratchet-reconfirm-open-mop355-2026-11-26.md)
