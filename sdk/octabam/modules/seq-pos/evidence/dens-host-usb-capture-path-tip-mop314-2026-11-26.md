# SPOS dens host USB capture path tip after mop313 (MOP-314)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-314**.
After [mop313](usb-dens-twin-live-main-unmute-loud-proof-open-mop313-2026-11-26.md)
dens loud-proof **FAIL** with twin-first boot + Jon MAIN unmute on the
**live twin** (hear T1) — tip mute/LEVEL + Jon ear still left dens
MAIN/T1/HOT ≈ noise. Narrows the residual ASK JON from mute/MAIN panel
alone to the **host USB capture path**. Latch-only peer path **stands**.
Catalog already **PINNED**. **No USB. No Accept. No dens / ratchet Proven
invent.**

## Verdict

| Question | Answer |
| --- | --- |
| Why dens still parked after mop313? | Loud-proof peak never cleared (≥ ~**0.01**); densA/B/C stayed **null** |
| Did Jon hear T1 on live twin MAIN? | **Yes** (mop313 pause cleared on hear-T1 signal) |
| Did tip mop309 unmute run? | **Yes** — mute=`254` (T1 bit0 clear; no toggle); solo=`0`; fader A; LEVEL up |
| Remapper miss? | **No** — STOPPED `sp_ui_shown` stick **PASS** (0 then 15 @ len=16) |
| Capture dead forever? | **No** — mop269 MAIN/T1 peaks ~**0.05–0.19** prove the same host+pairs can hear loud bodies |
| What failed after unmute? | **Host USB dens pairs** still ≈ noise (**~8.3e-7**; identical across 4 Flex candidates) while ear MAIN worked |
| Next dens action? | **ASK JON host USB capture path** checklist below, then mop285 loud-proof Undo only |
| dens / ratchet Proven / Accept | **No** / **No** / **none** |

## Tip dig (honest) — host USB capture path

1. mop307/309 named mute / MAIN routing / host bus as one class. mop311–
   mop313 exhausted tip-side unmute + Jon MAIN unmute (Keep tip, then
   **live twin**). Ear path cleared; USB dens peak did **not**.
2. mop313 dens-log `hostBusMap`: **MAIN=0/1**, **T1=2/3**, **HOT=12/13**
   (starting channel indices into the host multichannel capture — same
   pairs as mop306/mop269). Peak gate judges those pairs, not “whatever
   the speakers play”.
3. Classic twenty-channel USB Audio layout
   ([`usb-audio-out-tracks-main-cue` LEGACY](../../usb-audio-out-tracks-main-cue/LEGACY.md)):
   ch **1–16** = tracks post-FX **pre-fader**; ch **17–18** = MAIN mix;
   ch **19–20** = CUE. Under that map, dens pairs **0/1 · 2/3 · 12/13**
   are track taps (T1 / T2 / T7 pre-fader), **not** mix MAIN **16/17**.
   A host opened on a **2-ch Main-only** (or stale WASAPI format) cannot
   supply those dens pairs even when the DAC MAIN is audible.
4. Windows stores one capture endpoint format per device: after a
   channel-count switch, WASAPI/MME/DirectSound can refuse or open the
   wrong layout until Recording → Properties → Advanced is reselected
   ([midi-usb integrate note](../../../../docs/module-guides/midi-usb.md);
   WDM-KS opened 2-ch at once historically). Dens digs on DESKTOP-JH92J0W
   use the bridge `sounddevice` / `rec.py`-class path that expects the
   multichannel stream dens maps.
5. Store media for mop313 loud-proof WAVs are exact digital silence on
   MAIN/T1/HOT pairs while dens-log reports ~**8.3e-7** noise floor —
   same class B hard-gate refuse as mop306/311/312. Identical peak across
   all four Flex candidates is **not** a single sample-slot miss.
6. Capture path itself is alive when the host hears (mop269). Latch PASS
   same mop313 session → do **not** blame the remapper. dens reopen stays
   **optional** and **not owed** until live peak ≥ ~0.01 on dens-judged
   pairs.

Do **not** re-run dens USB while dens MAIN/T1/HOT pairs stay noise. Do
**not** invent dens PASS from Jon ear MAIN, latch PASS, mute=`254`, or
Flex name alone.

## ASK JON — host USB capture path (tip checklist)

Jon prepares these on the **host PC + twin USB audio** **before** any
next dens Undo. Tip cannot invent sounddevice device, WASAPI format, or
channel map.

| # | Prepare | Pass look | Fail → |
| --- | --- | --- | --- |
| 1 | Twin / Keep base still streams the **multichannel** USB Audio layout dens expects (classic **20-ch** tracks+MAIN+CUE, or an equivalent that still exposes pairs 0/1 · 2/3 · 12/13) | Host device shows matching channel count | fix USB Audio layout / base; do not dens on 2-ch-only if dens map needs 20 |
| 2 | Windows Recording device = the Octatrack USB input dens uses; after any layout change, reselect format (Advanced) so WASAPI matches channel count | Host opens at expected channel count / rate | ASK JON WASAPI / device |
| 3 | dens host bus map still **MAIN=0/1 T1=2/3 HOT=12/13** (mop306 pairs) — or update the dig map explicitly if the layout moved MAIN to 16/17 | Channel map matches dens-judged pairs | ASK JON USB capture map |
| 4 | Keep mop309 unmute + mop303 Flex panel still true on the **live** session dens will capture | Ear + mute/LEVEL/AB as mop313 | fix unmute ([mop309](dens-unmute-main-routing-recipe-tip-mop309-2026-11-26.md)) |
| 5 | Live peak gate under address **OFF**: any dens-judged pair peak ≥ ~**0.01** (mop269 ballpark) | peak clears floor | **stop** — dens still parked |
| 6 | Only then run [mop285](dens-loud-proof-protocol-mop285-2026-11-26.md) sparsify → mop281 hard gate → dens A/B/C | dens gates or honest null | dens **not** Proven invent |

### Still forbidden as sole loud-proof (stands)

- Treating Jon **ear** MAIN as USB dens peak PASS.
- SRC/AMP/RATE / mute bit / LEVEL tip-side alone after mop311–313.
- Assuming dens label “MAIN” == classic USB mix MAIN (16/17) without
  checking the dig’s `hostBusMap`.
- Treating frames-alive, latch stick, or “samples ready” as dens PASS.

## dens park / reopen honesty

| State | dens | Next |
| --- | --- | --- |
| Now (after mop313/314) | **parked** | host USB capture checklist above |
| Host capture ready + peak ≥ ~0.01 | optional dens Undo (mop285) | USB only; still no invent |
| Peak still noise | stay **parked** | do not dens |

Peer latch-only dial-39 path (mop302/305/308/310) **stands** independently.

## What this tip does **not** claim

- USB re-run, new dens peeks, or dens Proven.
- That mop313 hard-gate FAIL is withdrawn — it **stands**.
- That Jon’s ear unmute was wrong — only that ear MAIN ≠ dens USB pairs.
- That peer ratchet / reverse overall is Proven (mop302 reverse still
  Open).
- Accept / catalog / firmware invent.

## Cross links

- mop313 dens Open (twin-live MAIN unmute FAIL): [`usb-dens-twin-live-main-unmute-loud-proof-open-mop313-2026-11-26.md`](usb-dens-twin-live-main-unmute-loud-proof-open-mop313-2026-11-26.md)
- mop312 dens Open: [`usb-dens-main-unmute-loud-proof-open-mop312-2026-11-26.md`](usb-dens-main-unmute-loud-proof-open-mop312-2026-11-26.md)
- mop311 dens Open: [`usb-dens-unmute-loud-proof-open-mop311-2026-11-26.md`](usb-dens-unmute-loud-proof-open-mop311-2026-11-26.md)
- mop309 unmute recipe: [`dens-unmute-main-routing-recipe-tip-mop309-2026-11-26.md`](dens-unmute-main-routing-recipe-tip-mop309-2026-11-26.md)
- mop307 mute/MAIN/capture class tip: [`dens-usb-capture-mute-main-routing-tip-mop307-2026-11-26.md`](dens-usb-capture-mute-main-routing-tip-mop307-2026-11-26.md)
- mop285 Undo protocol: [`dens-loud-proof-protocol-mop285-2026-11-26.md`](dens-loud-proof-protocol-mop285-2026-11-26.md)
- mop269 loud floor (capture works): [`usb-dens-ab-reopen-open-mop269-2026-11-26.md`](usb-dens-ab-reopen-open-mop269-2026-11-26.md)
- USB Audio classic map: [`../../usb-audio-out-tracks-main-cue/LEGACY.md`](../../usb-audio-out-tracks-main-cue/LEGACY.md)
- Hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-host-usb-capture-path-tip-mop-314)
