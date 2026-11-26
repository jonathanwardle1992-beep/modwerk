# SPOS latch + dial-39 rising ratchet reconfirm USB (MOP-321 / mop315–320 class)

Europe/London · 26 November 2026. Tracker **MOP-321**. Host
DESKTOP-JH92J0W. Keep-safe Undo **non-dens** mop315–320-class reconfirm of
mop302 / mop308 / mop315 / mop316 / mop317 / mop318 / mop319 / mop320 latch +
dial-39 rising ratchet while dens stays parked after mop313. Twin
`cdfb0c2755afedfd…` (RAM-booted from tip Keep `eb667962…`; dig-start Keep tip
active — twin not on RAM until tip boot). Inventory: SPOS + Tempo + Trig Prob
(**no** Play Modes). dens **parked**. Reverse / TEMPO·TSPD isolation
**skipped**. **No Accept. No Proven invent. No upstream.**

## Verdict

| Gate | Result |
| --- | --- |
| Keep tip twin on RAM | OK (`cdfb0c2755afedfd…`; tip Keep was `eb667962…` before boot) |
| Inventory dial-39 | SPOS + Tempo + Trig Prob; no Play Modes; tip-matched |
| Dial-max | **39** |
| Stage / latch (`sp_ui_shown` 0 then 15 @ len=16) | **PASS** (modes 0/15; share 1.0; steps 0 then 15) |
| Rising-drive ratchet (PMTR=SPOS) | **PASS** — highUnique **20**; shownUnique **21**; **forwardish** (meanEarly≈58.4 → meanLate≈60.7); wordsMoved |
| Reverse / isolation | **skipped** (out of mop321 scope) |
| dens Proven / Accept | **No** (parked) / **none** |
| Overall / Proven | scoped latch **PASS**; rising ratchet **PASS**; ratchet/overall Proven **No** (not invented) |
| Leave | Undo `[]`; twin on RAM → **ASK JON PC** |

## Numbers (honest)

| Peek | highUnique | shownUnique | note |
| --- | ---: | ---: | --- |
| Ratchet | 20 | 21 | forwardish meanEarly≈58.4 → meanLate≈60.7; wordsMoved |

Stage stick: modeB=0 / modeC=15; share 1.0; lenT1=16; steps 0 then 15.

## Honesty

- Latch reconfirm **PASS** on the same dial-39 inventory (mop302/mop308/
  mop315–320 class). dens **stays parked**.
- Rising ratchet this dig was **forwardish** — gate **PASS** (aligns with
  mop308 highUnique 18 / mop315 21 / mop318 20 / mop320 18 PASS; mop316/317/319
  Open reverseish stand as prior slices only).
- Reverse A and TEMPO/TSPD isolation were **not** re-run — do **not**
  invent those gates or overall Proven from this slice.
- Stock PLAYHEAD / `0x800065b5` ignored as PASS metric.
- No Accept / lifecycle / upstream first-release.

## Artifacts

- Private: `Projects/modwerk-builds/mop321-spos-latch-reconfirm/publish/`
- Store media: project store `media/mop321-spos-latch-reconfirm/`
- Protocol: [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
- Prior reconfirm: [`usb-latch-ratchet-reconfirm-pass-mop320-2026-11-26.md`](usb-latch-ratchet-reconfirm-pass-mop320-2026-11-26.md)
- Prior reconfirm: [`usb-latch-ratchet-reconfirm-open-mop319-2026-11-26.md`](usb-latch-ratchet-reconfirm-open-mop319-2026-11-26.md)
- Prior reconfirm: [`usb-latch-ratchet-reconfirm-pass-mop318-2026-11-26.md`](usb-latch-ratchet-reconfirm-pass-mop318-2026-11-26.md)
- Prior reconfirm: [`usb-latch-ratchet-reconfirm-open-mop317-2026-11-26.md`](usb-latch-ratchet-reconfirm-open-mop317-2026-11-26.md)
- Prior reconfirm: [`usb-latch-ratchet-reconfirm-open-mop316-2026-11-26.md`](usb-latch-ratchet-reconfirm-open-mop316-2026-11-26.md)
- Prior reconfirm: [`usb-latch-ratchet-reconfirm-pass-mop315-2026-11-26.md`](usb-latch-ratchet-reconfirm-pass-mop315-2026-11-26.md)
- Prior reconfirm: [`usb-latch-ratchet-reconfirm-pass-mop308-2026-11-26.md`](usb-latch-ratchet-reconfirm-pass-mop308-2026-11-26.md)
- Prior closeout: [`usb-dial39-closeout-open-mop302-2026-11-26.md`](usb-dial39-closeout-open-mop302-2026-11-26.md)
