# SPOS dens loud-proof Keep-safe Undo protocol (MOP-285)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-285**.
Operational Undo protocol that **consumes**
[mop283](dens-loud-proof-tip-mop283-2026-11-26.md) loud-proof → sparsify
recipe after [mop284](publishability-gates-hub-mop284-2026-11-26.md) hub
sync. Catalog already **PINNED**. **No USB this tip. No Accept. No dens
PASS invent.** Latch-only stamp **stands**. dens playhead remains **not**
Proven until a future USB actually clears dens gates.

## Verdict

| Question | Answer |
| --- | --- |
| What lands? | Keep-safe Undo dens **protocol sheet** for next unit session |
| Fixture recipe? | mop283 loud-proof → sparsify (+ mop281 hard gate) — **consumed here** |
| dens Proven / Accept? | **No** / **none** |
| Latch-only / peer tip dig? | **Stand** (mop271/278/284) |
| Jon decision? | ASK JON if loud-proof peak fails (sample/mixer) or twin still on RAM needs PC |

## Preconditions (before any dens)

1. tip24 Keep present (Mute Modes + Screen Off). If twin still on RAM
   after a prior dig: **ASK JON power-cycle** first (mop282 leave pattern).
2. Keep-safe **Undo only** — never Accept / `device lifecycle`.
3. Tip-matched dual inventory (Play Modes + Seq Pos) mid-trial.
4. Resolve `sp_ui_shown` via `wordsPtr-0x28` (mop268).
5. Prefer Flex track 1 with a **known-audible non-RECORDING1** sample
   (mop269 family). Do **not** rely on STATIC/`key gabout` alone (mop282).

## Protocol (Keep-safe Undo dens)

| # | Step | Pass | Fail → |
| --- | --- | --- | --- |
| A | RAM-boot tip twin; stage dual; dial SPOS; park PMTR away | tip wire + inventory dual | Open (infra); Undo; ASK JON PC |
| B | **Loud-proof body:** Flex T1; sample assigned; AMP VOL up; mute off; DIR forward; **TRIG1 + TRIG16** loud (temp class A OK) | panel shows sample + trigs | Open (fixture); do not dens |
| C | **Live peak gate** address OFF (PLAY or LIVE): dens-judged host pairs (MAIN/T1/HOT per dig `hostBusMap`, mop306/314) peak ≥ ~**0.01**; densS0 ≥ 1/s preferred | peak/dens clear floor | **Open (fixture)** — **ASK JON** sample/mixer/**host USB capture** ([mop314](dens-host-usb-capture-path-tip-mop314-2026-11-26.md)); stop |
| D | Sparsify: FUNC+PLAY clear steps **2–16**; keep TRIG1; RTRG/RTIM off; LOOP OFF | TRIG1 remains; 2–16 empty | Open (fixture); re-loud-proof |
| E | Pin `sp_len=16` STOPPED (toast / peek); optional `sp_ui_shown` stick 0 then 15 | len=16; latch optional PASS | Open (infra) if latch fails |
| F | **Audible-body hard gate** (mop281): densS0 + peakS0 above floor under OFF and remapped S0 | densS0/peakS0 pass | Open (fixture) — false empty-end **forbidden** |
| G | Empty-end: densS15 ≪ densS0 (or densS15≈0 **only if** F passed) | empty verified | Open (fixture) |
| H | PLAY dens A/B/C with **len re-pinned** =16 after any PLAY | densB ≥ 3× densA **and** densB ≥ 3× densC | dens Open / cannot isolate — latch-only **stands** |
| I | Undo → inventory `[]`. Twin leave note. **ASK JON PC** | leave clean | — |

### dens numbers honesty

| Result | Write densA/B/C | dens Proven? |
| --- | --- | --- |
| Stopped before dens (hard gate / loud-proof fail) | **null / null / null** | **No** |
| dens run but gates fail | measured (may be 0/0/0) | **No** — not invent PASS |
| dens gates pass | measured | **Yes** (USB claim only) |

Never invent dens PASS from latch PASS. Never invent 0/0/0 dens-null as
PASS after a false empty-end (mop271/281/282).

### Wrong metrics (ignore as dens PASS)

- Stock PLAYHEAD / `0x800065b5` unique
- STOPPED `sp_ui_shown` stick alone
- Frames advancing with peak ≈ noise

## Leave / ASK JON

- Always Undo `[]` before leave.
- Twin on RAM → **ASK JON power-cycle**.
- Loud-proof peak fail after Flex+AMP → **ASK JON** (sample on
  card/project, mixer/main, USB capture bus). Tip cannot invent those.
  Concrete checklist:
  [`dens-sample-mixer-recipe-tip-mop303-2026-11-26.md`](dens-sample-mixer-recipe-tip-mop303-2026-11-26.md)
  (after mop294 FAIL + mop302 dens park).
- dens Proven only if H passes — still no Accept invent.

## What this tip does **not** claim

- That dens USB already ran or dens is Proven.
- That mop283 recipe is withdrawn — this **consumes** it into protocol.
- That peer ratchet USB is owed in the same dens session.
- Accept / catalog / firmware invent.

## Cross links

- Recipe tip: [`dens-loud-proof-tip-mop283-2026-11-26.md`](dens-loud-proof-tip-mop283-2026-11-26.md)
- Hub: [`publishability-gates-hub-mop284-2026-11-26.md`](publishability-gates-hub-mop284-2026-11-26.md)
- mop282 USB Open: [`usb-dens-audible-body-open-mop282-2026-11-26.md`](usb-dens-audible-body-open-mop282-2026-11-26.md)
- mop281 hard gate: [`dens-refixture-tip-mop281-2026-11-26.md`](dens-refixture-tip-mop281-2026-11-26.md)
- Latch PASS: [`usb-ui-shown-peeks-pass-mop268-2026-11-26.md`](usb-ui-shown-peeks-pass-mop268-2026-11-26.md)
- Docs hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-loud-proof-undo-protocol-mop-285)
- Peer ratchet Undo (separate): [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
- Resume order: [`usb-resume-order-tip-mop287-2026-11-26.md`](usb-resume-order-tip-mop287-2026-11-26.md)
- Sample/mixer recipe tip: [`dens-sample-mixer-recipe-tip-mop303-2026-11-26.md`](dens-sample-mixer-recipe-tip-mop303-2026-11-26.md)
- Mute/MAIN routing tip (after mop306): [`dens-usb-capture-mute-main-routing-tip-mop307-2026-11-26.md`](dens-usb-capture-mute-main-routing-tip-mop307-2026-11-26.md)
- Concrete unmute recipe (after mop307): [`dens-unmute-main-routing-recipe-tip-mop309-2026-11-26.md`](dens-unmute-main-routing-recipe-tip-mop309-2026-11-26.md)
