# SPOS latch + dial-39 rising ratchet reconfirm USB (MOP-356 / mop315–355 class)

Europe/London · 27 November 2026. Tracker **MOP-356**. Host
DESKTOP-JH92J0W. Keep-safe Undo **non-dens** mop315–355-class reconfirm of
mop302 / mop308 / mop315 / mop316 / mop317 / mop318 / mop319 / mop320 /
mop321 / mop322 / mop323 / mop324 / mop325 / mop326 / mop327 / mop328 /
mop329 / mop330 / mop331 / mop332 / mop333 / mop334 / mop335 / mop336 /
mop337 / mop338 / mop339 / mop340 / mop341 / mop342 / mop343 / mop344 /
mop345 / mop346 / mop347 / mop348 / mop349 / mop350 / mop351 / mop352 /
mop353 / mop354 / mop355 latch + dial-39 rising ratchet while dens stays
parked after mop313. Twin `cdfb0c2755afedfd…` (RAM-booted from tip Keep
`eb667962…`; dig-start Keep tip active after Jon `p` — twin not on RAM
until tip boot). Inventory: SPOS + Tempo + Trig Prob (**no** Play Modes).
dens **parked**. Reverse / TEMPO·TSPD isolation **skipped**. **No Accept.
No Proven invent. No upstream.**

## Verdict

| Gate | Result |
| --- | --- |
| Keep tip twin on RAM | OK (`cdfb0c2755afedfd…`; tip Keep was `eb667962…` before boot) |
| Inventory dial-39 | SPOS + Tempo + Trig Prob; no Play Modes; tip-matched |
| Dial-max | **39** |
| Stage / latch (`sp_ui_shown` 0 then 15 @ len=16) | **PASS** (modes 0/15; share 1.0; steps 0 then 15) |
| Rising-drive ratchet (PMTR=SPOS) | **PASS** — highUnique **21**; shownUnique **20**; **forwardish** this dig (meanEarly≈59.7 → meanLate≈62.35); do not invent overall Proven |
| Reverse / isolation | **skipped** (out of mop356 scope) |
| dens Proven / Accept | **No** (parked) / **none** |
| Overall / Proven | scoped latch **PASS**; rising ratchet **PASS**; ratchet/overall Proven **No** (not invented) |
| Leave | Undo `[]`; twin on RAM → **ASK JON `p`** |

## Numbers (honest)

| Peek | highUnique | shownUnique | note |
| --- | ---: | ---: | --- |
| Ratchet | 21 | 20 | forwardish meanEarly≈59.7 → meanLate≈62.35; wordsMoved |

Stage stick: modeB=0 / modeC=15; share 1.0; lenT1=16; steps 0 then 15.

## Honesty

- Latch reconfirm **PASS** on the same dial-39 inventory (mop302/mop308/
  mop315–355 class). dens **stays parked**.
- Rising ratchet this dig was **forwardish** under the forward arm —
  dig gate **PASS** (meanEarly ≤ meanLate; wordsMoved + highUnique ≥3);
  mop308/315/318/320/321/323/325/326/327/330/333/336/337/339/340/341/
  342/343/349/350/352/353/356 PASS align; mop316/317/319/322/324/328/
  329/331/332/334/335/338/344/345/346/347/348/351/354/355 Open reverseish
  stand as prior slices only. Do **not** invent overall Proven from this
  slice.
- Reverse A and TEMPO/TSPD isolation were **not** re-run — do **not**
  invent those gates or overall Proven from this slice.
- Stock PLAYHEAD / `0x800065b5` ignored as PASS metric.
- No Accept / lifecycle / upstream first-release.

## Artifacts

- Private: `Projects/modwerk-builds/mop356-spos-latch-reconfirm/publish/`
- Store media: project store `media/mop356-spos-latch-reconfirm/`
- Protocol: [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
- Prior reconfirm: [`usb-latch-ratchet-reconfirm-open-mop355-2026-11-26.md`](usb-latch-ratchet-reconfirm-open-mop355-2026-11-26.md)
- Prior reconfirm: [`usb-latch-ratchet-reconfirm-open-mop354-2026-11-26.md`](usb-latch-ratchet-reconfirm-open-mop354-2026-11-26.md)
- Prior reconfirm: [`usb-latch-ratchet-reconfirm-pass-mop353-2026-11-26.md`](usb-latch-ratchet-reconfirm-pass-mop353-2026-11-26.md)
- Prior reconfirm: [`usb-latch-ratchet-reconfirm-pass-mop352-2026-11-26.md`](usb-latch-ratchet-reconfirm-pass-mop352-2026-11-26.md)
- Prior reconfirm: [`usb-latch-ratchet-reconfirm-open-mop351-2026-11-26.md`](usb-latch-ratchet-reconfirm-open-mop351-2026-11-26.md)
- Prior reconfirm: [`usb-latch-ratchet-reconfirm-pass-mop350-2026-11-26.md`](usb-latch-ratchet-reconfirm-pass-mop350-2026-11-26.md)
- Prior closeout: [`usb-dial39-closeout-open-mop302-2026-11-26.md`](usb-dial39-closeout-open-mop302-2026-11-26.md)
