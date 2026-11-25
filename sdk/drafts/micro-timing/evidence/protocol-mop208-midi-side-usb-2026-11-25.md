# Protocol — MOP-208 MIDI-side LEVEL / trig separation (tip sheet)

Tip-only protocol for the **next USB worker**. This commit does **not** run
the twin. Catalog **SHUT**. **No Accept** / `device lifecycle`. **No**
Proven invent. Keep tip24 was confirmed idle after mop207 Jon PC
(`internal/keep-tip24-post-pc-mop207.md`); re-confirm before the twin.

## Why this lever (mop207 miss)

MOP-207 already:

| Gate | Result |
| --- | --- |
| Tip package `53a3e55d…` | tip-matched |
| Audio LEVEL ±offset LCD | **PASS** (`MT1:ON GRID` → `+23/384` → `-23/384`) |
| MIDI TRIG EDIT · MICRO T | Present; footer still `MT1:+23/384` (shared row) |
| Further LEVEL **+** on MIDI page | Frame diff **0** |
| Audio vs MIDI trig-byte separation | **Not closed** |

Root cause of the MIDI LEVEL miss (source, not a new assembler tip):

1. Audio and MIDI **share one remembered byte** per bank / pattern / track
   (`mt_current` / battery table). Footer shows that shared value on both
   TRACK TRIG EDIT and MIDI TRIG EDIT.
2. `mt_apply` clamps to ±23 (`0x17`) and **returns without rewrite** when
   the clamped result equals the current byte.
3. After audio LEVEL+ to `+23/384`, MIDI-side LEVEL+ is a no-op by design.
   That is a fixture ceiling, not proof that MIDI LEVEL is dead.

A mop207 retry fixture that stayed off the ceiling saw a small MIDI-page
LEVEL frame change (`midiPlusVsMidiOn` diff ≠ 0) while MICRO T placement
was still messy — further evidence the pot path can move on the MIDI page
when the shared byte has headroom.

Separation that still needs proving is the **trig write side**:
`mt_rewrite` sets the stock field from the MIDI-button probe (`0x40033970`)
so MIDI off → audio field (`0`), MIDI on → MIDI field (`2`). Footer motion
alone does not prove that; open the matching MICRO TIMING / step pages.

## Keep gate (before any twin)

| Check | Required |
| --- | --- |
| Base | Keep tip24 (`eb667962…` or current tip24 SHA Jon names) |
| Inventory | **24** |
| Screen Off | present |
| Mute Modes | present |
| tipTwin | **false** |

If still on a RAM twin / tipTwin true → **ASK JON power-cycle**; do not
boot another twin on soft Keep. Save Keep status JSON host-local (never
commit Keep dumps).

## Private package (tip-matched)

Reuse tip package `53a3e55d…` / 2978 B / id `36200ffc` when source is
unchanged (same as MOP-25 / MOP-207). If this tip's assembler moved,
rebuild from the tip commit and record the new digest. Never commit
`.mwrm`, firmware, or dumps.

## Twin (Undo-only)

1. RAM-boot current Keep-safe `--dev` twin (mop71 lineage / twin Jon names).
2. Trial the tip-matched Micro Timing `.mwrm` — **Undo path only**.
3. Never Accept / never `device lifecycle` / never Accept-remove.

## Fixture product: MIDI-side LEVEL + trig separation

Pass criteria (all mid-trial; Undo rolls back). Prefer **one** of the two
start shapes below — both avoid the +23 ceiling trap.

### Shape A — leave ceiling, then MIDI LEVEL−

| Step | Pass criteria |
| --- | --- |
| Audio +23 | MIDI off · MICRO T · LEVEL to `MTn:+23/384` (mop207 already showed this) |
| Audio trig confirm (optional but preferred) | Leave TRACK TRIG EDIT; open audio MICRO TIMING / a written step; fraction matches +23 |
| MIDI page | MIDI button on · MIDI TRIG EDIT · MICRO T highlighted. Footer may still read `+23/384` (shared byte — expected) |
| MIDI LEVEL− | Turn LEVEL **toward −23** (not further +). Footer must leave `+23/384` (e.g. lower +, ON GRID, or negative). Capture frame |
| MIDI trig confirm | Open MIDI MICRO TIMING / a written MIDI step; fraction matches the new MIDI LEVEL value |
| Audio still +23 | MIDI off; audio MICRO TIMING / step still shows +23 (MIDI write did not clobber audio) |

### Shape B — reset shared row, then MIDI LEVEL+

| Step | Pass criteria |
| --- | --- |
| Reset | MIDI off · MICRO T · LEVEL back to `MTn:ON GRID` |
| MIDI LEVEL+ | MIDI on · MICRO T · LEVEL toward +23 until footer shows a positive fraction. Capture |
| MIDI trig confirm | MIDI MICRO TIMING / step matches that fraction |
| Audio still on grid | MIDI off; audio MICRO TIMING / step still ON GRID / prior audio value |

MOP-210 left Shape B Open (no verified ON GRID start after Shape A; bare
TRIG hold ≠ MICRO TIMING). Next USB: follow the dedicated Shape B tip sheet
[`protocol-mop212-shape-b-usb-2026-11-25.md`](protocol-mop212-shape-b-usb-2026-11-25.md).

### Abort / honest miss

- MIDI LEVEL dead (footer stays put while pot moves **and** the shared byte
  had headroom away from the clamp) → honest miss; stills only; no Proven.
- MIDI LEVEL moves footer but audio trigs change too → separation fail.
- MIDI LEVEL moves footer but MIDI trigs unchanged → writer-side miss.
- Do not claim PASS from footer alone, from MIDI TRIG EDIT presence alone,
  or from a LEVEL+ attempt while already at +23.

## Leave

Undo trial → inventory back to twin empty / prior Undo set → **ASK JON
power-cycle** so Keep tip24 + Screen Off / Mute Modes return. Catalog pin
stays **SHUT**.

## After hardware

Write `usb-hw-mop208-YYYY-MM-DD.md` + frames under `evidence/media/` with
provenance. Update `TESTING.md` with what was actually observed. Do **not**
fill `performance.json` measured fields, forge Keep, or list
`sdk/catalog.json`.

## Out of scope this tip / this sheet

- Assembler change (shared byte + ±23 clamp are intentional MICRO T9 behaviour)
- Catalog / `sdk/octabam/modules/` promotion
- Accept / Keep of Micro Timing
- Invented cycles / qualification numbers
- `runtime.json` (Detour-only CF_PATCH)
- Re-proving audio LEVEL ±offset (already MOP-207 PASS)
