# Time Stretch — site plan (OS 1.40C)

Measured facts below come from published octabam docs, poly8’s SRC SETUP
layout and the sibling LFO-PMTR drafts. Spans that need a local OS
extraction are marked **fill**. Run:

```sh
python3 sdk/drafts/time-stretch/fill_guards.py --os ~/path/to/section_3_MAIN_OS.bin
```

and paste the printed `stock_guard(...)` lines into `manifest.py`.

## Behaviour

| Piece | Mechanism |
| --- | --- |
| Per-track TSTR mode | Stock live SRC SETUP TSTR at `0x80000830 + 72·t + 4` |
| LFO mapping | PMTR index **38** = **TSTR**; engine store writes `xs_tstr_w[t]` |
| Publish | After store: high byte → mode 0..3 (OFF/AUTO/NORM/BEAT) → live TSTR |
| Sync | When `xs_dirty[t]` is clear, shadow ← live TSTR (menu stays authoritative) |
| Defaults | Follow the project’s existing TSTR; no new DRAM base editor |
| Manual edit | Stock **SRC SETUP → TSTR** |

Live amount is the high byte of `xs_tstr_w[t]` (bits 8–15), the same form
stock LFO stores into destination words. Modes **0..3** only; Repitch’s
RPCH (**4**) is not selected by the LFO map in v0.1.

## PMTR index coordination

Coordinator lock (`internal/lfo-pmtr-index-allocation.md`):

| Index | Label | Module / draft |
| --- | --- | --- |
| 0..29 | stock destinations | stock |
| 30 | PROB | Trig Prob |
| 31 | RST | Seq Reset |
| 32 | SLIC | Slice Num |
| 33 | SWING | Swing |
| 34 | TSPD | Track Speed |
| 35 | TLEN | Track Len |
| 36 | PHAS | Track Phase Offset |
| 37 | SPOS | Seq Pos |
| **38** | **TSTR** | **this module** |

Alone, this module pokes the audio PMTR count at `0x400d38a8` from 30 →
**39** so index 38 is selectable, and sinks PMTR **30..37** into `xs_sink`
so those holes do not index off a stock record.

**Shared base-table need.** Every custom PMTR module also wants the
destination `lea` at `0x4000d042`. Two modules cannot each own that site
or the count poke. Before catalogue coexistence, land a base-owned
PMTR-extension table (labels + count + multiplexed lea) in an
owner-reviewed PR; modules then contribute rows instead of patching stock.

## LFO destination (audio)

| what | address | note |
| --- | --- | --- |
| PMTR load | `0x4000d032` | `mvsb a2@(0x1e,d2),d4` |
| destination lea | `0x4000d042` | `lea (0,a0,d4.l*2),a1` → **xs_dest_audio** |
| stock next | `0x4000d046` | stock `cmpi.w #0x7f00,d0` (do **not** rejoin here alone) |
| ColdFire rejoin | `0x4000d04a` | after lea+cmpi; **pad_to=8** detour required |
| dest store | `0x4000d07a` (6 bytes; rejoin `0x4000d080`) | base `mw_lfo_pmtr_store` (MOP-70/72); package must **not** detour — use contribute `after_store` → `xs_on_store` |
| voice record | `a5 = 0x80000110 + 64·t` | track from a5 |
| PMTR count (audio) | `0x400d38a8` | poke 30 → **39** (**fill**) |
| PMTR count (MIDI) | `0x400d4214` (inferred) | optional; v0.1 audio-only |
| PMTR formatter | pointer at descriptor `A[6]` = `0x400d38d8` | grow/label **TSTR** at 38 (**fill**) |

**Hardware (MOP-16, MKII OS 1.40C):** a 4-byte lea-only detour that rejoins at
`0x4000d046` reboots the unit. Use trig-prob’s **pad_to=8** pattern
(lea + `cmpi.w #0x7f00,d0`, jump to `0x4000d04a`). Wired evidence stub is
`unit.s` (index 31 / count 32 for load safety); production path with TSTR=38
lives in `unit.full.s` (now pad_to=8-safe) and is not the USB-verified image.

Index 38 is past the stock 0..29 list, so the lea must be redirected before
stock indexes off the end of a record.

## Live TSTR byte

From poly8 (`polyphony.s`): after the config walk, six SRC SETUP bytes
`(LOOP SLIC LEN RATE TSTR TSNS)` live at `0x80000830 + 72·track`. TSTR is
offset **+4**. Writing the live byte is the intended modulation path for
v0.1.

| what | value |
| --- | --- |
| live block | `0x80000830` |
| stride | 72 |
| TSTR offset | +4 |
| modes | 0 OFF, 1 AUTO, 2 NORM, 3 BEAT (RPCH=4 not LFO-mapped) |
| Part / battery copies | not rewritten in v0.1 (live modulation only) |

## Panel gesture

| what | plan |
| --- | --- |
| Base edit | Stock SRC SETUP → TSTR (no new uiClaim) |
| uiClaims | `[]` |
| Toast | none in v0.1 |

## fill_guards.py checklist

1. Assert OS SHA-256 `164f31224bf61181e3f50e7dec40df9afcae5b16dbf6e4c0d0cc5e986af0a84e`.
2. Print `stock_guard` for:
   - `0x4000d042` length 4 (the lea) or 6 if padded
   - do **not** plan a private `0x4000d07a` jmp — base store + `xs_on_store` (MOP-72)
   - `0x400d38a8` length 4 (count word `30`)
   - PMTR formatter entry / label table span once located
3. Confirm MIDI engine lea offset if audio-only is lifted.
4. Contribute `ot_lfo_pmtr_dest` + `after_store` (no private store Detour).

## Catalog / publish ceiling (MOP-84)

MOP-72 proved live TSTR mode publish under Undo. Keep-safe Undo coexist WAV is
**audibleProven** (mop147 / #119 — onset Δ +1903). That still does **not**
open `sdk/catalog.json` — pin stays **SHUT** (MOP-162 / MOP-113). See
`evidence/catalog-gate-mop84-2026-11-24.md`. Twin without Screen Off softs
UP+NO until Keep returns (MOP-76).

## Still to measure (**fill**)

- Owner-reviewed `tests.qualification` + measured cycles before any catalog
  pin (audible half already landed: mop147); protocol tip retained in
  `evidence/next-audible-fixture-mop107-2026-11-24.md` (MOP-107) — no
  force-list.
- Exact PMTR name table and formatter for appending `TSTR`.
- Whether Part shadow / battery-backed SRC SETUP bytes must also be written
  for p-lock/scene identity (v0.1 live-only).
- Scene-lock map for destinations past 29 (`PARAM_PAGES`).
- Shared base PMTR-extension table (preferred over pairwise conflicts).
- Interaction with Beat Slicer / SNAP / Repitch RPCH (unmeasured).
