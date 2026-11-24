# Swing LFO — site plan (OS 1.40C)

Measured facts below come from published octabam docs, Euclid’s sequencer-record
layout and sibling LFO-PMTR drafts. Spans that need a local OS extraction are
marked **fill**. Run:

```sh
python3 sdk/drafts/swing-lfo/fill_guards.py --os ~/path/to/section_3_MAIN_OS.bin
```

and paste the printed `stock_guard(...)` lines into `manifest.py`.

## Draft PMTR index assignment

Stock audio PMTR count is **30** (indices 0..29). New destinations claim the
next free indices. **Do not reuse** a sibling’s index.

| Index | Label | Module | PR (draft) |
| --- | --- | --- | --- |
| 30 | PROB | `trig-prob` | [#3](https://github.com/jonathanwardle1992-beep/modwerk/pull/3) |
| 31 | RST | `seq-reset` | [#4](https://github.com/jonathanwardle1992-beep/modwerk/pull/4) |
| 32 | SLIC | `slice-num` | [#7](https://github.com/jonathanwardle1992-beep/modwerk/pull/7) |
| **33** | **SWING** | **`swing-lfo` (this module)** | [#6](https://github.com/jonathanwardle1992-beep/modwerk/pull/6) |
| ≥ 34 | — | next free | — |

Alone, this module must poke the audio PMTR count at `0x400d38a8` from 30 to
**at least 34** so index 33 is in range. Selecting several of these modules
still collides on that count poke until a **base-owned LFO-destination table**
owns growth; index uniqueness alone is not enough for USB/card co-install.

## Behaviour

| Piece | Mechanism |
| --- | --- |
| Per-track swing | Stock pattern track byte at `tr+0x52` (0..30; UI shows 50..80) |
| LFO mapping | PMTR index **33** = **SWING**; engine store writes `sw_swing_w[t]` |
| Publish | After store (preferred) or on demand: high byte clamped → track byte |
| Sync | When `sw_dirty[t]` is clear, shadow ← track byte (menu stays authoritative) |
| Defaults | Follow the project’s existing track swing; no new DRAM base editor |
| Manual edit | Stock **TRACK TRIG EDIT → SWING** / **SWING ALL** |

Live amount is the high byte of `sw_swing_w[t]` (bits 8–15), the same form
stock LFO stores into destination words. Values above 30 clamp on publish.

## LFO destination (audio)

| what | address | note |
| --- | --- | --- |
| PMTR load | `0x4000d032` | `mvsb a2@(0x1e,d2),d4` |
| destination lea+cmpi | `0x4000d042` | 8 bytes; pad_to=8 → **sw_dest_audio** |
| continue | `0x4000d04a` | after displaced `cmpi.w #0x7f00,d0` (4-byte lea-only rejoin at `0x4000d046` **reboots**) |
| dest store | `0x4000d07a` (6 bytes; rejoin `0x4000d080`) | base `mw_lfo_pmtr_store` (MOP-70/71); package must **not** detour — use contribute `after_store` → `sw_on_store` |
| voice record | `a5 = 0x80000110 + 64·t` | track from a5 |
| PMTR count (audio) | `0x400d38a8` | poke 30 → **≥ 34** for index 33 (**fill**) |
| PMTR count (MIDI) | `0x400d4214` (inferred) | optional; v0.1 audio-only |
| PMTR formatter | pointer at descriptor `A[6]` = `0x400d38d8` | grow/label **SWING** at index 33 (**fill**) |

Index 33 is past the stock 0..29 list, so the lea must be redirected before
stock indexes off the end of a record.

## Track swing record

From Euclid `control.c` / EXTERNAL.md §9.3:

| what | value |
| --- | --- |
| bank blob | `0x400e21e0` |
| bank stride | 635712 |
| pattern stride | 36568 |
| track stride | 2330 |
| live bank / pattern | `0x800065bd` / `0x800065be` |
| swing amount | track + `0x52` (byte, 0..30) |
| swing masks | track + `0x40` / `0x44` (unchanged; not LFO targets in v0.1) |

## Publish without fighting Euclid

Euclid’s post-LFO frame hook owns `0x4000d562`. MOP-71 wires contribute
`after_store` → `sw_on_store` so publish runs only when the base store hits
SWING words — do not claim `0x4000d07a` from the package. A future base
`ev_after_lfo` remains useful if more modules need a post-LFO pass.

## Panel / UI claims

| what | plan |
| --- | --- |
| Base edit | Stock TRACK TRIG EDIT → SWING (no new gesture) |
| uiClaims | `[]` |
| Modulation | LFO SETUP → PMTR = SWING |

## Catalog / publish ceiling (MOP-84 / MOP-137)

MOP-71 proved `sw_on_store` → `tr+0x52` under Undo. MOP-125 Keep-safe Undo
coexist WAV is **audibleProven** (onset Δ +2113; peaks near-null). That
does **not** open `sdk/catalog.json` — pin still needs
`tests.qualification` + owner review. See
`evidence/catalog-gate-mop84-2026-11-24.md` and hub
[MOP-113](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#catalog-gate-checklist-mop-113).
Twin without Screen Off softs UP+NO until Keep returns (MOP-76).

## Still to measure (**fill**)

- Owner-reviewed `tests.qualification` / measured cycles before any catalog
  pin (audible half landed as mop125; no force-list).
- PMTR name table / formatter for appending `SWING` at index 33.
- Whether indices ≥ 30 need the scene-lock map extended.
- MIDI-track LFOs (v0.1 is audio tracks only).
- Interaction of published swing with Play Modes remapped steps and with
  Euclid’s own swing reader while both are installed (store-hook path should
  allow both).
