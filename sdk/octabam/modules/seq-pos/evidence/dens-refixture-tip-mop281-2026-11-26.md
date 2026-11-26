# SPOS dens re-fixture tip after mop271 silence null (MOP-281)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-281**.
After [mop271](usb-dens-asymmetric-open-mop271-2026-11-26.md) Keep-safe
Undo dens with the [mop270](dens-ab-fixture-tip-mop270-2026-11-26.md)
asymmetric TRIG1-only recipe left dens A/B/C **Open/null** (0/0/0) and
stamped **latch-only**. Catalog already **PINNED**. **No USB. No Accept.
No dens PASS invent.** dens playhead motion remains **not** Proven.

## Verdict

| Question | Answer |
| --- | --- |
| Why mop271 dens was 0/0/0? | **Fixture class B — total silence / false empty-end**, not a remapper miss and not the mop258/269 loud-floor null |
| Was mop271 empty-end “ok” honest? | **No** — densS0=densS15=0 and peaks ~noise; TRIG1 body never audible |
| Can dens isolate remapper today? | **Not yet** — latch-only stamp stands; optional dens reopen needs a new audible-body fixture |
| Next separable dens idea? | **Audible-body asymmetric** — hard-gate densS0 / peakS0 above floor **before** empty-end; keep TRIG1-only silent end |
| dens Proven / Accept / catalog | **No** / **none** / already PINNED |

## Two dens-null classes (do not conflate)

| Class | Sessions | Signature | Meaning |
| --- | --- | --- | --- |
| **A — loud non-separating** | mop258 / mop269 | densA≈densB≈densC ≈ **5.5/s**; WAVs peak ~0.05–0.19 | Pattern / onset floor; both ends loud or LEVEL mute failed to sparsify |
| **B — total silence / false empty-end** | **mop271** | densA=B=C=**0**; all dens WAVs peak ≈ noise (~3e-5 hot / 0 main+t1) | TRIG1 body missing or capture dead; empty-end preflight accepted both-silent as “ok” |

mop270 correctly diagnosed class A and proposed asymmetric silent-end.
mop271 **consumed** that recipe but landed in class B: FUNC+PLAY clear →
TRIG1-only left **no audible onset** on S0 or S15, yet the preflight
still marked empty-end **ok** because `nearSilent` / densMuchLess held
when **both** densS0 and densS15 were 0. That is **not** verified empty
with a working loud end — it is a **false empty-end**.

UI latch remained **PASS** in the same session (STOPPED `sp_ui_shown`
0 then 15). Remapper stays Proven on latch/toast + arm/words. dens still
cannot isolate — and mop271 did **not** prove a remapper audio miss.

Do **not** treat mop271 0/0/0 as dens PASS. Do **not** re-run mop258-class
TRIG1+TRIG16 loud. Do **not** re-run mop270/271 without the audible-body
hard gate below.

## Why mop271 silence is fixture engineering

Observed on store media `media/mop271-spos-dens-fixture-usb/` (and
evidence [`usb-dens-asymmetric-open-mop271-2026-11-26.md`](usb-dens-asymmetric-open-mop271-2026-11-26.md)):

1. Preflight densS0=densS15=**0**, peakS0≈peakS15≈3.6e-7 — both ends floor.
2. PLAY dens A/B/C WAVs: main and T1 peak **0**; hot peak ~3e-5 — onset
   dens **0** on every leg.
3. Contrast mop269 dens WAVs (same twin family): hot peak ~0.19, T1 ~0.05,
   dens ~4–10/s — audio **was** present under the older both-ends fixture.
4. PLAY dens peeks also showed `sp_len` growth (lenT1 **32/33**; expected
   step 32 under toast 127) — mop268 length-learn trap. Stick gate used
   STOPPED len=16; dens PLAY did not re-pin length.

Likely engineering gaps (tip hypotheses — **not** USB claims):

- FUNC+PLAY clear wiped trigs **and** left TRIG1 without a loud one-shot
  body (empty Flex / LEVEL / mute / wrong track).
- Capture bus / threshold saw only noise while latch peeks still worked.
- `sp_len` grew during PLAY dens so toast 127 no longer maps to step 15.

Any of these make dens A/B/C null **without** saying the remapper failed.

## Next dens fixture ideas (tip — isolate remapper without inventing PASS)

Goal unchanged: onset dens must diverge when address parks **0 vs 15**.
Latch-only remains the honest ratchet gate until a future USB actually
separates dens — this tip only hardens the **fixture**, it does **not**
claim dens Proven.

### Preferred: audible-body asymmetric (mop270 + hard gate)

Same grid intent as mop270 (TRIG1 only; steps 2–16 empty), plus:

| Step | Gate | Fail → |
| --- | --- | --- |
| 0 | Restore / confirm a **short one-shot** on TRIG1 (mop269-class audible body: peak clearly above noise on T1 or hot) | **Open (fixture)** — stop; do not dens |
| 1 | **Audible-body preflight** under address OFF: densS0 ≥ floor **and** peakS0 ≫ noise (tip: densS0 ≥ 1/s **or** peakS0 ≥ ~0.01 on the judged bus) | **Open (fixture)** — false empty-end forbidden |
| 2 | **Empty-end preflight**: densS15 ≪ densS0 (or densS15≈0 **only if** densS0 passed step 1) | **Open (fixture)** |
| 3 | STOPPED `sp_ui_shown` stick 0 then 15 @ **len=16** (already PASS mop268/271) | Open (infra) if latch fails |
| 4 | PLAY dens A/B/C with **len pinned**: re-toast / re-peek `sp_len=16` after any PLAY so dest 127 → step **15**, not 32 | Open (fixture) if len drifts |
| 5 | densB ≥ 3× densA **and** densB ≥ 3× densC (or densC near silent) | dens Proven only if **all** dens gates pass |

Reject mop271-class “empty-end ok” when densS0=0.

### Alternate fixtures (only after audible-body works)

| Idea | Intent | Caution |
| --- | --- | --- |
| **Mirror TRIG16-only** | Loud end at step 15; silent at 0 — densC dense, densB silent | Same audible-body + empty-end hard gates; do not invent PASS |
| **One-shot click / short decay** | Sharper onsets than long Flex tails | Still need empty silent end |
| **Bus choose** | Prefer the bus that carried mop269 energy (T1/hot) | Silence on main alone ≠ remapper miss |
| **len-pin dens** | STOP → toast → PLAY dens with `sp_len` rechecked =16 | Required companion to any dens reopen |

Jump-colour / SAMPLE-STRT colour paths stay **Unproven/waived** (mop243) —
do **not** reopen them as dens substitutes.

## Outcome classes (honest)

| Result | Write as | Next |
| --- | --- | --- |
| Audible-body preflight fails | **Open (fixture)** | Re-engineer TRIG1 body; dens reopen not owed |
| Empty-end fails with loud S0 | **Open (fixture)** | Clear steps 2–16 for real; not remapper |
| dens gates pass | dens playhead **Proven** (USB claim only) | Optional dens gate for ratchet; still no invent |
| Audible+empty verified + dens still null | **Open → dens cannot isolate** (reconfirm) | Latch-only **stands** (already stamped mop271) |
| Toast / `sp_ui_shown` fail | **Open (infra)** | Fix latch first |

## What this tip does **not** claim

- dens playhead Proven (mop271 0/0/0 stands; no PASS invent).
- That mop271 latch-only stamp is withdrawn — it **stays**.
- That peer TEMPO/TSPD → SPOS ratchet tip ([mop278](peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md)) needs dens PASS.
- Any firmware / Accept / catalog invent.
- Stock PLAYHEAD / `0x800065b5` stick as a dens metric.

## Cross links

- mop271 dens USB Open → latch-only: [`usb-dens-asymmetric-open-mop271-2026-11-26.md`](usb-dens-asymmetric-open-mop271-2026-11-26.md)
- mop270 asymmetric recipe: [`dens-ab-fixture-tip-mop270-2026-11-26.md`](dens-ab-fixture-tip-mop270-2026-11-26.md)
- mop269 loud-floor null: [`usb-dens-ab-reopen-open-mop269-2026-11-26.md`](usb-dens-ab-reopen-open-mop269-2026-11-26.md)
- mop268 latch PASS / len trap: [`usb-ui-shown-peeks-pass-mop268-2026-11-26.md`](usb-ui-shown-peeks-pass-mop268-2026-11-26.md)
- Peer latch-only ratchet tip: [`peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md`](peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md)
- Hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-refixture-tip-mop-281)
- After mop282 hard-gate FAIL: [`dens-loud-proof-tip-mop283-2026-11-26.md`](dens-loud-proof-tip-mop283-2026-11-26.md)
