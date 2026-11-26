# SPOS dens USB capture / mute / MAIN routing tip after mop306 (MOP-307)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-307**.
After [mop306](usb-dens-loud-proof-open-mop306-2026-11-26.md) dens
loud-proof **FAIL** with Jon unit+samples ready (#273) — Flex+AMP+RATE
tip-side still noise on USB capture. Narrows the remaining ASK JON from
vague “sample/mixer” to **mute / MAIN routing / USB capture path**.
Latch-only peer path **stands**. Catalog already **PINNED**. **No USB.
No Accept. No dens / ratchet Proven invent.**

## Verdict

| Question | Answer |
| --- | --- |
| Why dens still parked after mop306? | Loud-proof peak never cleared (≥ ~**0.01**); densA/B/C stayed **null** |
| Did Jon samples + tip Flex/AMP/RATE clear SRC/AMP half? | **Yes tip-side** — Flex `~Sub Src C2`; AMP VOL +63; RATE +63; 4 Flex candidates walked |
| Remapper miss? | **No** — STOPPED `sp_ui_shown` stick **PASS** (0 then 15 @ len=16) |
| Capture dead? | **No** — mop269 MAIN/T1 peaks ~**0.05–0.19** prove the same host hears loud bodies |
| What failed? | **USB capture mute / MAIN routing class** — MAIN + T1 + HOT all ≈ noise (**~8.3e-7**) together |
| Next dens action? | **ASK JON mute/MAIN routing** checklist below, then mop285 loud-proof Undo only |
| dens / ratchet Proven / Accept | **No** / **No** / **none** |

## Tip dig (honest)

1. mop303 asked for Flex + known-audible sample + AMP/mute/DIR +
   mixer/MAIN. mop306 ran that tip after Jon ready: sample candidate
   walk (4), AMP VOL +63, RATE re-centered +63, TRIG1+TRIG16 loud-proof
   intent — peak gate still **FAIL** before sparsify.
2. Every candidate and every dens-judged bus failed the same way:
   densS0=**0**; peakS0 ≈ **8.3e-7** on **t1**; MAIN ≈ **4.8e-7**; HOT ≈
   **2.4e-7** (store `media/mop306-spos-dens-jon-sample/` WAV pairs MAIN=0 /
   T1=2 / HOT=12). Simultaneous silence on MAIN **and** track **and**
   HOT is not a single Flex sample-slot miss.
3. Panel SRC/AMP half tip-executed is therefore **insufficient alone**.
   Remaining class is routing that tip cannot invent: track mute, AB /
   crossfader / LEVEL into MAIN, MAIN (and CUE if used) levels, and the
   USB host listening on the buses dens judges.
4. Capture path itself is alive (mop269). Latch PASS same session → do
   **not** blame the remapper. dens reopen stays **optional** and **not
   owed** until live peak ≥ ~0.01.
5. Do **not** re-run dens USB while MAIN/T1/HOT stay noise. Do **not**
   invent dens PASS from latch PASS, “samples ready”, or Flex name alone.

## ASK JON — mute / MAIN routing (tip checklist)

Jon prepares these on the Keep project / mixer / USB host **before** any
next dens Undo. Tip cannot invent mute state, MAIN level, or host routing.

| # | Prepare | Pass look | Fail → |
| --- | --- | --- | --- |
| 1 | Track **mute off** (pad / Mute Modes / scene — not only AMP VOL) | T1 not muted; ear hears one-shot | fix mute |
| 2 | Track **LEVEL** + AB / crossfader so T1 reaches **MAIN** | MAIN meters / ear on MAIN | ASK JON mixer |
| 3 | **MAIN** level up (and **CUE** if dens host listens there) | MAIN not silent | ASK JON MAIN/CUE |
| 4 | USB host captures dens-judged buses (**MAIN**, **T1**, **HOT** as mop306 WAV pairs) | host channel map matches those buses | ASK JON USB capture |
| 5 | Keep mop303 Flex + known-audible non-RECORDING1 + AMP VOL up + DIR forward + RTRG/RTIM off + LOOP OFF | panel matches | fix panel |
| 6 | Temporary **TRIG1 + TRIG16** loud (class A OK for loud-proof only) | both ends fire | fixture Open |
| 7 | Live peak gate under address **OFF**: any of MAIN / T1 / HOT peak ≥ ~**0.01** (mop269 ballpark) | peak clears floor | **stop** — dens still parked |
| 8 | Only then run [mop285](dens-loud-proof-protocol-mop285-2026-11-26.md) sparsify → mop281 hard gate → dens A/B/C | dens gates or honest null | dens **not** Proven invent |

### Still forbidden as sole loud-proof (stands)

- SRC/AMP/RATE panel alone after mop306 (Flex name + VOL +63 insufficient).
- STATIC-only / `key gabout`-only (mop282/294).
- Treating frames-alive, latch stick, or “samples ready” as dens PASS.

## dens park / reopen honesty

| State | dens | Next |
| --- | --- | --- |
| Now (after mop306/307) | **parked** | mute/MAIN routing checklist above |
| Routing ready + peak ≥ ~0.01 | optional dens Undo (mop285) | USB only; still no invent |
| Peak still noise | stay **parked** | do not dens |

Concrete ordered unmute recipe that consumes this checklist:
[`dens-unmute-main-routing-recipe-tip-mop309-2026-11-26.md`](dens-unmute-main-routing-recipe-tip-mop309-2026-11-26.md).

Peer latch-only dial-39 path (mop302/305) **stands** independently.

## What this tip does **not** claim

- USB re-run, new dens peeks, or dens Proven.
- That mop306 hard-gate FAIL is withdrawn — it **stands**.
- That Jon samples were wrong — only that panel assign + AMP/RATE did
  **not** clear USB capture peak; mute/MAIN routing remains owed.
- That peer ratchet / reverse overall is Proven (mop302 reverse still
  Open).
- Accept / catalog / firmware invent.

## Cross links

- mop306 dens Open (Jon sample FAIL): [`usb-dens-loud-proof-open-mop306-2026-11-26.md`](usb-dens-loud-proof-open-mop306-2026-11-26.md)
- mop305 hub: [`publishability-gates-hub-mop305-2026-11-26.md`](publishability-gates-hub-mop305-2026-11-26.md)
- mop304 dens Open: [`usb-dens-loud-proof-open-mop304-2026-11-26.md`](usb-dens-loud-proof-open-mop304-2026-11-26.md)
- mop303 sample/mixer tip: [`dens-sample-mixer-recipe-tip-mop303-2026-11-26.md`](dens-sample-mixer-recipe-tip-mop303-2026-11-26.md)
- mop285 Undo protocol: [`dens-loud-proof-protocol-mop285-2026-11-26.md`](dens-loud-proof-protocol-mop285-2026-11-26.md)
- mop269 loud floor (capture works): [`usb-dens-ab-reopen-open-mop269-2026-11-26.md`](usb-dens-ab-reopen-open-mop269-2026-11-26.md)
- Hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-usb-capture-mute-main-routing-tip-mop-307)
- Concrete unmute recipe (mop309): [`dens-unmute-main-routing-recipe-tip-mop309-2026-11-26.md`](dens-unmute-main-routing-recipe-tip-mop309-2026-11-26.md)
- Host USB capture path tip after mop313 (mop314): [`dens-host-usb-capture-path-tip-mop314-2026-11-26.md`](dens-host-usb-capture-path-tip-mop314-2026-11-26.md)
