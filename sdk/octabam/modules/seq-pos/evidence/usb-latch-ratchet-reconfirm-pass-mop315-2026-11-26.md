# SPOS latch + dial-39 rising ratchet reconfirm USB (MOP-315 / mop302 · mop308)

Europe/London · 26 November 2026. Tracker **MOP-315**. Host
DESKTOP-JH92J0W. Keep-safe Undo **non-dens** reconfirm of mop302 /
mop308 latch + dial-39 rising ratchet after dens park
([MOP-313](usb-dens-twin-live-main-unmute-loud-proof-open-mop313-2026-11-26.md)).
Twin `cdfb0c2755afedfd…` (RAM-booted from tip Keep `eb667962…` after
Jon PC; dig-start Keep tip active — twin not on RAM until tip boot).
Inventory: SPOS + Tempo + Trig Prob (**no** Play Modes). dens
**parked**. Reverse / TEMPO·TSPD isolation **skipped**. **No Accept.
No Proven invent. No upstream.**

## Verdict

| Gate | Result |
| --- | --- |
| Keep tip twin on RAM | OK (`cdfb0c2755afedfd…`; tip Keep was `eb667962…` before boot) |
| Inventory dial-39 | SPOS + Tempo + Trig Prob; no Play Modes; tip-matched |
| Dial-max | **39** |
| Stage / latch (`sp_ui_shown` 0 then 15 @ len=16) | **PASS** (modes 0/15; share 1.0; steps 0 then 15) |
| Rising-drive ratchet (PMTR=SPOS) | **PASS** — highUnique **21**; shownUnique **20**; forwardish |
| Reverse / isolation | **skipped** (out of mop315 scope) |
| dens Proven / Accept | **No** (parked) / **none** |
| Overall / Proven | scoped reconfirm **PASS**; ratchet/overall Proven **No** (not invented) |
| Leave | Undo `[]`; twin on RAM → **ASK JON PC** |

## Numbers (honest)

| Peek | highUnique | shownUnique | note |
| --- | ---: | ---: | --- |
| Ratchet | 21 | 20 | forwardish meanEarly≈63.1 → meanLate≈64.8 |

Stage stick: modeB=0 / modeC=15; share 1.0; lenT1=16; steps 0 then 15.

## Honesty

- Reconfirms mop302 / mop308 latch + rising ratchet on the same dial-39
  inventory after dens park (mop313). dens **stays parked**.
- Reverse A and TEMPO/TSPD isolation were **not** re-run — do **not**
  invent those gates or overall Proven from this slice.
- mop302 reverse Open / isolation PASS stand as prior dig only.
- Stock PLAYHEAD / `0x800065b5` ignored as PASS metric.
- No Accept / lifecycle / upstream first-release.

## Artifacts

- Private: `Projects/modwerk-builds/mop315-spos-latch-reconfirm/publish/`
- Store media: project store `media/mop315-spos-latch-reconfirm/`
- Protocol: [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
- Prior reconfirm: [`usb-latch-ratchet-reconfirm-pass-mop308-2026-11-26.md`](usb-latch-ratchet-reconfirm-pass-mop308-2026-11-26.md)
- Prior closeout: [`usb-dial39-closeout-open-mop302-2026-11-26.md`](usb-dial39-closeout-open-mop302-2026-11-26.md)
