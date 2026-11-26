# SPOS dens sample/mixer recipe tip after loud-proof FAIL (MOP-303)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-303**.
After [mop302](usb-dial39-closeout-open-mop302-2026-11-26.md) dial-39
same-set closeout **Open** (dens still **parked**) and
[mop294 dens](usb-dens-loud-proof-open-mop294-2026-11-26.md) loud-proof
**FAIL** (peakS0 ≈ **8.3e-7**; densA/B/C **null**). Latch-only peer path
**stands**. Catalog already **PINNED**. **No USB. No Accept. No dens /
ratchet Proven invent.**

## Verdict

| Question | Answer |
| --- | --- |
| Why dens still parked after mop302? | mop294 loud-proof never cleared mop283 live peak ≥ ~**0.01** |
| Remapper miss? | **No** — STOPPED `sp_ui_shown` stick **PASS** on mop282/294/302 |
| Capture dead? | **No** — frames advanced; mop269 MAIN/T1 peaks ~**0.05–0.19** prove capture hears loud bodies |
| What failed? | Body / project sample / mixer / MAIN level class — tip cannot invent card audio |
| Next dens action? | **ASK JON sample/mixer recipe** below, then mop285 loud-proof Undo only |
| dens / ratchet Proven / Accept | **No** / **No** / **none** |

## Tip dig (honest)

1. mop283/285 already required Flex loud-proof peak ≥ ~0.01 **before**
   sparsify. mop282/294 never cleared that gate (class B blocked correctly;
   dens stayed **null/null/null** — not invent 0/0/0).
2. mop294 dens media reused **STATIC** + `~key gabout` mop281 body path
   (store `02e`/`02f`/`02h`; dens-log fixture
   `SPOS_DENS_AB_MOP281_AUDIBLE_BODY_ASYMMETRIC`) — **skipped** the Flex
   loud-proof step. That is a tip protocol miss, not a remapper miss.
3. mop282 follow-ups (STATIC/`key gabout` then FLEX+AMP) still peaked ≈
   noise on MAIN/T1/HOT while frames advanced → project/sample/mixer
   class (mop283 already said ASK JON).
4. mop269 TRIG1+TRIG16 loud fixture reached peak ~0.05–0.19 on the same
   host capture path — floor is reachable when the Keep project body is
   actually loud.
5. Latch-only peer ratchet (mop301/302 dial-39 lineage) does **not** need
   dens PASS. dens reopen remains **optional** and **not owed** until the
   sample/mixer recipe below is ready.

Do **not** re-run dens USB while peak stays noise. Do **not** invent dens
PASS from latch PASS or dial-39 ratchet slices.

## ASK JON — sample/mixer recipe (tip checklist)

Jon prepares these on the Keep project / card / mixer **before** any next
dens Undo. Tip cannot invent a sample file or mixer fix.

| # | Prepare | Pass look | Fail → |
| --- | --- | --- | --- |
| 1 | **Flex** track 1 (prefer over STATIC) | SRC shows FLEX | stop — do not dens |
| 2 | **Known-audible non-RECORDING1** Flex sample on card **and** assigned in the Keep project (mop269-class family; not `~key gabout` alone) | panel shows sample name; ear hears one-shot | ASK JON card/project |
| 3 | AMP VOL up; mute **off**; DIR forward; RTRG/RTIM **off**; LOOP **OFF** | panel matches | fix panel |
| 4 | Mixer / main / cue so USB capture **MAIN or T1 or HOT** can see energy | live monitor not silent | ASK JON mixer |
| 5 | Temporary **TRIG1 + TRIG16** loud (class A OK for loud-proof only) | both ends fire | fixture Open |
| 6 | Live peak gate under address **OFF** (PLAY or LIVE): peak ≥ ~**0.01** (mop269 ballpark); densS0 ≥ 1/s preferred | peak clears floor | **stop** — dens still parked |
| 7 | Only then run [mop285](dens-loud-proof-protocol-mop285-2026-11-26.md) sparsify → mop281 hard gate → dens A/B/C | dens gates or honest null | dens **not** Proven invent |

### Forbidden as sole loud-proof (stands)

- STATIC-only / `key gabout`-only (mop282/294).
- Skipping Flex peak gate and going straight to FUNC+PLAY clear.
- Treating frames-alive or latch stick as dens PASS.

## dens park / reopen honesty

| State | dens | Next |
| --- | --- | --- |
| Now (after mop302) | **parked** | sample/mixer recipe above |
| Recipe ready + peak ≥ ~0.01 | optional dens Undo (mop285) | USB only; still no invent |
| Peak still noise | stay **parked** | do not dens |

Peer latch-only dial-39 path (mop302) **stands** independently.

## What this tip does **not** claim

- USB re-run, new dens peeks, or dens Proven.
- That mop294 hard-gate FAIL is withdrawn — it **stands**.
- That STATIC/`key gabout` is forever banned — only that it is
  **insufficient alone** after mop282/294.
- That peer ratchet / reverse overall is Proven (mop302 reverse still
  Open).
- Accept / catalog / firmware invent.

## Cross links

- mop302 dial-39 Open: [`usb-dial39-closeout-open-mop302-2026-11-26.md`](usb-dial39-closeout-open-mop302-2026-11-26.md)
- mop294 dens Open (loud-proof FAIL): [`usb-dens-loud-proof-open-mop294-2026-11-26.md`](usb-dens-loud-proof-open-mop294-2026-11-26.md)
- mop285 Undo protocol: [`dens-loud-proof-protocol-mop285-2026-11-26.md`](dens-loud-proof-protocol-mop285-2026-11-26.md)
- mop283 loud-proof tip: [`dens-loud-proof-tip-mop283-2026-11-26.md`](dens-loud-proof-tip-mop283-2026-11-26.md)
- mop282 audible-body FAIL: [`usb-dens-audible-body-open-mop282-2026-11-26.md`](usb-dens-audible-body-open-mop282-2026-11-26.md)
- mop269 loud floor (capture works): [`usb-dens-ab-reopen-open-mop269-2026-11-26.md`](usb-dens-ab-reopen-open-mop269-2026-11-26.md)
- Hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-sample-mixer-recipe-tip-mop-303)
- After mop306 FAIL — mute/MAIN routing tip: [`dens-usb-capture-mute-main-routing-tip-mop307-2026-11-26.md`](dens-usb-capture-mute-main-routing-tip-mop307-2026-11-26.md)
- Concrete unmute recipe (mop309): [`dens-unmute-main-routing-recipe-tip-mop309-2026-11-26.md`](dens-unmute-main-routing-recipe-tip-mop309-2026-11-26.md)
