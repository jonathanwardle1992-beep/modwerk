# Next audible fixture plan — SWING Keep-safe Undo (MOP-103, tip-only)

Host tip after #73 / MOP-100. **Docs only** — no twin boot, no Accept, no
lifecycle, no `sdk/catalog.json` force-list. Do **not** invent a WAV / USB
peak or timing delta here. Leave mop102 remapper impl and mop98 twin alone.

## Why this note

MOP-71 proved contribute `after_store` → `sw_on_store` publishes the high
byte into pattern track swing (`tr+0x52`, samples `0,2,6,16,20,30` under
PLAY). MOP-84 closed the honest catalog gate: **byte publish is not an
audible claim**. MOP-100 places **SWING as lever #1** in the ordered
Keep-safe Undo audible queue. This note is the concrete first-audible
protocol for that lever — preflight peeks, fixture steps, WAV compare plan,
and Screen Off / twin-trap notes — ready for a later USB worker.

## Ordered queue context

Shared queue (do not reorder this tip):
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).

**After Jon power-cycle** (clear RAM twin → Keep tip24): follow
[MOP-114 resume](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#keep-safe-twin-resume-after-power-cycle-mop-114)
— confirm Keep, then MOP-98 stuck-sample Undo (#67 / mop91), **then** this
SWING lever as the first MOP-100 audible. Executable one-page trial for
that SWING session:
[MOP-120](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#first-lever-undo-trial-swing-after-keep-mop-120)
(peeks cheat-sheet
[MOP-117](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#keep-safe-undo-peeks-sheet-mop-117)
row #1). Blocked context: Project store `internal/mop98-blocked-keep.md`.

Catalog ceiling (still closed):
[`catalog-gate-mop84-2026-11-24.md`](catalog-gate-mop84-2026-11-24.md).

## Keep-safe Undo envelope (every SWING audible session)

Run **one** lever per twin session. Prefer SWING alone (or a tip-matched
MWMS that still leaves SWING as the only exercised destination).

1. **Confirm Keep before twin:** Identify base is Keep (not a twin digest),
   inventory **24**, Screen Off + Mute Modes present, nothing missing.
2. RAM `--dev` Undo twin of the tip-matched private `swing-lfo` package
   (or coexist MWMS) only.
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
| Contribute index | SETUP PMTR | Coexist hits **33** (`SWIN` glyph); alone may still dial-max 30 ([MOP-122 why](dial-max-diagnosis-mop122-2026-11-24.md); MOP-121 miss) |
| after_store | `sw_lfo_pmtr.after_store` | non-NULL → `sw_on_store` |
| Words live | `sw_swing_w` / `wordsPtr` | under PLAY, unique halfword samples move (MOP-71: 12+) |
| Publish byte | pattern track `tr+0x52` | under PLAY, unique samples in **0..30** (MOP-71: `0,2,6,16,20,30`) |
| Dirty marks | `sw_dirty[track]` | non-zero while LFO drives that track’s SWING word |
| Store ownership | `0x4000d07a` | base `mw_lfo_pmtr_store` only — **no** private dest-store detour |
| Screen Off | warn Jon | twin without Screen Off softs UP+NO until Keep returns (MOP-76) |

If preflight fails, stop — do not compare WAVs or claim timing.

Optional dbg (twin-diagnostic only, not a publish gate): base
`mw_lfo_dbg` after_store call count advancing under PLAY (MOP-71 saw
~13k after swing alone).

## Candidate fixture (when twin is allowed)

Prefer a **single-track groove** where swing amount change is heard as
late/early even steps vs a stock / low-SWING reference — not a mute gate
and not a PROB drop counter.

1. Keep-safe inventory check; tip-matched `swing-lfo` package only (or MWMS
   that still leaves SWING as the exercised lever).
2. T1 = clear even/odd grid (FLEX or STATIC with a short non-continuous
   sample if RECORDING1 densifies like PROB mop75–85). Set a **stock**
   TRACK TRIG EDIT → SWING base that is already audible when DEP=0
   (e.g. mid groove), so the menu remains the reference.
3. LFO SETUP → **PMTR = SWING**; WAVE TRI or SQR; DEP low vs high (or
   HOLD extremes); TRIG FREE or HOLD. Leave other tracks quiet.
4. Capture under matched PLAY length / LEVEL / tempo / track speed:
   - USB MAIN (and T1 channels if available)
   - Still frames: SETUP PMTR=SWING, TRACK TRIG EDIT → SWING, WAVE/DEP
5. Record peak / envelope / onset-timing tables honestly for:
   - **A** stock / DEP≈0 (or PMTR away from SWING)
   - **B** high DEP / extreme swung window
6. A null or near-null audible delta is a **valid** result — write it; do
   not invent movement. Byte peeks already proven in MOP-71 do not
   substitute.
7. Undo → `[]`. Leave unit for Keep restore (power-cycle if twin softed
   Screen Off).

### WAV compare plan (honest)

| Pair | Intent | Claim rule |
| --- | --- | --- |
| A vs B (same grid, matched length) | Hear / measure even-step lag change when SWING LFO depth moves | Only after preflight peeks pass |
| Module twin vs stock (no swing-lfo) | Same pattern + panel SWING; confirm module path, not menu alone | Separate Undo sessions; never Accept |
| Peak-only MAIN | Useful sanity, **not** enough alone | Timing / groove colour must be stated honestly; null peaks OK |

Do **not** relabel PROB drop counters, PHAS bias counters, or MOP-71
`tr+0x52` samples as audible swing energy.

## What does **not** count

- `tr+0x52` / `sw_swing_w` publish alone (already MOP-71).
- Emulator-only timing.
- Catalog pin / elemod / Accept / lifecycle.
- Forcing `sdk/catalog.json` (MOP-84 still closed).
- Implementing mop102 remapper or running mop98 twin in this tip.

## Cross links

- Queue: MOP-100 audible USB queue (SWING lever #1)
- Executable trial sheet: MOP-120 (after Keep + mop98)
- Resume order: MOP-114; peeks index: MOP-117 row #1
- Catalog ceiling: `catalog-gate-mop84-2026-11-24.md`
- Publish Undo: `usb-publish-mop71-2026-11-24.md`
- Soft UP+NO: MOP-76 / `docs/OCTATRACK_HARDWARE_TRAPS.md`
- Peer fixture style: `track-phase-offset` MOP-89 next-audible plan
