# Next audible fixture plan — PHAS Keep-safe Undo (MOP-109, tip-only)

Host tip after #76 / MOP-105, #74 / MOP-103, #73 / MOP-100, and #71 /
MOP-99. **Docs only** — no twin boot, no Accept, no lifecycle, no
`sdk/catalog.json` force-list. Do **not** invent a WAV / USB peak or bias
energy delta here. Leave other audible-prep siblings alone (SWING/TSPD/SLIC
tips, mop102 remapper impl, mop98 twin).

## Why this note

MOP-73 proved fire-time Detour `0x400a2e12` pad_to=10 → `po_fire` (bias
`0x80001904[t]` after schedule). MOP-74 proved bias magnitude under Undo
(`po_on_store` broadcast + probe counters: unique −64..0,
`delta === bias_last`, broadcastOk). MOP-83 closed the honest catalog gate:
**counters alone are not an audible claim**. MOP-89 sketched the two-track
bias-energy fixture. MOP-99 keeps PHAS **off** the `ev_audio_step` remapper
list (fire-time consumer only). MOP-100 places **PHAS as lever #7** in the
ordered Keep-safe Undo audible queue. This note is the concrete
first-audible protocol for that lever — preflight peeks (`po_fire` /
fire-time Detour), fixture steps, WAV compare plan, and Screen Off /
twin-trap notes — ready for a later USB worker. It elevates the MOP-89
plan into the MOP-103-style Keep-safe envelope without inventing peaks.

## Ordered queue context

Shared queue (do not reorder this tip):
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).

Catalog ceiling (still closed):
[`catalog-gate-mop83-2026-11-24.md`](catalog-gate-mop83-2026-11-24.md).

Prior fixture sketch (link only — do not invent peaks from it):
[`next-audible-fixture-mop89-2026-11-24.md`](next-audible-fixture-mop89-2026-11-24.md).

Remapper relation (PHAS stays off `ev_audio_step`):
[`audio-step-remapper-relation-mop99-2026-11-24.md`](audio-step-remapper-relation-mop99-2026-11-24.md).

Peer tip style (SWING lever #1):
[`swing-lfo` MOP-103 fixture](../../swing-lfo/evidence/next-audible-fixture-mop103-2026-11-24.md).

## Keep-safe Undo envelope (every PHAS audible session)

Run **one** lever per twin session. **Prefer tip-matched coexist MWMS**
(nine-draft mop71 set) so SETUP dial can reach PMTR **36** — alone
`track-phase-offset` dial-maxes at **30** while the record stays at **36**
(same count = 30+N ABI that blocked SWING dest 33 / TSPD dest 34;
[`../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md`](../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md)).
Executable after-RST-tip sheet:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-7-undo-trial-phas-after-rst-tip-mop-132`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-7-undo-trial-phas-after-rst-tip-mop-132).
Still exercise **only** the PHAS destination / fire-time tenant under PLAY.

1. **Confirm Keep before twin:** Identify base is Keep (not a twin digest),
   inventory **24**, Screen Off + Mute Modes present, nothing missing.
2. RAM `--dev` Undo twin of the tip-matched coexist MWMS (or alone package
   only if dial already reaches 36).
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
Sites match MOP-73 / MOP-74 Undo publish; do not treat them as audible proof.

| Check | Site / counter | Pass rule |
| --- | --- | --- |
| Keep preflight | Identify + inventory | Keep base; **24**; Screen Off + Mute Modes; nothing missing |
| Contribute index | SETUP PMTR | Coexist hits **36** (`PHAS` glyph); alone may still dial-max 30 ([MOP-122 why](../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md); [MOP-132 trial](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-7-undo-trial-phas-after-rst-tip-mop-132)) |
| Fire-time Detour | `0x400a2e12` pad_to=10 | jmp → `po_fire` installed (MOP-73) |
| after_store | `po_lfo_pmtr.after_store` | non-NULL → `po_on_store` (MOP-74 broadcast) |
| Words live | `poff_w` / `wordsPtr` | under PLAY, unique halfword samples move (MOP-73: 11+) |
| Fire hits | `po_fire_hits` | advances under PLAY while PMTR=PHAS |
| Bias isolation | `po_bias_last` / `po_pre` / `po_post` | unique biases in **−64..0**; `delta === bias_last`; broadcastOk (MOP-74) |
| Store ownership | `0x4000d07a` | base `mw_lfo_pmtr_store` only — **no** private dest-store detour |
| Remapper site | `0x400a2d6a` | **not** claimed by PHAS (MOP-99 — fire-time consumer only) |
| Screen Off | warn Jon | twin without Screen Off softs UP+NO until Keep returns (MOP-76) |

If preflight fails, stop — do not compare WAVs or claim bias energy.

Optional dbg (twin-diagnostic only, not a publish gate): base
`mw_lfo_dbg` after_store call count advancing under PLAY when
`po_on_store` runs.

## Candidate fixture (when twin is allowed)

Prefer a **two-track reference** so timing shift can show as energy
misalignment vs a centre track — not a mute gate and not a PROB drop
counter. Builds on the MOP-89 sketch with the Keep-safe envelope above.

1. Keep-safe inventory check; tip-matched `track-phase-offset` package only
   (or MWMS that still leaves PHAS as the exercised lever / fire-time
   tenant).
2. T1 = reference pattern (steady trigs, FLEX or STATIC with a short non-
   continuous sample if RECORDING1 densifies like PROB mop75–85). Leave
   T1 at centre PHAS (64 / 0 offset).
3. T2 = same grid; LFO SETUP → **PMTR = PHAS**; WAVE TRI or SQR; DEP low
   vs high (or HOLD extremes / large signed panel bias) while T1 stays
   centre. Leave other tracks quiet.
4. Capture under matched PLAY length / LEVEL / tempo / track speed:
   - USB MAIN (and T1/T2 channels if available)
   - Still frames: SETUP PMTR=PHAS, FUNC+TRACK+A toast / bases, WAVE/DEP
5. Record peak / envelope / onset-timing tables honestly for:
   - **A** centre / DEP≈0 (or PMTR away from PHAS) — both tracks aligned
   - **B** high DEP / extreme signed bias on T2 only
6. A null or near-null audible delta is a **valid** result — write it; do
   not invent movement. Bias peeks already proven in MOP-74 do not
   substitute.
7. Undo → `[]`. Leave unit for Keep restore (power-cycle if twin softed
   Screen Off).

### WAV compare plan (honest)

| Pair | Intent | Claim rule |
| --- | --- | --- |
| A vs B (same two-track grid, matched length) | Hear / measure T2 lag/advance vs T1 when PHAS bias / DEP moves | Only after preflight peeks pass |
| Module twin vs stock (no track-phase-offset) | Same pattern + panel bases; confirm module fire-time path, not menu alone | Separate Undo sessions; never Accept |
| Peak-only MAIN | Useful sanity, **not** enough alone | Micro-timing / bias energy colour must be stated honestly; null peaks OK |

Do **not** relabel PROB drop counters, SWING groove lag, SLIC slice
addressing, MOP-74 bias counters, or fire-hit uniqueness alone as audible
PHAS energy.

## What does **not** count

- `po_fire` Detour install / `po_fire_hits` alone (already MOP-73).
- Bias counters / broadcast alone (already MOP-74).
- Emulator-only timing.
- Catalog pin / elemod / Accept / lifecycle.
- Forcing `sdk/catalog.json` (MOP-83 still closed).
- Joining or implementing `ev_audio_step` remapper work (MOP-99 / mop102 —
  leave alone).
- Writing other audible-prep sibling tips in this pass.

## Cross links

- Queue: MOP-100 audible USB queue (PHAS lever #7)
- Prior fixture sketch: `next-audible-fixture-mop89-2026-11-24.md`
- Remapper relation: `audio-step-remapper-relation-mop99-2026-11-24.md`
- Catalog ceiling: `catalog-gate-mop83-2026-11-24.md`
- Soft UP+NO: MOP-76 / `docs/OCTATRACK_HARDWARE_TRAPS.md`
- Peer fixture style: `swing-lfo` MOP-103 next-audible plan
