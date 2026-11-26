# SPOS dens unmute / MAIN routing recipe tip after mop307 (MOP-309)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-309**.
After [mop307](dens-usb-capture-mute-main-routing-tip-mop307-2026-11-26.md)
named the remaining class (mute / MAIN routing / USB capture path) and
left a high-level ASK JON checklist, this tip lands the **concrete dens
unmute recipe** Jon (or tip) runs before any next dens Undo. Consumes
mop307's checklist into ordered panel / mixer / host steps. Latch-only
peer path **stands**. Catalog already **PINNED**. **No USB. No Accept.
No dens / ratchet Proven invent.**

## Verdict

| Question | Answer |
| --- | --- |
| Why a new tip after mop307? | mop307 classed the leave; dens still needs an ordered unmute recipe tip can cite |
| Remapper miss? | **No** — mop306/307 latch PASS stands |
| Capture dead? | **No** — mop269 MAIN/T1 peaks ~**0.05–0.19** prove host hears loud bodies |
| What this tip lands? | Concrete unmute → MAIN → host-bus recipe below |
| Next dens action? | USB consumer [mop311](usb-dens-unmute-loud-proof-open-mop311-2026-11-26.md) ran recipe tip-side — peak still noise; dens stays parked; ASK JON unmute/MAIN |
| dens / ratchet Proven / Accept | **No** / **No** / **none** |

## Tip dig (honest)

1. mop306 Flex+AMP+RATE tip-side still left MAIN **and** T1 **and** HOT
   ≈ noise (~**8.3e-7**). Simultaneous silence is not a single sample-slot
   miss ([mop307](dens-usb-capture-mute-main-routing-tip-mop307-2026-11-26.md)).
2. mop303 “mute off” + “mixer/MAIN” was too coarse — AMP VOL +63 does
   **not** unmute a muted track, and a cued / AB-parked / MAIN-down path
   can keep USB dens buses at noise while the panel looks loud.
3. tip24 Keep carries Mute Modes; PERSONALIZE MUTE MODE changes *how*
   mute cuts (OT / OTFX / OTFX-T / DT-T), but dens loud-proof still needs
   the track **unmuted** and routed into the buses dens judges.
4. This tip does **not** re-run dens, invent a peak, or claim the recipe
   already cleared the floor — only names the ordered unmute steps owed
   before mop285.

Do **not** re-run dens USB while MAIN/T1/HOT stay noise. Do **not**
invent dens PASS from latch PASS, “samples ready”, or AMP VOL alone.

## Concrete dens unmute recipe (ordered)

Run on the Keep project / mixer / USB host **before** any next dens Undo.
Tip cannot invent mute state, MAIN level, or host routing. Stop at the
first Fail row.

| # | Step | How (panel / host) | Pass look | Fail → |
| --- | --- | --- | --- | --- |
| 1 | **Unmute T1 pad** | Track mute gesture on **T1** (stock mute pad / Mute Modes mute — **not** AMP VOL) | T1 not muted; ear hears one-shot on a trig | fix mute; stop dens |
| 2 | **Clear solo exclusion** | No other-track **solo** that solos T1 out of MAIN | T1 audible on MAIN when played alone | clear solo |
| 3 | **Scene mute / AB park** | If SCENE A/B lock mute on T1, clear that lock **or** park crossfader on the unmuted scene end | T1 not scene-muted at the fader position used for dens | ASK JON scene |
| 4 | **Mute Modes honesty** | tip24 Keep may have Mute Modes; PERSONALIZE → MUTE MODE may be OT/OTFX/… — unmute still required; prefer **OT** for loud-proof so unmute = immediate cut restore | track unmuted under chosen mode | fix mute; do not dens muted |
| 5 | **Track LEVEL up** | Select T1; raise **LEVEL** encoder (mixer LEVEL — distinct from AMP VOL) | T1 LEVEL not floored | raise LEVEL |
| 6 | **AB → MAIN** | Assign T1 AB so the track feeds **MAIN** (not CUE-only); set crossfader so that AB reaches MAIN at the dens fader position | MAIN meters / ear on MAIN move with T1 trigs | ASK JON mixer AB |
| 7 | **MAIN (and CUE) up** | Raise **MAIN** level; if dens host also listens on **CUE**, raise CUE too | MAIN not silent | ASK JON MAIN/CUE |
| 8 | **USB host bus map** | Host captures dens-judged buses as mop306 WAV pairs: **MAIN=0/1**, **T1=2/3**, **HOT=12/13** (see [mop314](dens-host-usb-capture-path-tip-mop314-2026-11-26.md) after mop313 ear≠USB) | channel map + multichannel/WASAPI open match those pairs | ASK JON USB capture |
| 9 | **Keep mop303 Flex panel** | Flex T1; known-audible non-RECORDING1 sample; AMP VOL up; DIR forward; RTRG/RTIM **off**; LOOP **OFF**; RATE usable (mop306 used +63) | panel matches | fix panel ([mop303](dens-sample-mixer-recipe-tip-mop303-2026-11-26.md)) |
| 10 | **Loud-proof trigs** | Temporary **TRIG1 + TRIG16** loud (class A OK for loud-proof only) | both ends fire | fixture Open |
| 11 | **Live peak gate** | Address **OFF** (PLAY or LIVE): any of MAIN / T1 / HOT peak ≥ ~**0.01** (mop269 ballpark); densS0 ≥ 1/s preferred | peak clears floor | **stop** — dens still parked |
| 12 | **Only then dens** | Run [mop285](dens-loud-proof-protocol-mop285-2026-11-26.md) sparsify → mop281 hard gate → dens A/B/C | dens gates or honest null | dens **not** Proven invent |

### Still forbidden as sole loud-proof (stands)

- AMP VOL up alone (does not unmute; mop306 AMP +63 still noise).
- SRC/AMP/RATE panel alone after mop306/307.
- STATIC-only / `key gabout`-only (mop282/294).
- Treating frames-alive, latch stick, or “samples ready” as dens PASS.
- Cue-only listen while dens judges MAIN/T1/HOT (mismatch host bus).

## dens park / reopen honesty

| State | dens | Next |
| --- | --- | --- |
| Now (after mop307/309) | **parked** | unmute recipe above |
| Recipe ready + peak ≥ ~0.01 | optional dens Undo (mop285) | USB only; still no invent |
| Peak still noise | stay **parked** | do not dens |

Peer latch-only dial-39 path (mop302/305) **stands** independently.

## What this tip does **not** claim

- USB re-run, new dens peeks, or dens Proven.
- That mop306 hard-gate FAIL or mop307 class is withdrawn — both **stand**.
- That Jon already unmuted / MAIN-routed — tip only names the recipe.
- That peer ratchet / reverse overall is Proven (mop302 reverse still
  Open).
- Accept / catalog / firmware invent.

## Cross links

- mop307 mute/MAIN class tip: [`dens-usb-capture-mute-main-routing-tip-mop307-2026-11-26.md`](dens-usb-capture-mute-main-routing-tip-mop307-2026-11-26.md)
- mop306 dens Open (Jon sample FAIL): [`usb-dens-loud-proof-open-mop306-2026-11-26.md`](usb-dens-loud-proof-open-mop306-2026-11-26.md)
- mop305 hub: [`publishability-gates-hub-mop305-2026-11-26.md`](publishability-gates-hub-mop305-2026-11-26.md)
- mop303 sample/mixer tip: [`dens-sample-mixer-recipe-tip-mop303-2026-11-26.md`](dens-sample-mixer-recipe-tip-mop303-2026-11-26.md)
- mop285 Undo protocol: [`dens-loud-proof-protocol-mop285-2026-11-26.md`](dens-loud-proof-protocol-mop285-2026-11-26.md)
- mop269 loud floor (capture works): [`usb-dens-ab-reopen-open-mop269-2026-11-26.md`](usb-dens-ab-reopen-open-mop269-2026-11-26.md)
- Hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-unmute-main-routing-recipe-tip-mop-309)
