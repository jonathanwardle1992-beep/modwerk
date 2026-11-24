# Next audible fixture plan — TLEN Keep-safe Undo (MOP-106, tip-only)

Host tip after #76 / MOP-105, #74 / MOP-103 and #73 / MOP-100. **Docs only** —
no twin boot, no Accept, no lifecycle, no `sdk/catalog.json` force-list. Do
**not** invent a WAV / USB peak or loop-length delta here. Leave mop104 TSPD
and mop98 twin alone if still open (siblings).

## Why this note

MOP-72 proved contribute `after_store` → `tl_on_store` maps the high byte to
length 1..64 and publishes into pattern track length (`tr+0x50`, unique
samples `1,3,5,10,12,17,19,24,26,31,33` under PLAY). MOP-84 closed the honest
catalog gate: **length-byte publish is not an audible claim**. MOP-100 places
**TLEN as lever #4** in the ordered Keep-safe Undo audible queue. This note
is the concrete first-audible protocol for that lever — preflight peeks,
fixture steps, WAV compare plan, and Screen Off / twin-trap notes — ready
for a later USB worker.

## Ordered queue context

Shared queue (do not reorder this tip):
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).

Catalog ceiling (still closed):
[`catalog-gate-mop84-2026-11-24.md`](catalog-gate-mop84-2026-11-24.md).

Peer tip style (SWING lever #1 / SLIC lever #3):
[`swing-lfo` MOP-103 fixture](../../swing-lfo/evidence/next-audible-fixture-mop103-2026-11-24.md),
[`slice-num` MOP-105 fixture](../../slice-num/evidence/next-audible-fixture-mop105-2026-11-24.md).

## Keep-safe Undo envelope (every TLEN audible session)

Run **one** lever per twin session. **Prefer tip-matched coexist MWMS**
(nine-draft mop71 set) so SETUP dial can reach PMTR **35** — alone
`track-len` dial-maxes at **30** while the record stays at **35**
(same count = 30+N ABI that blocked SWING dest 33 / TSPD dest 34;
[`../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md`](../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md);
MOP-67 / MOP-69). Executable after-SLIC sheet:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-4-undo-trial-tlen-after-slic-peeks-mop-129`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-4-undo-trial-tlen-after-slic-peeks-mop-129).
Still exercise **only** the TLEN destination under PLAY. Leave SLIC
sibling tip alone.

1. **Confirm Keep before twin:** Identify base is Keep (not a twin digest),
   inventory **24**, Screen Off + Mute Modes present, nothing missing.
2. RAM `--dev` Undo twin of the tip-matched coexist MWMS (or alone package
   only if dial already reaches 35).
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
| Contribute index | SETUP PMTR | Coexist hits **35** (`TLEN` glyph); alone may still dial-max 30 ([MOP-122 why](../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md); MOP-67/69; [MOP-129 trial](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-4-undo-trial-tlen-after-slic-peeks-mop-129)) |
| after_store | `tl_lfo_pmtr.after_store` | non-NULL → `tl_on_store` |
| Words live | `tl_len_w` / `wordsPtr` | under PLAY, unique halfword samples move (MOP-72: 11) |
| Publish byte | pattern track `tr+0x50` | under PLAY, unique samples in **1..64** (MOP-72: `1,3,5,10,12,17,19,24,26,31,33`) |
| Dirty marks | `tl_dirty[track]` | non-zero while LFO drives that track’s TLEN word |
| Store ownership | `0x4000d07a` | base `mw_lfo_pmtr_store` only — **no** private dest-store detour |
| Screen Off | warn Jon | twin without Screen Off softs UP+NO until Keep returns (MOP-76) |

If preflight fails, stop — do not compare WAVs or claim loop-length colour.

Optional dbg (twin-diagnostic only, not a publish gate): base
`mw_lfo_dbg` after_store call count advancing under PLAY (MOP-72 saw
~28.5k after the TLEN pass in coexist).

## Candidate fixture (when twin is allowed)

Prefer a **short looping grid** where changing TLEN is heard as an earlier /
later loop wrap vs a stock / low-DEP reference — not a mute gate and not a
PROB drop counter. Prefer **SCALE MODE = PER TRACK** so one track’s length
is isolated.

1. Keep-safe inventory check; tip-matched `track-len` package only (or MWMS
   that still leaves TLEN as the exercised lever).
2. T1 = clear even/odd grid (FLEX or STATIC with a short non-continuous
   sample if RECORDING1 densifies like PROB mop75–85). Set a **stock**
   SCALE / track length base that is already audible when DEP=0
   (e.g. mid length 16 or 32), so the menu remains the reference.
3. LFO SETUP → **PMTR = TLEN**; WAVE TRI or SQR; DEP low vs high (or HOLD
   extremes); TRIG FREE or HOLD. Leave other tracks quiet.
4. Capture under matched PLAY length / LEVEL / tempo / track speed:
   - USB MAIN (and T1 channels if available)
   - Still frames: SETUP PMTR=TLEN, SCALE / track length, WAVE/DEP
5. Record peak / envelope / wrap-timing tables honestly for:
   - **A** stock / DEP≈0 (or PMTR away from TLEN)
   - **B** high DEP / extreme TLEN window (shorter vs longer loop)
6. A null or near-null audible delta is a **valid** result — write it; do
   not invent movement. Length-byte peeks already proven in MOP-72 do not
   substitute.
7. Undo → `[]`. Leave unit for Keep restore (power-cycle if twin softed
   Screen Off).

### WAV compare plan (honest)

| Pair | Intent | Claim rule |
| --- | --- | --- |
| A vs B (same grid, matched capture window) | Hear / measure earlier/later loop wrap when TLEN LFO depth moves | Only after preflight peeks pass |
| Module twin vs stock (no track-len) | Same pattern + panel length; confirm module path, not menu alone | Separate Undo sessions; never Accept |
| Peak-only MAIN | Useful sanity, **not** enough alone | Loop-length colour must be stated honestly; null peaks OK |

Do **not** relabel PROB drop counters, PHAS bias counters, SWING groove
lag, SLIC slice addressing, or MOP-72 `tr+0x50` samples as audible
loop-length colour.

## What does **not** count

- `tr+0x50` / `tl_len_w` publish alone (already MOP-72).
- Emulator-only loop timing.
- Catalog pin / elemod / Accept / lifecycle.
- Forcing `sdk/catalog.json` (MOP-84 still closed).
- Writing mop104 TSPD tip or running mop98 twin in this pass.

## Cross links

- Queue: MOP-100 audible USB queue (TLEN lever #4)
- Catalog ceiling: `catalog-gate-mop84-2026-11-24.md`
- Publish Undo: `usb-publish-mop72-2026-11-24.md`
- Soft UP+NO: MOP-76 / `docs/OCTATRACK_HARDWARE_TRAPS.md`
- Peer fixture style: `swing-lfo` MOP-103 / `slice-num` MOP-105 next-audible plans
