# Protocol — MOP-217 stock MICRO TIMING trig-byte A/B (tip sheet)

Tip-only protocol for the **next USB worker**. This commit does **not** run
the twin. Catalog **SHUT**. **No Accept** / `device lifecycle`. **No**
Proven invent. Keep tip24 idle after mop215 Jon PC (re-confirm before
the twin).

Shape A MIDI LEVEL− is **PASS** (MOP-210). Shape B ON GRID→MIDI LEVEL+
is **PASS** (MOP-215). This sheet owns the **only remaining product** those
digs left Open: **audio field `0` vs MIDI field `2`** on the stock
**MICRO TIMING** step page. Footer motion alone cannot close it.

## Why this lever (mop210 / mop215 miss)

| Gate | Result |
| --- | --- |
| Tip package `53a3e55d…` | tip-matched |
| Shape A MIDI LEVEL− | **PASS** (MOP-210) |
| Shape B MIDI LEVEL+ from ON GRID | **PASS** (MOP-215) |
| Trig-byte audio vs MIDI | **Open** — digs landed SRC FLEX / MIDI NOTE / ARR |

Root causes (fixture / navigation, not a new assembler tip):

1. **Wrong page class.** Bare TRIG hold (no arrow) shows the track page
   under the finger — **SRC FLEX** (audio) or **MIDI NOTE** (MIDI). That
   is not MICRO TIMING. mop210 / mop215 frames prove it.
2. **LEFT/RIGHT without GRID RECORDING.** Stock MICRO TIMING opens only
   when **GRID RECORDING is active** (REC lit), then **hold a written
   TRIG**, then press **LEFT or RIGHT**. Outside grid recording, LEFT
   while holding TRIG opens **ARR** (mop215 `*trig-l*` / `f09` frames) —
   still not MICRO TIMING.
3. **Still inside TRACK TRIG EDIT.** MICRO T footer is the shared
   remembered byte. Exit with **NO** to the main grid before the stock
   step menu. Do not hunt MICRO TIMING from inside FUNC+BANK.
4. **Writer side still unproven.** `mt_rewrite` picks field `0` (MIDI
   probe clear) or field `2` (MIDI on) via `0x40033970`, then
   `0x4002d640` for all 64 steps. Footer PASS on TRIG EDIT does not
   prove those fields diverge on the stock step page.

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
unchanged (same as MOP-25 / MOP-207 / MOP-210 / MOP-215). If this tip's
assembler moved, rebuild from the tip commit and record the new digest.
Never commit `.mwrm`, firmware, or dumps.

## Twin (Undo-only)

1. RAM-boot current Keep-safe `--dev` twin (mop71 lineage / twin Jon names).
2. Trial the tip-matched Micro Timing `.mwrm` — **Undo path only**.
3. Never Accept / never `device lifecycle` / never Accept-remove.

## Fixture product: stock MICRO TIMING A/B only

Pass criteria (all mid-trial; Undo rolls back). Prefer a **fresh** Undo
trial. Establish a divergent MIDI LEVEL first (Shape B already known),
then open the **stock** step menu — not TRIG EDIT footer alone.

### 0 — Divergent MIDI LEVEL (reuse Shape B; do not re-claim it)

Shape B footer is already **PASS**. This step only creates a known MIDI
write so A/B can differ. Capture if useful; do **not** invent a second
Shape B PASS.

| Step | Pass criteria |
| --- | --- |
| TRACK start | MIDI off · TRACK TRIG EDIT · MICRO T · `MTn:ON GRID` (capture) |
| MIDI LEVEL+ | MIDI on · MIDI TRIG EDIT · MICRO T · LEVEL toward +23 until a **positive** fraction (e.g. `+23/384`). Capture |
| Exit TRIG EDIT | **NO** back to the main grid. REC must be able to light for grid recording |

### 1 — Open stock MICRO TIMING (hard gate)

| Step | Pass criteria |
| --- | --- |
| Grid recording | **REC lit** (GRID RECORDING). Abort if REC is off |
| Written trig | At least one **written** trig on the track under test (LEVEL on MICRO T already rewrites all 64 micro-timing bytes, but the stock menu still wants a real trig under the finger) |
| Gesture | **Hold that TRIG**, then press **LEFT or RIGHT once** while still holding |
| Page accept | Title/body must show the stock **MICRO TIMING** / TRIG COUNT menu (lane / fraction / TRIG OFFSET), **not** SRC / AMP / LFO / FLTR / MIDI NOTE / ARR. Capture. Abort and still-only on the wrong page |

Do **not**:

- Bare TRIG hold alone (→ SRC FLEX / MIDI NOTE).
- LEFT/RIGHT with REC off (→ ARR).
- Hunt with page keys SRC/AMP/LFO.
- Claim PASS from TRACK / MIDI TRIG EDIT footers alone.

### 2 — Audio vs MIDI field confirm

After a successful MICRO TIMING open:

| Step | Pass criteria |
| --- | --- |
| MIDI confirm | MIDI **on** · MIDI track · stock MICRO TIMING on a written MIDI step shows the **same positive fraction** as the MIDI LEVEL footer |
| Audio confirm | MIDI **off** · audio track · stock MICRO TIMING on a written audio step still **ON GRID** (or the audio value from before MIDI LEVEL+) |
| Separation fail | MIDI LEVEL moved footer but audio MICRO TIMING moved too → fail. MIDI footer moved but MIDI MICRO TIMING unchanged → writer-side miss |

### Abort / honest miss

- REC off / ARR / SRC FLEX / MIDI NOTE / AMP / LFO → trig separation
  remains **Open**; stills only; no Proven.
- Cannot place a written trig mid-trial → honest miss; say so.
- Do not claim PASS from footer alone, from MIDI TRIG EDIT presence
  alone, or from a Shape B re-run without the stock MICRO TIMING page.

## Leave

Undo trial → inventory back to twin empty / prior Undo set → **ASK JON
power-cycle** so Keep tip24 + Screen Off / Mute Modes return. Catalog pin
stays **SHUT**.

## After hardware

Write `usb-hw-mop217-YYYY-MM-DD.md` + frames under `evidence/media/` with
provenance. Update `TESTING.md` with what was actually observed. Do **not**
fill `performance.json` measured fields, forge Keep, or list
`sdk/catalog.json`.

## Out of scope this tip / this sheet

- Assembler change (shared byte + ±23 clamp + `mt_rewrite` field pick are
  intentional MICRO T9 behaviour)
- Re-proving Shape A / Shape B footers (already MOP-210 / MOP-215 PASS)
- Re-proving audio LEVEL ±offset (already MOP-207 PASS)
- Catalog / `sdk/octabam/modules/` promotion
- Accept / Keep of Micro Timing
- Invented cycles / qualification numbers
- `runtime.json` (Detour-only CF_PATCH)

## Prior sheets

- mop208 shapes A/B overview:
  [`protocol-mop208-midi-side-usb-2026-11-25.md`](protocol-mop208-midi-side-usb-2026-11-25.md)
- mop212 Shape B + early trig note:
  [`protocol-mop212-shape-b-usb-2026-11-25.md`](protocol-mop212-shape-b-usb-2026-11-25.md)
- mop215 Shape B PASS / trig Open:
  [`usb-hw-mop215-2026-11-25.md`](usb-hw-mop215-2026-11-25.md)
