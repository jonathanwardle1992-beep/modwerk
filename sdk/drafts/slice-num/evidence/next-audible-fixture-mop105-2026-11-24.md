# Next audible fixture plan — SLIC Keep-safe Undo (MOP-105, tip-only)

Host tip after #74 / MOP-103 and #73 / MOP-100. **Docs only** — no twin
boot, no Accept, no lifecycle, no `sdk/catalog.json` force-list. Do **not**
invent a WAV / USB peak or slice-address delta here. Leave mop102 remapper
impl, mop98 twin, and mop104 TSPD alone (siblings).

## Why this note

MOP-72 proved contribute `after_store` → `sn_on_store` publishes the high
byte into live SRC SETUP SLIC (`0x80000830 + 72·t + 1`; track-0 peeks at
`0x80000831`, unique samples
`0,3,8,17,22,31,36,45,50,59,63` under PLAY). MOP-84 closed the honest
catalog gate: **live-byte publish is not an audible claim**. MOP-100 places
**SLIC as lever #3** in the ordered Keep-safe Undo audible queue. This note
is the concrete first-audible protocol for that lever — preflight peeks,
fixture steps, WAV compare plan, and Screen Off / twin-trap notes — ready
for a later USB worker.

## Ordered queue context

Shared queue (do not reorder this tip):
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).

Catalog ceiling (still closed):
[`catalog-gate-mop84-2026-11-24.md`](catalog-gate-mop84-2026-11-24.md).

Peer tip style (SWING lever #1):
[`swing-lfo` MOP-103 fixture](../../swing-lfo/evidence/next-audible-fixture-mop103-2026-11-24.md).

## Keep-safe Undo envelope (every SLIC audible session)

Run **one** lever per twin session. **Prefer tip-matched coexist MWMS**
(nine-draft mop71 set) so SETUP dial can reach PMTR **32** — alone
`slice-num` dial-maxes at **30** while the record stays at **32**
(same count = 30+N ABI that blocked SWING dest 33 / TSPD dest 34;
[`../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md`](../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md);
MOP-68). Coexist peeks cheat (after Jon PC):
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-3-slic-coexist-peeks-cheat-mop-141`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-3-slic-coexist-peeks-cheat-mop-141).
Executable after-TSPD sheet:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-3-undo-trial-slic-after-tspd-tip-mop-128`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-3-undo-trial-slic-after-tspd-tip-mop-128).
Still exercise **only** the SLIC destination under PLAY.

1. **Confirm Keep before twin:** Identify base is Keep (not a twin digest),
   inventory **24**, Screen Off + Mute Modes present, nothing missing.
2. RAM `--dev` Undo twin of the tip-matched coexist MWMS (or alone package
   only if dial already reaches 32).
3. **Never** Accept / lifecycle / `device lifecycle` on the twin
   (accidental Accept wiped Keep — MOP-67, MOP-74).
4. Complete peeks + captures (below), then Undo → inventory `[]`.
5. **ASK JON power-cycle** before the next twin **or** before judging Keep
   soft — restore tip24 Screen Off / Mute Modes first.

**Twin trap (MOP-76):** a RAM twin without Screen Off makes `UP+NO` look
soft until Keep returns. Soft chord on twin is expected residue, not a
Keep / Mute Modes clash. See
[`docs/OCTATRACK_HARDWARE_TRAPS.md`](../../../../docs/OCTATRACK_HARDWARE_TRAPS.md).

## Preflight peeks (must pass before any energy claim)

On tip-matched private package, RAM `--dev` Undo twin (never lifecycle).
Sites match MOP-72 Undo publish; do not treat them as audible proof.

| Check | Site / counter | Pass rule |
| --- | --- | --- |
| Keep preflight | Identify + inventory | Keep base; **24**; Screen Off + Mute Modes; nothing missing |
| Contribute index | SETUP PMTR | Coexist hits **32** (`SLIC` glyph); alone may still dial-max 30 ([MOP-122 why](../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md); MOP-68; [MOP-141 peeks](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-3-slic-coexist-peeks-cheat-mop-141); [MOP-128 trial](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-3-undo-trial-slic-after-tspd-tip-mop-128)) |
| after_store | `sn_lfo_pmtr.after_store` | non-NULL → `sn_on_store` |
| Words live | `sn_slic_w` / `wordsPtr` | under PLAY, unique halfword samples move (MOP-72: 11) |
| Live SRC SETUP SLIC | `0x80000830 + 72·t + 1` (T0 `0x80000831`) | under PLAY, unique samples in **0..63** (MOP-72: `0,3,8,17,22,31,36,45,50,59,63`) |
| Dirty marks | `sn_dirty[track]` | non-zero while LFO drives that track’s SLIC word |
| Store ownership | `0x4000d07a` | base `mw_lfo_pmtr_store` only — **no** private dest-store detour |
| Screen Off | warn Jon | twin without Screen Off softs UP+NO until Keep returns (MOP-76) |

If preflight fails, stop — do not compare WAVs or claim slice addressing.

Optional dbg (twin-diagnostic only, not a publish gate): base
`mw_lfo_dbg` after_store call count advancing under PLAY (MOP-72 saw
~14.9k after SLIC alone).

## Candidate fixture (when twin is allowed)

Prefer a **multi-slice Flex / Static** sample where changing SLIC is heard
as a different slice onset / body vs a stock / low-DEP reference — not a
mute gate and not a PROB drop counter.

1. Keep-safe inventory check; tip-matched `slice-num` package only (or MWMS
   that still leaves SLIC as the exercised lever).
2. T1 = Flex or Static with **several clearly distinct slices** (short
   non-continuous slices if RECORDING1 densifies like PROB mop75–85). Set a
   **stock** SRC SETUP → SLIC base that is already audible when DEP=0
   (e.g. mid-grid slice), so the menu remains the reference.
3. LFO SETUP → **PMTR = SLIC**; WAVE TRI or SQR; DEP low vs high (or HOLD
   extremes); TRIG FREE or HOLD. Leave other tracks quiet.
4. Capture under matched PLAY length / LEVEL / tempo / track speed:
   - USB MAIN (and T1 channels if available)
   - Still frames: SETUP PMTR=SLIC, SRC SETUP → SLIC, WAVE/DEP
5. Record peak / envelope / onset tables honestly for:
   - **A** stock / DEP≈0 (or PMTR away from SLIC)
   - **B** high DEP / extreme SLIC window across slices
6. A null or near-null audible delta is a **valid** result — write it; do
   not invent movement. Live-byte peeks already proven in MOP-72 do not
   substitute.
7. Undo → `[]`. Leave unit for Keep restore (power-cycle if twin softed
   Screen Off).

### WAV compare plan (honest)

| Pair | Intent | Claim rule |
| --- | --- | --- |
| A vs B (same multi-slice sample, matched length) | Hear / measure which slice plays when SLIC LFO depth moves | Only after preflight peeks pass |
| Module twin vs stock (no slice-num) | Same pattern + panel SLIC; confirm module path, not menu alone | Separate Undo sessions; never Accept |
| Peak-only MAIN | Useful sanity, **not** enough alone | Slice-address colour must be stated honestly; null peaks OK |

Do **not** relabel PROB drop counters, PHAS bias counters, SWING groove
lag, or MOP-72 live SLIC byte samples as audible slice addressing.

## What does **not** count

- Live SRC SETUP SLIC / `sn_slic_w` publish alone (already MOP-72).
- Emulator-only slice playback.
- Catalog pin / elemod / Accept / lifecycle.
- Forcing `sdk/catalog.json` (MOP-84 still closed).
- Implementing mop102 remapper, running mop98 twin, or writing mop104 TSPD
  tip in this pass.

## Cross links

- Queue: MOP-100 audible USB queue (SLIC lever #3)
- Coexist peeks cheat: MOP-141 (hub; dest **32** after Jon PC)
- Nine-lever peeks index: MOP-117 row #3
- Executable trial: MOP-128
- Catalog ceiling: `catalog-gate-mop84-2026-11-24.md`
- Publish Undo: `usb-publish-mop72-2026-11-24.md`
- Soft UP+NO: MOP-76 / `docs/OCTATRACK_HARDWARE_TRAPS.md`
- Peer fixture style: `swing-lfo` MOP-103 next-audible plan
