# Seq Reset — site plan (OS 1.40C)

Measured facts below come from published octabam docs and existing Modwerk
modules. Spans that need a local OS extraction are marked **fill**. Run:

```sh
python3 sdk/drafts/seq-reset/fill_guards.py --os ~/path/to/section_3_MAIN_OS.bin
```

and paste the printed `stock_guard(...)` lines into `manifest.py`.

## Sibling PMTR allocation (coordinate before listing)

Stock audio PMTR count is **30** (indices 0–29). Draft modules extend it;
only one can own the lea/count until a **base-owned LFO-destination table**
exists. Agreed indices for this family:

| Index | Label | Module / PR |
| --- | --- | --- |
| 30 | PROB | Trig Prob (#3) — keeps 30 |
| **31** | **RST** | **Seq Reset (#4) — this module** |
| 32+ | SWING, SPOS, SLIC, … | Swing (#6) and later — **do not use 31** |

Alone, this module pokes count **30 → 32** and sinks index 30 so a missing
PROB sibling cannot index past the stock voice record. Prefer the shared
table over pairwise lea conflicts.

## Behaviour

| Piece | Mechanism |
| --- | --- |
| Per-track RST word | `sr_rst_w[t]` (LFO destination halfword) |
| Edge memory | `sr_prev[t]` previous high byte |
| LFO mapping | PMTR index **31** = RST; engine store writes `sr_rst_w[t]` |
| Reserved sink | PMTR index 30 → `sr_sink` (PROB reserved) |
| Reset fire | Rising edge high-byte across 64 → clear `0x800064d0[t]` and `0x800064f0[t]` |
| Defaults | Words and prev zero: stock-identical until PMTR=RST or one-shot |
| Manual one-shot | FUNC + TRACK n + YES → reset that track, toast `Tn RST` |

Live value is the high byte of `sr_rst_w[t]` (bits 8–15), the same form
stock LFO stores into destination words (`docs/firmware/LFO.md`). Rising
edge (not level) matches how musicians drive resets from square / RND /
trigged LFO shapes.

## LFO destination (audio)

From `docs/firmware/LFO.md` (octabam):

| what | address | note |
| --- | --- | --- |
| PMTR load | `0x4000d032` | `mvsb a2@(0x1e,d2),d4` |
| destination lea | `0x4000d042` | `lea (0,a0,d4.l*2),a1` → **sr_dest_audio** |
| next stock insn | `0x4000d046` | `cmpi.w #0x7f00,d0` (must be in the displace) |
| continue | `0x4000d04a` | after lea+cmpi (`pad_to=8`; **not** `0x4000d046`) |
| destination store | `0x4000d07a` | base `mw_lfo_pmtr_store` (MOP-70/72); package must **not** detour — contribute `after_store` → `sr_on_store` |
| voice record | `a5 = 0x80000110 + 64·t` | track from a5 |
| PMTR count (audio) | `0x400d38a8` | poke 30 → **32** (**fill** expect) |
| PMTR count (MIDI) | `0x400d4214` (inferred beside WAVE `0x400d4218`) | optional; v0.1 audio-only |
| PMTR formatter | pointer at descriptor `A[6]` = `0x400d38d8` | grow/label RST at 31 (**fill**) |

Destination rule today: `d < 12` → page record word `d`; `d ≥ 12` → voice
record halfword `d − 12`. Indices ≥ 30 are past the stock list, so the lea
must be redirected before stock indexes off the end of a record.

**Conflict:** every sibling that extends PMTR still claims the same lea /
count sites. Do not put out-of-tree ids in `compatibility.conflicts` until
those modules exist in-tree; document the clash here and list them once
catalogued. A base-owned LFO-destination table is the intended fix.

## Sequencer reset target

From `playmodes/INVESTIGATION.md`:

| what | address | note |
| --- | --- | --- |
| audio step-in-pattern counter | `0x800064d0[t]` | cleared on stock restarts (`0x400a29fc` / `0x400a2b0a`) |
| sub-step tick divider | `0x800064f0[t]` | clear so the next tick starts clean |
| MIDI step counter | `0x800064d0[8+t]` | unwired in 0.1.0 |
| master step | `0x800065b2` | left alone (per-track reset only) |

Play Modes remaps the step after the counter is read; clearing the stock
counter to 0 remains the right reset for both NORMAL and remapped modes
(expected; not measured beside Play Modes).

## Panel gesture

| what | plan |
| --- | --- |
| Gesture | FUNC + TRACK n + YES |
| uiClaims | `key:FUNC+TRACK+YES` |
| Toast | stock notifier `0x4005a2b8` |
| Key path | **fill**: TRACK held flag + YES handler |

Play Modes takes TRACK + UP/DOWN. Trig Prob claims FUNC+TRACK+LEVEL.
FUNC+TRACK+YES is believed free (not measured).

## fill_guards.py checklist

1. Assert OS SHA-256 `164f31224bf61181e3f50e7dec40df9afcae5b16dbf6e4c0d0cc5e986af0a84e`.
2. Print `stock_guard` for:
   - `0x4000d042` length **8** (lea + `cmpi.w #0x7f00,d0`; `pad_to=8`)
   - do **not** plan a private `0x4000d07a` jmp — base store + `sr_on_store` (MOP-72)
   - `0x400d38a8` length 4 (count word `30`)
   - PMTR formatter entry / label table span once located
   - YES handler displace once located
3. Confirm MIDI engine lea offset if audio-only is lifted.
4. Wire `Detour` / `Poke` / `TableGrow` lines into `manifest.py` (count → 32,
   label RST at index 31; reserve/blank label at 30 if PROB absent).

## Catalog / publish ceiling (MOP-84)

MOP-72 proved rising-edge `sr_on_store` under Undo. Keep-safe Undo coexist WAV
is **audibleProven** (mop153 / #123 — onset Δ +571). That still does **not**
open `sdk/catalog.json` — pin stays **SHUT** (MOP-162 / MOP-113). See
`evidence/catalog-gate-mop84-2026-11-24.md`. Twin without Screen Off softs
UP+NO until Keep returns (MOP-76).

## Still to measure (**fill**)

- Owner-reviewed `tests.qualification` + measured cycles before any catalog
  pin (audible half already landed: mop153); protocol tip retained in
  `evidence/next-audible-fixture-mop108-2026-11-24.md` (MOP-108) — no
  force-list.
- Exact PMTR name table and formatter for appending `RST` at index 31.
- Whether extended indices need the scene-lock map grown (PARAM_PAGES: destinations 0..29 use scene bytes).
- MIDI-track LFOs and MIDI step counters (v0.1 is audio tracks only).
- Interaction with Play Modes remapped steps (expected fine; verify on unit).
- Whether clearing only `0x800064d0[t]` / `0x800064f0[t]` is enough, or a stock refill `jsr 0x400a536c(t)` is also required mid-play.
