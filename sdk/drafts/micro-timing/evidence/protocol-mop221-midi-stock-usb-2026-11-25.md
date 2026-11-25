# Protocol — MOP-221 MIDI stock MICRO TIMING open (tip sheet)

Tip-only protocol for the **next USB worker**. This commit does **not** run
the twin. Catalog **SHUT**. **No Accept** / `device lifecycle`. **No**
Proven invent. Keep tip24 idle after mop220 Jon PC (twin left on RAM —
re-confirm tip24 before the twin).

Audio stock MICRO TIMING open is already **PASS** (MOP-220). Shape A /
Shape B footers are already **PASS** (MOP-210 / MOP-215). This sheet owns
the **only remaining product** mop220 left Open: open the stock
**MICRO TIMING** step page on a **MIDI** track, then confirm field `2`
against the MIDI LEVEL footer (and that audio field `0` stayed put).

## Why this lever (mop220 miss)

| Gate | Result |
| --- | --- |
| Tip package `53a3e55d…` | tip-matched |
| TRACK ON GRID / MIDI +23 setup | **PASS** (MOP-220) |
| Audio stock MICRO TIMING open | **PASS** (ON GRID / +1/384) |
| MIDI stock MICRO TIMING open | **Fail** — landed **MIDI NOTE** |
| Field 0 vs 2 separation | **Open** |

Root causes (fixture / navigation, not a new assembler tip):

1. **Pre-existing MIDI NOTE page.** mop220 `m-rec1` and `m-hold-left`
   are the **same** frame (`MIDI NOTE`). The hold+LEFT never left that
   page. Audio started from the track page (`SRC+FLEX`) and the same
   chord opened **MICRO TIMING**. If the LCD already shows MIDI NOTE
   before the hold chord, **abort and recover** — do not call that a
   hold attempt.
2. **Bare TRIG / write dive.** A tap that opens MIDI NOTE (step view)
   is not a written-trig ready state for the stock menu. Write the MIDI
   trig in GRID RECORDING with a short press that leaves the pattern
   home (trig LED lit); do **not** enter MIDI NOTE first, then try to
   hold from inside it.
3. **MIDI mode fragile mid-trial.** mop220's MIDI retry lost MIDI mode
   and stayed on **SRC FLEX**. Before every MIDI hold chord: MIDI
   **button on**, MIDI **track** selected, footer/page class still MIDI
   (not SRC FLEX / audio).
4. **LEFT key already fixed.** mop220 proved `LEFT=0x34` /
   `RIGHT=0x21` (`device.mjs`) on the **audio** side. Do **not** map
   LEFT to ARR `0x1f` again. MIDI fail is not another LEFT-code miss.
5. **Exit TRIG EDIT first.** After MIDI LEVEL setup, **NO** back to the
   main grid so REC can light for GRID RECORDING. Do not hunt MICRO
   TIMING from inside FUNC+BANK / MIDI TRIG EDIT.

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
unchanged (same as MOP-25 / MOP-207 / MOP-210 / MOP-215 / MOP-220). If
this tip's assembler moved, rebuild from the tip commit and record the
new digest. Never commit `.mwrm`, firmware, or dumps.

## Twin (Undo-only)

1. RAM-boot current Keep-safe `--dev` twin (mop71 lineage / twin Jon names).
2. Trial the tip-matched Micro Timing `.mwrm` — **Undo path only**.
3. Never Accept / never `device lifecycle` / never Accept-remove.

## Fixture product: MIDI stock MICRO TIMING + field confirm

Pass criteria (all mid-trial; Undo rolls back). Prefer a **fresh** Undo
trial. Audio open is already **PASS** — re-capture only if useful for
A/B in the same trial; do **not** invent a second audio PASS.

### 0 — Divergent MIDI LEVEL (setup only; do not re-claim Shape B)

| Step | Pass criteria |
| --- | --- |
| TRACK start | MIDI off · TRACK TRIG EDIT · MICRO T · `MTn:ON GRID` (capture if useful) |
| MIDI LEVEL+ | MIDI on · MIDI TRIG EDIT · MICRO T · LEVEL toward +23 until a **positive** fraction (e.g. `+23/384`). Capture |
| Exit TRIG EDIT | **NO** back to the main grid. Do not stay in FUNC+BANK |

### 1 — MIDI home before the hold (hard gate)

| Step | Pass criteria |
| --- | --- |
| MIDI mode | MIDI **button on** · a **MIDI track** selected. Abort if page is SRC FLEX / audio |
| Grid recording | **REC lit** (GRID RECORDING). Abort if REC is off |
| Home class | LCD must **not** already show **MIDI NOTE** / ARR / TRIG EDIT. If it does: **NO** until that page clears, re-check REC + MIDI mode, restart this step |
| Written MIDI trig | Short press in GRID RECORDING so the step's trig LED is **on**. Capture home after the write. Abort if the write dive left you on **MIDI NOTE** — NO out, keep the LED, return to home |
| Keys | `LEFT=0x34` · `RIGHT=0x21` only |

### 2 — Open stock MICRO TIMING on MIDI (product)

| Step | Pass criteria |
| --- | --- |
| Gesture | From the **home** in §1: **hold** the written TRIG, then press **LEFT or RIGHT once** while still holding |
| Page accept | Title/body must show stock **MICRO TIMING** / TRIG COUNT (lane / fraction / TRIG OFFSET), **not** MIDI NOTE / SRC / AMP / LFO / ARR. Capture |
| Fraction | With MIDI LEVEL still at the §0 positive value, the MIDI MICRO TIMING fraction should match that footer (field `2`). Capture |

Do **not**:

- Bare TRIG hold alone (→ MIDI NOTE).
- Hold+arrow while already on MIDI NOTE (mop220 identical `m-rec1` /
  `m-hold-left`).
- LEFT/RIGHT with REC off (→ ARR).
- Claim PASS from MIDI TRIG EDIT footer alone.
- Re-map LEFT to ARR `0x1f`.

### 3 — Audio still ON GRID (separation)

After a successful MIDI MICRO TIMING open:

| Step | Pass criteria |
| --- | --- |
| Leave MIDI page | Release hold / NO as needed back to grid |
| Audio confirm | MIDI **off** · audio track · stock MICRO TIMING (same REC + hold written TRIG + LEFT/RIGHT) still **ON GRID** (or the audio value from before MIDI LEVEL+) — mop220 already showed this once |
| Separation fail | MIDI LEVEL moved footer but audio MICRO TIMING moved too → fail. MIDI footer moved but MIDI MICRO TIMING unchanged / never opened → still Open |

### Abort / honest miss

- MIDI NOTE / SRC FLEX / ARR / REC off → MIDI stock open remains **Open**;
  stills only; no Proven.
- Lost MIDI mode mid-trial (SRC FLEX on a "MIDI" attempt) → abort that
  attempt; restore MIDI on + MIDI track; do not stitch frames across modes.
- Cannot place a written MIDI trig without diving into MIDI NOTE → honest
  miss; say so.
- Do not claim field `0` vs `2` PASS without a MIDI MICRO TIMING frame
  that matches the MIDI LEVEL footer.

## Leave

Undo trial → inventory back to twin empty / prior Undo set → **ASK JON
power-cycle** so Keep tip24 + Screen Off / Mute Modes return. Catalog pin
stays **SHUT**.

## After hardware

USB consumer: [`usb-hw-mop222-2026-11-25.md`](usb-hw-mop222-2026-11-25.md)
— MIDI stock MICRO TIMING open **PASS** (+23/384); field 0 vs 2 **PASS**.
Write frames under `evidence/media/` with provenance. Update `TESTING.md`
with what was actually observed. Do **not** fill `performance.json`
measured fields, forge Keep, or list `sdk/catalog.json`.

## Out of scope this tip / this sheet

- Assembler change (shared byte + ±23 clamp + `mt_rewrite` field pick are
  intentional MICRO T9 behaviour)
- Re-proving Shape A / Shape B footers (already MOP-210 / MOP-215 PASS)
- Re-proving audio LEVEL ±offset (already MOP-207 PASS)
- Re-proving audio stock MICRO TIMING open (already MOP-220 PASS)
- Catalog / `sdk/octabam/modules/` promotion
- Accept / Keep of Micro Timing
- Invented cycles / qualification numbers
- `runtime.json` (Detour-only CF_PATCH)

## Prior sheets

- mop217 trig-byte A/B:
  [`protocol-mop217-trig-byte-usb-2026-11-25.md`](protocol-mop217-trig-byte-usb-2026-11-25.md)
- mop220 USB (audio PASS / MIDI NOTE miss):
  [`usb-hw-mop220-2026-11-25.md`](usb-hw-mop220-2026-11-25.md)
- mop215 Shape B PASS / trig Open:
  [`usb-hw-mop215-2026-11-25.md`](usb-hw-mop215-2026-11-25.md)
