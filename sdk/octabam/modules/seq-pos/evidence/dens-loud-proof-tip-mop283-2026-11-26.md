# SPOS dens loud-proof → sparsify tip after mop282 hard-gate FAIL (MOP-283)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-283**
(AFK tip window after [mop282](usb-dens-audible-body-open-mop282-2026-11-26.md)).
After mop281’s audible-body asymmetric recipe was **consumed** and the
hard gate **failed** (densS0=0; peak ≈ noise), dens A/B/C stayed
**null/null/null** (skipped). Latch `sp_ui_shown` stick **PASS** same
session. Catalog already **PINNED**. **No USB. No Accept. No dens PASS
invent.** dens playhead motion remains **not** Proven. Latch-only stamp
**stands**.

## Verdict

| Question | Answer |
| --- | --- |
| Why mop282 dens stayed null? | **Class B persisted** — audible-body hard gate correctly blocked dens; TRIG1 body / capture never cleared the peak floor |
| Did STATIC/`key gabout` + FLEX+AMP fix it? | **No** — follow-up probes still ~noise on MAIN/T1/HOT while frames advanced |
| Remapper miss? | **No** — STOPPED `sp_ui_shown` stick 0 then 15 **PASS** same session |
| Next dens fixture? | **Loud-proof then sparsify** — restore mop269-class loud Flex body **and pass a live peak gate** before any FUNC+PLAY clear; only then TRIG1-only + mop281 hard gate |
| dens Proven / Accept | **No** / **none** |

## What mop282 proved (honest)

1. mop281 hard-gate **worked** — refused mop271-class false empty-end
   (densS0=0 never became dens 0/0/0 invent).
2. STATIC oneshot (`key gabout`) + FUNC+PLAY clear + TRIG1-only did
   **not** yield an audible body on twin `cdfb0c27…`.
3. Same-session FLEX sample assign + AMP VOL follow-ups still peaked ≈
   noise (store `media/mop282-spos-audible-dens-usb/` probes; allMax
   ~6e-5). Capture path alive (`frames` advancing) — body/project/mixer
   class, not a dead USB capture.
4. Latch-only + peer TEMPO/TSPD ratchet tip dig ([mop278](peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md))
   still do **not** need dens PASS.

Do **not** re-run mop281 STATIC-first without the loud-proof gate below.
Do **not** invent dens PASS from latch PASS.

## Two dens-null classes (unchanged)

| Class | Sessions | Signature | Meaning |
| --- | --- | --- | --- |
| **A — loud non-separating** | mop258 / mop269 | dens ≈ **5.5/s**; WAV peak ~0.05–0.19 | Both ends loud / LEVEL mute failed |
| **B — total silence / false empty-end** | mop271 / **mop282** | densS0=0; peak ≈ noise | Body missing or capture dead; hard-gate must stop dens |

mop282 is class B **after** the hard gate existed — fixture engineering
still failed to produce a mop269-class loud TRIG1 body before sparsify.

## Next dens fixture (loud-proof → sparsify)

Goal unchanged: onset dens must diverge when address parks **0 vs 15**.
Latch-only remains the honest ratchet gate until a future USB separates
dens. This tip only hardens body/capture sequencing.

### Preferred protocol (Keep-safe Undo only — tip recipe)

| Step | Gate | Fail → |
| --- | --- | --- |
| 0 | Twin tip-matched; inventory dual; STOPPED toast/`sp_ui_shown` bind available | Open (infra) |
| 1 | **Loud-proof body:** Flex track 1, **non-RECORDING1** sample assigned (mop269-class family), AMP VOL up, mute off, DIR forward; place **TRIG1 + TRIG16** loud (temporary class A OK) | **Open (fixture)** — stop; do not clear; do not dens |
| 2 | **Live peak gate** under address OFF (PLAY or LIVE trig): peak on T1 **or** hot ≥ ~**0.01** (mop269 ballpark); densS0 ≥ 1/s preferred | **Open (fixture)** — ASK JON if project/sample/mixer cannot go loud; do not invent |
| 3 | **Only then sparsify:** FUNC+PLAY clear steps **2–16**; keep TRIG1; RTRG/RTIM off; LOOP OFF; pin `sp_len=16` | Open (fixture) if clear wipes TRIG1 body |
| 4 | **Audible-body hard gate** (mop281): densS0 ≥ floor **and** peakS0 ≫ noise before empty-end | Open (fixture) — false empty-end forbidden |
| 5 | Empty-end: densS15 ≪ densS0 (or densS15≈0 **only if** step 4 passed) | Open (fixture) |
| 6 | Optional STOPPED `sp_ui_shown` stick 0 then 15 @ len=16 | Open (infra) if latch fails |
| 7 | PLAY dens A/B/C with **len pinned** =16; densB ≥ 3× densA **and** densB ≥ 3× densC | dens Proven **only** if all dens gates pass — never invent |

Reject STATIC-only / `key gabout`-only as the sole loud-proof (mop282).
Prefer Flex + known audible sample over STATIC for USB dens body.

### Why loud-proof first

mop281 assumed “restore a short one-shot” then hard-gate. mop282
restored STATIC then cleared **before** any peak ≥ mop269 floor, so the
hard gate correctly failed forever. Class A temporary loud ends are
**allowed** as a body/capture proof; sparsify only after that proof.

### When to ASK JON (decision — stop tip USB)

If step 2 live peak gate fails after Flex assign + AMP VOL + mute-off on
the Keep project: **ASK JON** — confirm loud Flex sample on card/project,
mixer/main levels, and USB capture bus. Tip cannot invent a sample or
mixer fix. dens reopen not owed until loud-proof passes.

## Outcome classes (honest)

| Result | Write as | Next |
| --- | --- | --- |
| Loud-proof peak gate fails | **Open (fixture)** | ASK JON sample/mixer; dens reopen not owed |
| Loud-proof OK; hard gate fails after sparsify | **Open (fixture)** | Clear wiped body; re-prove loud then clear carefully |
| Hard gate + empty-end OK; dens still null | **Open → dens cannot isolate** | Latch-only **stands** |
| dens gates pass | dens playhead **Proven** (USB only) | Optional dens gate for ratchet; still no invent |
| Latch / toast fail | **Open (infra)** | Fix latch first |

## What this tip does **not** claim

- dens playhead Proven (mop282 null/null/null stands; no PASS invent).
- That mop271 latch-only stamp is withdrawn — it **stays**.
- That peer TEMPO/TSPD → SPOS ratchet tip needs dens PASS.
- That STATIC/`key gabout` is forbidden forever — only that it is
  **insufficient alone** after mop282.
- Any firmware / Accept / catalog invent.
- Stock PLAYHEAD / `0x800065b5` stick as a dens metric.

## Cross links

- mop282 USB Open (hard-gate FAIL): [`usb-dens-audible-body-open-mop282-2026-11-26.md`](usb-dens-audible-body-open-mop282-2026-11-26.md)
- mop281 audible-body tip (consumed): [`dens-refixture-tip-mop281-2026-11-26.md`](dens-refixture-tip-mop281-2026-11-26.md)
- mop271 silence null → latch-only: [`usb-dens-asymmetric-open-mop271-2026-11-26.md`](usb-dens-asymmetric-open-mop271-2026-11-26.md)
- mop270 asymmetric recipe: [`dens-ab-fixture-tip-mop270-2026-11-26.md`](dens-ab-fixture-tip-mop270-2026-11-26.md)
- mop269 loud-floor null (audible body existed): [`usb-dens-ab-reopen-open-mop269-2026-11-26.md`](usb-dens-ab-reopen-open-mop269-2026-11-26.md)
- Peer latch-only ratchet tip: [`peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md`](peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md)
- Hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-loud-proof-tip-mop-283)
- Publishability hub: [`publishability-gates-hub-mop284-2026-11-26.md`](publishability-gates-hub-mop284-2026-11-26.md)
- Undo protocol (consumes this tip): [`dens-loud-proof-protocol-mop285-2026-11-26.md`](dens-loud-proof-protocol-mop285-2026-11-26.md)
- Sample/mixer recipe after loud-proof FAIL: [`dens-sample-mixer-recipe-tip-mop303-2026-11-26.md`](dens-sample-mixer-recipe-tip-mop303-2026-11-26.md)
