# SPOS dens after Jon MAIN unmute + loud-proof Keep-safe Undo USB (MOP-312 / mop309 + mop285)

Europe/London · 26 November 2026. Tracker **MOP-312**. Host
DESKTOP-JH92J0W. Keep-safe Undo dens after Jon MAIN unmute done / unit
free, then [mop309](dens-unmute-main-routing-recipe-tip-mop309-2026-11-26.md)
unmute recipe tip-side +
[mop285](dens-loud-proof-protocol-mop285-2026-11-26.md) loud-proof peak
gate before sparsify. Twin `cdfb0c2755afedfd…` (RAM-booted from tip Keep
`eb667962…`; dig-start Identify showed Keep tip active — twin **not**
on RAM until tip boot). Inventory tip-matched Play Modes + SEQ POS.
**No Accept. No dens Proven invent.**

## Verdict

| Gate | Result |
| --- | --- |
| Twin / dual inventory | tip-matched Play Modes + SEQ POS |
| Dig-start twin | Keep tip active → twin **not** on RAM; tip booted twin Undo-only |
| Jon MAIN unmute signal | received (unit free) before dig |
| mop309 unmute tip-side | mute word `0x8000000a` **254** before/after (T1 bit0 clear → tip did **not** toggle); solo **0**; fader park A; LEVEL raised; Mute Modes soft on empty twin |
| Loud-proof peak (pre-sparsify) | **FAIL** — densS0=**0**; peakS0 ≈ **8.3e-7** (noise) on t1; MAIN/HOT same class (4 Flex candidates) |
| Sparsify / mop281 hard gate / dens | **Skipped** (loud-proof stop) |
| Stage / `sp_ui_shown` stick | **PASS** (0 then 15 @ len=16) |
| densA / densB / densC | **null / null / null** |
| dens Proven | **No** |
| Latch-only | **Stands** |
| Accept | **none** |
| Leave | Undo `[]`; twin on RAM → **ASK JON PC** + **ASK JON unmute/MAIN on twin** |

## dens numbers

| densA | densB | densC |
| --- | --- | --- |
| **null** | **null** | **null** |

Not invent dens PASS. Not invent 0/0/0 after loud-proof FAIL.

## Honesty

- Jon MAIN unmute done / unit free before dig. Dig-start Keep tip was
  active (ASK JON PC twin-on-RAM pre-check); tip booted twin Undo-only.
- mop309 unmute recipe **ran tip-side** (mute/solo peek, fader A, LEVEL,
  CUE tap, then mop303 Flex+AMP+RATE+TRIG1+TRIG16). T1 mute bit was
  already clear (`mute=254` = `0xFE`); tip correctly did **not** FUNC+T1
  toggle.
- Peak still ≈ noise on MAIN/T1/HOT after twin boot — same class as
  mop311. Twin RAM boot / dig fixture may drop project MAIN / AB→MAIN
  Jon set on Keep tip; tip pad+LEVEL+fader still insufficient alone.
- Capture **not** dead — mop269 MAIN/T1 peaks ~0.05–0.19 prove the same
  host hears loud bodies.
- Latch PASS same session → remapper not blamed.
- Honest Open/null — dens stays **parked** until peak ≥ ~0.01 under the
  *twin* session; do **not** invent dens PASS from Jon unmute signal or
  latch PASS alone.

## Artifacts

- Private: `Projects/modwerk-builds/mop312-spos-dens-main-unmute/publish/`
- Store media: project store `media/mop312-spos-dens-main-unmute/`
- Prior dens Open:
  [`usb-dens-unmute-loud-proof-open-mop311-2026-11-26.md`](usb-dens-unmute-loud-proof-open-mop311-2026-11-26.md),
  [`usb-dens-loud-proof-open-mop306-2026-11-26.md`](usb-dens-loud-proof-open-mop306-2026-11-26.md)
- Unmute recipe tip:
  [`dens-unmute-main-routing-recipe-tip-mop309-2026-11-26.md`](dens-unmute-main-routing-recipe-tip-mop309-2026-11-26.md)
- Protocol:
  [`dens-loud-proof-protocol-mop285-2026-11-26.md`](dens-loud-proof-protocol-mop285-2026-11-26.md)
