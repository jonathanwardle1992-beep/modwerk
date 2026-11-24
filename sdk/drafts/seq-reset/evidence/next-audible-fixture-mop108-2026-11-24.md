# Next audible fixture plan — RST Keep-safe Undo (MOP-108, tip-only)

Host tip after #76 / MOP-105 and #73 / MOP-100. **Docs only** — no twin
boot, no Accept, no lifecycle, no `sdk/catalog.json` force-list. Do **not**
invent a WAV / USB peak or playhead-restart delta here. Leave TSPD / TLEN /
TSTR tip siblings alone (queue #2 / #4 / #5).

## Why this note

MOP-72 proved contribute `after_store` → `sr_on_store` installs the
rising-edge path: high byte across THRESH (64) clears that track’s
step/sub-step (`0x800064d0[t]` / `0x800064f0[t]`). Continuous field samples
are not applicable (edge event, not a live knob byte). MOP-84 closed the
honest catalog gate: **rising-edge hook install is not an audible claim**.
MOP-100 places **RST as lever #6** in the ordered Keep-safe Undo audible
queue. This note is the concrete first-audible protocol for that lever —
preflight peeks, fixture steps, WAV compare plan, and Screen Off /
twin-trap notes — ready for a later USB worker.

## Ordered queue context

Shared queue (do not reorder this tip):
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).

Catalog ceiling (still closed):
[`catalog-gate-mop84-2026-11-24.md`](catalog-gate-mop84-2026-11-24.md).

Peer tip style (SWING #1 / SLIC #3):
[`swing-lfo` MOP-103](../../swing-lfo/evidence/next-audible-fixture-mop103-2026-11-24.md) ·
[`slice-num` MOP-105](../../slice-num/evidence/next-audible-fixture-mop105-2026-11-24.md).

## Keep-safe Undo envelope (every RST audible session)

Run **one** lever per twin session. **Prefer tip-matched coexist MWMS**
(nine-draft mop71 set) so SETUP dial can reach PMTR **31** — alone
`seq-reset` dial-maxes at **30** while the record stays at **31**
(same count = 30+N ABI that blocked SWING dest 33;
[`../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md`](../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md);
MOP-63 / MOP-68). Executable after-TSTR sheet:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-6-undo-trial-rst-after-tstr-peeks-mop-131`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-6-undo-trial-rst-after-tstr-peeks-mop-131).
Still exercise **only** the RST destination under PLAY.

1. **Confirm Keep before twin:** Identify base is Keep (not a twin digest),
   inventory **24**, Screen Off + Mute Modes present, nothing missing.
2. RAM `--dev` Undo twin of the tip-matched coexist MWMS (or alone package
   only if dial already reaches 31).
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
Sites match MOP-72 Undo rising-edge install; do not treat them as audible
proof.

| Check | Site / counter | Pass rule |
| --- | --- | --- |
| Keep preflight | Identify + inventory | Keep base; **24**; Screen Off + Mute Modes; nothing missing |
| Contribute index | SETUP PMTR | Coexist hits **31** (`RST` glyph); alone may still dial-max 30 ([MOP-122 why](../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md); MOP-63/68; [MOP-131 trial](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-6-undo-trial-rst-after-tstr-peeks-mop-131)) |
| after_store | `sr_lfo_pmtr.after_store` | non-NULL → `sr_on_store` |
| Words live | `sr_rst_w` / destination halfword | under PLAY, high byte moves through THRESH window |
| Edge memory | `sr_prev[track]` | updates with previous high byte (rising-edge detect) |
| Step clear sites | `0x800064d0[t]` / `0x800064f0[t]` | on rising edge across 64, step/sub-step clear (MOP-72 path) |
| Store ownership | `0x4000d07a` | base `mw_lfo_pmtr_store` only — **no** private `sr_lfo_store` detour |
| Screen Off | warn Jon | twin without Screen Off softs UP+NO until Keep returns (MOP-76) |

If preflight fails, stop — do not compare WAVs or claim playhead restart.

Continuous field samples are **not** a publish gate for RST (edge event).
Optional dbg: base `mw_lfo_dbg` after_store call count advancing under PLAY.

## Candidate fixture (when twin is allowed)

Prefer a **single-track pattern** with a clear early trig grid where a
playhead restart is heard as an abrupt return to step 1 mid-loop vs stock
(no RST) — not a mute gate and not a PROB drop counter.

1. Keep-safe inventory check; tip-matched `seq-reset` package only (or MWMS
   that still leaves RST as the exercised lever).
2. T1 = clear sparse grid (FLEX or STATIC with short non-continuous hits).
   Leave other tracks quiet. Pattern length long enough that a mid-loop
   restart is obvious.
3. LFO SETUP → **PMTR = RST**; WAVE SQR or RND (or HOLD extremes that cross
   64); DEP high enough that the high byte rises through THRESH; TRIG FREE
   or HOLD. Confirm stock tempo / track speed / swing stay untouched.
4. Capture under matched PLAY length / LEVEL / tempo / track speed:
   - USB MAIN (and T1 channels if available)
   - Still frames: SETUP PMTR=RST, WAVE/DEP, optional FUNC+TRACK+YES one-shot
5. Record peak / envelope / onset-timing tables honestly for:
   - **A** stock / DEP≈0 (or PMTR away from RST) — playhead runs full loop
   - **B** high DEP / rising-edge RST active — mid-loop restart heard
6. A null or near-null audible delta is a **valid** result — write it; do
   not invent movement. Rising-edge hook install already proven in MOP-72
   does not substitute.
7. Undo → `[]`. Leave unit for Keep restore (power-cycle if twin softed
   Screen Off).

### WAV compare plan (honest)

| Pair | Intent | Claim rule |
| --- | --- | --- |
| A vs B (same grid, matched length) | Hear / measure abrupt return to step-1 colour when RST edge fires | Only after preflight peeks pass |
| Module twin vs stock (no seq-reset) | Same pattern; confirm module path, not transport PLAY alone | Separate Undo sessions; never Accept |
| Peak-only MAIN | Useful sanity, **not** enough alone | Playhead-restart colour must be stated honestly; null peaks OK |
| One-shot FUNC+TRACK+YES | Optional panel check | Separate from LFO rising-edge claim; never Accept |

Do **not** relabel PROB drop counters, PHAS bias counters, SWING groove
lag, SLIC slice addressing, or MOP-72 after_store install alone as audible
RST energy.

## What does **not** count

- `sr_on_store` / rising-edge hook install alone (already MOP-72).
- Emulator-only playhead restart.
- Catalog pin / elemod / Accept / lifecycle.
- Forcing `sdk/catalog.json` (MOP-84 still closed).
- Writing TSPD / TLEN / TSTR tip siblings in this pass.

## Cross links

- Queue: MOP-100 audible USB queue (RST lever #6)
- Catalog ceiling: `catalog-gate-mop84-2026-11-24.md`
- Publish Undo: `usb-publish-mop72-2026-11-24.md`
- Soft UP+NO: MOP-76 / `docs/OCTATRACK_HARDWARE_TRAPS.md`
- Peer fixture style: `swing-lfo` MOP-103 / `slice-num` MOP-105
