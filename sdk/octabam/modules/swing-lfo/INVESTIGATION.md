# Swing LFO — site plan (OS 1.40C)

Measured facts below come from published octabam docs, Euclid’s sequencer-record
layout and the Trig Prob draft’s LFO PMTR notes. Spans that need a local OS
extraction are marked **fill**. Run:

```sh
python3 sdk/octabam/modules/swing-lfo/fill_guards.py --os ~/path/to/section_3_MAIN_OS.bin
```

and paste the printed `stock_guard(...)` lines into `manifest.py`.

## Behaviour

| Piece | Mechanism |
| --- | --- |
| Per-track swing | Stock pattern track byte at `tr+0x52` (0..30; UI shows 50..80) |
| LFO mapping | PMTR index 30 = **SWING**; engine store writes `sw_swing_w[t]` |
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
| destination lea | `0x4000d042` | `lea (0,a0,d4.l*2),a1` → **sw_dest_audio** |
| continue | `0x4000d046` | after the lea |
| dest store | **fill** after `0x4000d046` | halfword store via `a1` → **sw_after_store** |
| voice record | `a5 = 0x80000110 + 64·t` | track from a5 |
| PMTR count (audio) | `0x400d38a8` | poke 30 → 31 (**fill**) |
| PMTR count (MIDI) | `0x400d4214` (inferred) | optional; v0.1 audio-only |
| PMTR formatter | pointer at descriptor `A[6]` = `0x400d38d8` | grow/label **SWING** (**fill**) |

Index 30 is past the stock 0..29 list, so the lea must be redirected before
stock indexes off the end of a record. **Trig Prob** wants the same index for
**PROB**. This branch cannot yet list `compatibility.conflicts: ["trig-prob"]`
because that folder is not on `main`; add the conflict (or split indices)
before both are catalogued.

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

Euclid’s post-LFO frame hook owns `0x4000d562`. Prefer wiring **sw_after_store**
to the LFO destination store so publish runs only when PMTR=SWING and does not
collide with that site. A future base `ev_after_lfo` (or similar) remains the
right shared fix if more modules need a post-LFO pass.

## Panel / UI claims

| what | plan |
| --- | --- |
| Base edit | Stock TRACK TRIG EDIT → SWING (no new gesture) |
| uiClaims | `[]` |
| Modulation | LFO SETUP → PMTR = SWING |

## Still to measure (**fill**)

- Exact halfword store after `0x4000d046` (opcode, length, rejoin).
- PMTR name table / formatter for appending `SWING`.
- Whether index 30 needs the scene-lock map extended.
- MIDI-track LFOs (v0.1 is audio tracks only).
- Interaction of published swing with Play Modes remapped steps and with
  Euclid’s own swing reader while both are installed (store-hook path should
  allow both).
