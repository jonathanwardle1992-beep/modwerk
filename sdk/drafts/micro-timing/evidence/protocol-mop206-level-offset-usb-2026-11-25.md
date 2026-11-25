# Protocol — MOP-206 LEVEL offset LCD + Undo-only twin (tip sheet)

Tip-only protocol for the **next USB worker**. This commit does **not** run
the twin. Catalog **SHUT**. **No Accept** / `device lifecycle`. **No**
Proven invent. Jon power-cycle is **done** (25 Nov 2026); confirm Keep
**tip24** idle before the Undo twin, then run this sheet.

## Why this lever

MOP-25 already:

| Gate | Result |
| --- | --- |
| Private package of this tip lineage | `53a3e55d…` / 2978 B / id `36200ffc` |
| Production Undo (Keep Mute Modes + Screen Off intact) | rolled back |
| Twin mid-trial TRACK TRIG EDIT | **MICRO T** / footer `MT1:ON GRID` |
| LEVEL offset fraction on LCD | **Not tested** |
| MIDI-button side write separation | **Not tested** |
| Keep / power-cycle persistence | **Not requested** (still open) |

Promotion still needs tip-matched LEVEL offset + MIDI-side LCD (or unit
provenance frames), measured cycles, and owner review before any catalog
pin. This sheet only closes the next honest USB dig.

## Keep gate (before any twin)

Confirm over USB (same Keep-safe resume as MOP-114 lineage):

| Check | Required |
| --- | --- |
| Base | starts with Keep tip24 (`eb667962…` or current tip24 SHA Jon names) |
| Inventory | **24** |
| Screen Off | present |
| Mute Modes | present |
| tipTwin | **false** |

If still on a RAM twin / tipTwin true → **ASK JON power-cycle** again; do
not boot another twin on soft Keep. Save
`media/mop206-micro-timing/00-keep-before.json` (or host-local equivalent;
never commit Keep dumps).

## Private package (tip-matched)

Rebuild from **this** tip (not MICRO T9 card, not an older worktree):

1. Stage `sdk/drafts/micro-timing/` → temporary `sdk/octabam/modules/micro-timing/`
   for the local Elekloader / ColdFire builder only (same MOP-25 pattern).
2. Build with local `m68k-elf-gcc` + private MAIN OS 1.40C extract (guards in
   `manifest.py`). Output stays under a private `modwerk-builds/` path — **never
   commit** `.mwrm`, firmware, or dumps.
3. Record SHA-256, byte length, module id, tip commit, and host in
   `usb-hw-mop206-YYYY-MM-DD.md` under this folder.
4. Prefer a tip-matched rebuild even if `53a3e55d…` still exists: prove the
   sheet against current source, not a stale private image.

## Twin (Undo-only)

1. RAM-boot current Keep-safe `--dev` twin (mop71 lineage or the twin Jon
   names after tip24 restore).
2. Trial the tip-matched Micro Timing `.mwrm` — **Undo path only**.
3. Never Accept / never `device lifecycle` / never Accept-remove.

## Fixture product: LEVEL offset LCD (+ MIDI side)

Pass criteria (all mid-trial; Undo rolls back):

| Step | Pass criteria |
| --- | --- |
| Open | REC → FUNC+BANK → DOWN onto **MICRO T** (under TRIGS) |
| On-grid baseline | Footer `MTn:ON GRID`; lane cursor on centre 0 (MOP-25 already showed this) |
| LEVEL +offset | Turn LEVEL toward +23. Footer shows a stock fraction (e.g. `MTn:+1/384` or higher), cursor leaves centre |
| LEVEL −offset | Turn LEVEL toward −23. Footer shows a negative stock fraction |
| Capture | Save monochrome/USB LCD frames into `evidence/media/` with provenance (not `../media/` emu hashes) |
| MIDI off | MIDI button off; LEVEL writes **audio** track only — open MICRO TIMING / trig page and confirm MIDI side unchanged |
| MIDI on | MIDI button on; LEVEL writes **MIDI** track only — audio side unchanged |
| Abort | If LEVEL dead, writes both sides, or footer stays ON GRID while pot moves → honest miss; record stills; no Proven |

Optional (still Undo-only): after +offset on audio, leave MICRO T, open a
single-trig MICRO TIMING page and confirm the written fraction matches the
footer. Do not claim audible timing unless a separate WAV A/B sheet exists.

## Leave

Undo trial → inventory back to twin empty / prior Undo set → **ASK JON
power-cycle** so Keep tip24 + Screen Off / Mute Modes return. Catalog pin
stays **SHUT**.

## After hardware

Write `usb-hw-mop206-YYYY-MM-DD.md` + frames. Update `TESTING.md` with what
was actually observed. Do **not** fill `performance.json` measured fields,
forge Keep, or list `sdk/catalog.json`.

## Out of scope this tip / this sheet

- Catalog / `sdk/octabam/modules/` promotion
- Accept / Keep of Micro Timing
- Invented cycles / qualification numbers
- `runtime.json` (Detour-only CF_PATCH; see TESTING buildability note)
- Running before Keep tip24 is confirmed idle after Jon PC
