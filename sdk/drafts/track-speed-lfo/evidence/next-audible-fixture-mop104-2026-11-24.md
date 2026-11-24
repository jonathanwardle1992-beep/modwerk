# Next audible fixture plan — TSPD Keep-safe Undo (MOP-104, tip-only)

Host tip after #74 / MOP-103 and #73 / MOP-100. **Docs only** — no twin
boot, no Accept, no lifecycle, no `sdk/catalog.json` force-list. Do
**not** invent a WAV / USB peak or rate delta here. Leave mop102 remapper
impl and mop98 twin alone.

## Why this note

MOP-71 proved contribute `after_store` → `ts_on_store` publishes the high
byte into pattern track scale (`tr+0x51`, samples `0,1,2,3` under PLAY).
MOP-84 closed the honest catalog gate: **scale-byte publish is not an
audible claim**. MOP-100 places **TSPD as lever #2** in the ordered
Keep-safe Undo audible queue (after SWING). This note is the concrete
first-audible protocol for that lever — preflight peeks, fixture steps,
WAV compare plan, and Screen Off / twin-trap notes — ready for a later
USB worker. Mirror of the MOP-103 SWING fixture tip.

## Ordered queue context

Shared queue (do not reorder this tip):
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).

Catalog ceiling (still closed):
[`catalog-gate-mop84-2026-11-24.md`](catalog-gate-mop84-2026-11-24.md).

Peer lever #1 protocol (do not run in the same twin session):
[`../../swing-lfo/evidence/next-audible-fixture-mop103-2026-11-24.md`](../../swing-lfo/evidence/next-audible-fixture-mop103-2026-11-24.md).

## Keep-safe Undo envelope (every TSPD audible session)

Run **one** lever per twin session. **Prefer tip-matched coexist MWMS**
(nine-draft mop71 set) so SETUP dial can reach PMTR **34** — alone
`track-speed-lfo` dial-maxes at **30** while the record stays at **34**
(same count = 30+N ABI that blocked SWING dest 33;
[`../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md`](../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md);
MOP-67 / MOP-69). Executable after-SWING sheet:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-2-undo-trial-tspd-after-swing-peeks-mop-126`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-2-undo-trial-tspd-after-swing-peeks-mop-126).
Still exercise **only** the TSPD destination under PLAY.

1. **Confirm Keep before twin:** Identify base is Keep (not a twin digest),
   inventory **24**, Screen Off + Mute Modes present, nothing missing.
2. RAM `--dev` Undo twin of the tip-matched coexist MWMS (or alone package
   only if dial already reaches 34).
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
Sites match MOP-71 Undo publish; do not treat them as audible proof.

| Check | Site / counter | Pass rule |
| --- | --- | --- |
| Keep preflight | Identify + inventory | Keep base; **24**; Screen Off + Mute Modes; nothing missing |
| Contribute index | SETUP PMTR | Coexist hits **34** (`TSPD` glyph); alone may still dial-max 30 ([MOP-122 why](../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md); MOP-67/69; [MOP-126 trial](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-2-undo-trial-tspd-after-swing-peeks-mop-126)) |
| after_store | `ts_lfo_pmtr.after_store` | non-NULL → `ts_on_store` |
| Words live | `ts_spd_w` / `wordsPtr` | under PLAY, unique halfword samples move (MOP-71: 10+) |
| Publish byte | pattern track `tr+0x51` | under PLAY, unique samples in **0..6** (MOP-71: `0,1,2,3`) |
| Dirty marks | `ts_dirty[track]` | non-zero while LFO drives that track’s TSPD word |
| Store ownership | `0x4000d07a` | base `mw_lfo_pmtr_store` only — **no** private `ts_lfo_store` detour |
| Screen Off | warn Jon | twin without Screen Off softs UP+NO until Keep returns (MOP-76) |

If preflight fails, stop — do not compare WAVs or claim rate.

Optional dbg (twin-diagnostic only, not a publish gate): base
`mw_lfo_dbg` after_store call count advancing under PLAY (MOP-71 saw
~26k after tspd pass).

## Candidate fixture (when twin is allowed)

Prefer **SCALE → PER TRACK** where TSPD moves audible playback rate vs a
stock / low-DEP reference — not a mute gate, not a swing groove lag, and
not a PROB drop counter. Under NORMAL, pattern scale still wins until the
musician switches (documented limit).

1. Keep-safe inventory check; tip-matched `track-speed-lfo` package only
   (or MWMS that still leaves TSPD as the exercised lever).
2. T1 = clear grid (FLEX or STATIC with a short non-continuous sample if
   RECORDING1 densifies like PROB mop75–85). Set **SCALE → PER TRACK** and
   a stock T1 scale base that is already audible when DEP=0 (e.g. mid
   1X / 2X), so the menu remains the reference. Leave other tracks quiet
   or at distinct bases if proving isolation.
3. LFO SETUP → **PMTR = TSPD**; WAVE TRI or SQR; DEP low vs high (or HOLD
   extremes); TRIG FREE or HOLD.
4. Capture under matched PLAY length / LEVEL / tempo / swing:
   - USB MAIN (and T1 channels if available)
   - Still frames: SETUP PMTR=TSPD, SCALE PER TRACK, WAVE/DEP
5. Record peak / envelope / rate-timing tables honestly for:
   - **A** stock / DEP≈0 (or PMTR away from TSPD)
   - **B** high DEP / extreme scale window
6. A null or near-null audible delta is a **valid** result — write it; do
   not invent movement. Byte peeks already proven in MOP-71 do not
   substitute.
7. Undo → `[]`. Leave unit for Keep restore (power-cycle if twin softed
   Screen Off).

### WAV compare plan (honest)

| Pair | Intent | Claim rule |
| --- | --- | --- |
| A vs B (same grid, matched length) | Hear / measure rate / PER TRACK colour when TSPD LFO depth moves | Only after preflight peeks pass |
| Module twin vs stock (no track-speed-lfo) | Same pattern + panel SCALE; confirm module path, not menu alone | Separate Undo sessions; never Accept |
| Peak-only MAIN | Useful sanity, **not** enough alone | Rate / PER TRACK colour must be stated honestly; null peaks OK |

Do **not** relabel PROB drop counters, SWING groove lag, PHAS bias
counters, or MOP-71 `tr+0x51` samples as audible TSPD energy.

## What does **not** count

- `tr+0x51` / `ts_spd_w` publish alone (already MOP-71).
- Emulator-only timing.
- Catalog pin / elemod / Accept / lifecycle.
- Forcing `sdk/catalog.json` (MOP-84 still closed).
- Implementing mop102 remapper or running mop98 twin in this tip.

## Cross links

- Queue: MOP-100 audible USB queue (TSPD lever #2)
- Catalog ceiling: `catalog-gate-mop84-2026-11-24.md`
- Publish Undo: `usb-publish-mop71-2026-11-24.md`
- Soft UP+NO: MOP-76 / `docs/OCTATRACK_HARDWARE_TRAPS.md`
- Peer fixture style: `swing-lfo` MOP-103 next-audible plan
