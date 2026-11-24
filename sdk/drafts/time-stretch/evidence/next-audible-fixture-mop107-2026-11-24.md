# Next audible fixture plan — TSTR Keep-safe Undo (MOP-107, tip-only)

Host tip after #76 / MOP-105 and #73 / MOP-100. **Docs only** — no twin
boot, no Accept, no lifecycle, no `sdk/catalog.json` force-list. Do **not**
invent a WAV / USB peak or stretch-colour delta here. Leave mop104 TSPD,
mop106 TLEN, and mop98 twin alone (siblings).

## Why this note

MOP-72 proved contribute `after_store` → `xs_on_store` publishes the high
byte into live SRC SETUP TSTR (`0x80000830 + 72·t + 4`; track-0 peeks at
`0x80000834`, unique samples `0,1,2` OFF/AUTO/NORM under PLAY; BEAT=3 not
sampled that window). MOP-84 closed the honest catalog gate: **mode-byte
publish is not an audible claim**. MOP-100 places **TSTR as lever #5** in
the ordered Keep-safe Undo audible queue. This note is the concrete
first-audible protocol for that lever — preflight peeks, fixture steps,
WAV compare plan, and Screen Off / twin-trap notes — ready for a later
USB worker.

## Ordered queue context

Shared queue (do not reorder this tip):
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).

Catalog ceiling (still closed):
[`catalog-gate-mop84-2026-11-24.md`](catalog-gate-mop84-2026-11-24.md).

Peer tip style (SLIC lever #3):
[`slice-num` MOP-105 fixture](../../slice-num/evidence/next-audible-fixture-mop105-2026-11-24.md).

## Keep-safe Undo envelope (every TSTR audible session)

Run **one** lever per twin session. **Prefer tip-matched coexist MWMS**
(nine-draft mop71/mop72 set) so SETUP dial can reach PMTR **38** — alone
`time-stretch` dial-maxes at **30** while the record stays at **38**
(same count = 30+N ABI that blocked SWING dest 33 / TSPD dest 34;
[`../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md`](../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md);
MOP-63 / MOP-68). Executable after-TLEN sheet:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-5-undo-trial-tstr-after-tlen-tip-mop-130`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-5-undo-trial-tstr-after-tlen-tip-mop-130).
Still exercise **only** the TSTR destination under PLAY.

1. **Confirm Keep before twin:** Identify base is Keep (not a twin digest),
   inventory **24**, Screen Off + Mute Modes present, nothing missing.
2. RAM `--dev` Undo twin of the tip-matched coexist MWMS (or alone package
   only if dial already reaches 38).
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
| Contribute index | SETUP PMTR | Coexist hits **38** (`TSTR` glyph); alone may still dial-max 30 ([MOP-122 why](../../swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md); MOP-63/68; [MOP-130 trial](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-5-undo-trial-tstr-after-tlen-tip-mop-130)) |
| after_store | `xs_lfo_pmtr.after_store` | non-NULL → `xs_on_store` |
| Words live | `xs_tstr_w` / `wordsPtr` | under PLAY, unique halfword samples move (MOP-72: 10) |
| Live SRC SETUP TSTR | `0x80000830 + 72·t + 4` (T0 `0x80000834`) | under PLAY, unique mode samples in **0..3** (MOP-72: `0,1,2` OFF/AUTO/NORM; sample BEAT=3 when possible) |
| Dirty marks | `xs_dirty[track]` | non-zero while LFO drives that track’s TSTR word |
| Store ownership | `0x4000d07a` | base `mw_lfo_pmtr_store` only — **no** private dest-store detour |
| Screen Off | warn Jon | twin without Screen Off softs UP+NO until Keep returns (MOP-76) |

If preflight fails, stop — do not compare WAVs or claim stretch colour.

Optional dbg (twin-diagnostic only, not a publish gate): base
`mw_lfo_dbg` after_store call count advancing under PLAY (MOP-72 saw
~41.4k after TSTR alone).

## Candidate fixture (when twin is allowed)

Prefer a **Flex / Static** sample where changing TSTR mode is heard as
stretch colour / grain vs OFF — not a mute gate and not a PROB drop
counter. RPCH (mode 4) stays off the LFO map; do not chase it here.

1. Keep-safe inventory check; tip-matched coexist MWMS preferred (or alone
   `time-stretch` only if dial already reaches PMTR **38**).
2. T1 = Flex or Static with a loop or sustained body where stretch modes
   are already audible from stock SRC SETUP → TSTR (e.g. NORM or BEAT vs
   OFF). Set a **stock** TSTR base that is already audible when DEP=0 so
   the menu remains the reference.
3. LFO SETUP → **PMTR = TSTR**; WAVE TRI or SQR; DEP low vs high (or HOLD
   extremes); TRIG FREE or HOLD. Leave other tracks quiet.
4. Capture under matched PLAY length / LEVEL / tempo / track speed:
   - USB MAIN (and T1 channels if available)
   - Still frames: SETUP PMTR=TSTR, SRC SETUP → TSTR, WAVE/DEP
5. Record peak / envelope / stretch-colour tables honestly for:
   - **A** stock / DEP≈0 (or PMTR away from TSTR) — preferably OFF
   - **B** high DEP / window that lands NORM and/or BEAT
6. A null or near-null audible delta is a **valid** result — write it; do
   not invent movement. Mode-byte peeks already proven in MOP-72 do not
   substitute.
7. Undo → `[]`. Leave unit for Keep restore (power-cycle if twin softed
   Screen Off).

### WAV compare plan (honest)

| Pair | Intent | Claim rule |
| --- | --- | --- |
| A vs B (same sample, matched length) | Hear / measure stretch colour when TSTR LFO depth moves OFF↔NORM/BEAT | Only after preflight peeks pass |
| Module twin vs stock (no time-stretch) | Same pattern + panel TSTR; confirm module path, not menu alone | Separate Undo sessions; never Accept |
| Peak-only MAIN | Useful sanity, **not** enough alone | Stretch colour must be stated honestly; null peaks OK |

Do **not** relabel PROB drop counters, PHAS bias counters, SWING groove
lag, SLIC slice addressing, or MOP-72 live TSTR mode samples as audible
timestretch.

## What does **not** count

- Live SRC SETUP TSTR / `xs_tstr_w` publish alone (already MOP-72).
- Emulator-only stretch playback.
- Catalog pin / elemod / Accept / lifecycle.
- Forcing `sdk/catalog.json` (MOP-84 still closed).
- Writing mop104 TSPD tip, mop106 TLEN tip, or running mop98 twin in this
  pass.

## Cross links

- Queue: MOP-100 audible USB queue (TSTR lever #5)
- Catalog ceiling: `catalog-gate-mop84-2026-11-24.md`
- Publish Undo: `usb-publish-mop72-2026-11-24.md`
- Soft UP+NO: MOP-76 / `docs/OCTATRACK_HARDWARE_TRAPS.md`
- Peer fixture style: `slice-num` MOP-105 next-audible plan
