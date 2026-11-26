# SPOS latch + dial-39 rising ratchet reconfirm USB (MOP-308 / mop302)

Europe/London · 26 November 2026. Tracker **MOP-308**. Host
DESKTOP-JH92J0W. Keep-safe Undo **non-dens** reconfirm of mop302 latch +
dial-39 rising ratchet after mop306/307 dens park. Twin
`cdfb0c2755afedfd…` (RAM-booted from tip Keep `eb667962…`). Inventory:
SPOS + Tempo + Trig Prob (**no** Play Modes). dens **parked**. Reverse /
TEMPO·TSPD isolation **skipped** this dig. **No Accept. No Proven invent.
No upstream.**

## Verdict

| Gate | Result |
| --- | --- |
| Keep tip twin on RAM | OK (`cdfb0c2755afedfd…`; tip Keep was `eb667962…` before boot) |
| Inventory dial-39 | SPOS + Tempo + Trig Prob; no Play Modes; tip-matched |
| Dial-max | **39** |
| Stage / latch (`sp_ui_shown` 0 then 15 @ len=16) | **PASS** (modes 0/15; share 1.0; steps 0 then 15) |
| Rising-drive ratchet (PMTR=SPOS) | **PASS** — highUnique **18**; shownUnique **12**; forwardish |
| Reverse / isolation | **skipped** (out of mop308 scope) |
| dens Proven / Accept | **No** (parked) / **none** |
| Overall / Proven | scoped reconfirm **PASS**; ratchet/overall Proven **No** (not invented) |
| Leave | Undo `[]`; twin on RAM → **ASK JON PC** |

## Numbers (honest)

| Peek | highUnique | shownUnique | note |
| --- | ---: | --- | --- |
| Ratchet | 18 | 12 | forwardish meanEarly≈54.6 → meanLate≈68.1 |

Stage stick: modeB=0 / modeC=15; share 1.0; lenT1=16; steps 0 then 15.

## Honesty

- Reconfirms mop302 latch + rising ratchet on the same dial-39 inventory
  after dens park (mop306/307). dens **stays parked**.
- Reverse A and TEMPO/TSPD isolation were **not** re-run — do **not**
  invent those gates or overall Proven from this slice.
- mop302 reverse Open / isolation PASS stand as prior dig only.
- Stock PLAYHEAD / `0x800065b5` ignored as PASS metric.
- No Accept / lifecycle / upstream first-release.

## Artifacts

- Private: `Projects/modwerk-builds/mop308-spos-latch-ratchet-reconfirm/publish/`
- Store media: project store `media/mop308-spos-latch-ratchet-reconfirm/`
- Protocol: [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
- Prior closeout: [`usb-dial39-closeout-open-mop302-2026-11-26.md`](usb-dial39-closeout-open-mop302-2026-11-26.md)
