# Protocol — MOP-212 Shape B MIDI LEVEL+ + trig-page confirm (tip sheet)

Tip-only protocol for the **next USB worker**. This commit does **not** run
the twin. Catalog **SHUT**. **No Accept** / `device lifecycle`. **No**
Proven invent. Keep tip24 was confirmed idle after mop210 Jon PC
(`internal/keep-tip24-post-pc-mop210.md`); re-confirm before the twin.

Shape A MIDI LEVEL− is already **PASS** (MOP-210). This sheet owns the
remaining mop208 product: **Shape B** (reset shared row → MIDI LEVEL+) and
the **audio/MIDI trig-byte** confirm that footer motion alone cannot close.

## Why this lever (mop210 miss)

MOP-210 already:

| Gate | Result |
| --- | --- |
| Tip package `53a3e55d…` | tip-matched |
| Shape A MIDI LEVEL− | **PASS** (`+23/384` → `-23/384` on MIDI TRIG EDIT) |
| Shared TRACK footer | Follows MIDI LEVEL (expected shared byte) |
| Shape B | **Open** — no verified `ON GRID` start before MIDI LEVEL+ |
| Trig-byte audio vs MIDI | **Open** — bare TRIG hold opened SRC FLEX / MIDI NOTE |

Root causes (fixture / navigation, not a new assembler tip):

1. **Chaining after Shape A.** Shape A left the shared remembered byte at
   `-23/384`. Shape B requires a verified `MTn:ON GRID` start. mop210
   "reset" frames still showed `-23` or `+23` — not ON GRID — so Shape B
   was not claimable even when a later LEVEL+ frame showed `+23/384`.
2. **`mt_apply` clamp still applies.** LEVEL+ while already at `+23` is a
   no-op. From `-23`, a large LEVEL+ delta can jump straight to `+23`
   without an intermediate ON GRID capture — that jump is **not** a Shape B
   PASS (missing the required start).
3. **Trig confirm ≠ TRIG hold.** mop210 TRIG1 hold landed on **SRC FLEX**
   (audio) or **MIDI NOTE** (MIDI). Those are not the stock **MICRO TIMING**
   step page. Footer motion on TRIG EDIT cannot prove field `0` vs field
   `2` writes (`mt_rewrite` / MIDI-button probe `0x40033970`).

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
unchanged (same as MOP-25 / MOP-207 / MOP-210). If this tip's assembler
moved, rebuild from the tip commit and record the new digest. Never commit
`.mwrm`, firmware, or dumps.

## Twin (Undo-only)

1. RAM-boot current Keep-safe `--dev` twin (mop71 lineage / twin Jon names).
2. Trial the tip-matched Micro Timing `.mwrm` — **Undo path only**.
3. Never Accept / never `device lifecycle` / never Accept-remove.

## Fixture product: Shape B + trig-byte separation

Pass criteria (all mid-trial; Undo rolls back). Prefer a **fresh** Undo
trial for Shape B (do **not** chain after Shape A on the same trial unless
the ON GRID reset is captured and verified first).

### Shape B — reset shared row, then MIDI LEVEL+

| Step | Pass criteria |
| --- | --- |
| TRACK page | MIDI **off** · TRACK TRIG EDIT · MICRO T highlighted |
| Reset / start | Footer literally **`MTn:ON GRID`** and lane cursor on centre **0**. Capture this frame. If after Shape A the row is ±23: LEVEL toward centre until ON GRID; if a nudge overshoots to the opposite ±23, keep correcting until ON GRID is captured — do **not** call ±23 a reset |
| MIDI page | MIDI **on** · MIDI TRIG EDIT · MICRO T. Footer may still read ON GRID (shared byte — expected). Capture |
| MIDI LEVEL+ | Turn LEVEL **toward +23**. Footer must leave ON GRID to a **positive** stock fraction (e.g. `+1/384` … `+23/384`). Capture. Abort if start was not ON GRID |
| Shared TRACK after (expected) | MIDI off · TRACK TRIG EDIT may show the same positive fraction — shared remembered byte, not a separation fail |

### Trig-byte audio vs MIDI (required for separation PASS)

Do **not** use bare TRIG hold alone. mop210 showed that lands SRC FLEX /
MIDI NOTE.

| Step | Pass criteria |
| --- | --- |
| Open stock MICRO TIMING | In grid recording, open the stock **MICRO TIMING** page for a written step (hold TRIG, then LEFT/RIGHT until the micro-timing lane / fraction page appears — title/body must show MICRO TIMING, not SRC/AMP/LFO/MIDI NOTE). Abort and still-only if the wrong page opens |
| Audio confirm | MIDI off · after Shape B MIDI LEVEL+ · audio MICRO TIMING / step still **ON GRID** (or the audio value from before MIDI LEVEL+) |
| MIDI confirm | MIDI on · MIDI MICRO TIMING / step matches the positive MIDI LEVEL fraction |
| Separation fail | MIDI LEVEL moved footer but audio trigs changed too → fail. MIDI footer moved but MIDI trigs unchanged → writer-side miss |

### Abort / honest miss

- Start frame is not `ON GRID` → Shape B not claimable (mop210).
- MIDI LEVEL+ dead while shared byte is ON GRID (footer stays put with pot
  motion) → honest miss; stills only; no Proven.
- Wrong trig page (SRC FLEX / MIDI NOTE / AMP / LFO) → trig separation
  remains Open; do not invent PASS.
- Do not claim PASS from footer alone, from MIDI TRIG EDIT presence alone,
  from LEVEL+ while already at +23, or from a −23→+23 jump without an ON
  GRID start capture.

## Leave

Undo trial → inventory back to twin empty / prior Undo set → **ASK JON
power-cycle** so Keep tip24 + Screen Off / Mute Modes return. Catalog pin
stays **SHUT**.

## After hardware

Write `usb-hw-mop212-YYYY-MM-DD.md` + frames under `evidence/media/` with
provenance. Update `TESTING.md` with what was actually observed. Do **not**
fill `performance.json` measured fields, forge Keep, or list
`sdk/catalog.json`.

## Out of scope this tip / this sheet

- Assembler change (shared byte + ±23 clamp are intentional MICRO T9 behaviour)
- Re-proving Shape A MIDI LEVEL− (already MOP-210 PASS)
- Re-proving audio LEVEL ±offset (already MOP-207 PASS)
- Catalog / `sdk/octabam/modules/` promotion
- Accept / Keep of Micro Timing
- Invented cycles / qualification numbers
- `runtime.json` (Detour-only CF_PATCH)

## Prior sheets

- mop208 shapes A/B overview:
  [`protocol-mop208-midi-side-usb-2026-11-25.md`](protocol-mop208-midi-side-usb-2026-11-25.md)
- mop210 Shape A PASS / Shape B Open:
  [`usb-hw-mop210-2026-11-25.md`](usb-hw-mop210-2026-11-25.md)

## Follow-up

Shape B closed by MOP-215. Trig-byte audio/MIDI remains Open — next USB:
[`protocol-mop217-trig-byte-usb-2026-11-25.md`](protocol-mop217-trig-byte-usb-2026-11-25.md)
(GRID RECORDING + hold written TRIG + LEFT/RIGHT).
