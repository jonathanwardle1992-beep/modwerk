# Track Speed LFO — site plan (OS 1.40C)

Measured facts below come from published octabam docs, Euclid / playmodes
sequencer-record layout, and the sibling LFO-PMTR drafts. Spans that need
a local OS extraction are marked **fill**. Run:

```sh
python3 sdk/octabam/modules/track-speed-lfo/fill_guards.py --os ~/path/to/section_3_MAIN_OS.bin
```

and paste the printed `stock_guard(...)` lines into `manifest.py`.

## Behaviour

| Piece | Mechanism |
| --- | --- |
| Per-track scale | Stock pattern track byte at `tr+0x51` (0..6; UI 2X..1/8X) |
| LFO mapping | PMTR index **31** = **TSPD**; engine store writes `ts_spd_w[t]` |
| Publish | After store: high byte → `(hi * 7) >> 7` → clamp 0..6 → track byte |
| Sync | When `ts_dirty[t]` is clear, shadow ← `(index * 127) / 6` |
| Defaults | Follow the project’s existing track scale; no new DRAM base editor |
| Manual edit | Stock **SCALE** page (PER TRACK mode for per-track effect) |

Live amount is the high byte of `ts_spd_w[t]` (bits 8–15), the same form
stock LFO stores into destination words.

## PMTR index assignment (non-collision)

| Module (draft) | Claimed index | Label |
| --- | --- | --- |
| Trig Prob (#3) | 30 | PROB |
| Seq Reset (#4) | 30 | RST |
| Seq Pos (#5) | 30 | SPOS |
| Swing LFO (#6) | 30 | SWING |
| **Track Speed LFO (this)** | **31** | **TSPD** |

Index 30 is already over-subscribed across sibling drafts. This module
takes **31** so its label does not collide. That forces the count word at
`0x400d38a8` from stock **30** to at least **32** when this module is
installed alone, which leaves a hole at index 30. The unit sinks PMTR=30
into `ts_sink` so dialing through the hole does not index off a stock
record.

**Shared base-table need.** Several modules cannot each poke the same
count word and detour the same lea without a last-writer-wins clash. The
intended fix is a base-owned PMTR extension table / lea multiplexer
(owner-reviewed PR): modules contribute `(index, label, dest word)` rows;
the base owns `0x4000d042` and `0x400d38a8`. Until that lands, only one
extension module should be selected in a remix, or modules that share the
sites must declare `compatibility.conflicts`. Do not silently stack pokes.

## LFO destination (audio)

| what | address | note |
| --- | --- | --- |
| PMTR load | `0x4000d032` | `mvsb a2@(0x1e,d2),d4` |
| destination lea | `0x4000d042` | `lea (0,a0,d4.l*2),a1` → **ts_dest_audio** |
| continue | `0x4000d046` | after the lea |
| dest store | **fill** after `0x4000d046` | halfword store via `a1` → **ts_after_store** |
| voice record | `a5 = 0x80000110 + 64·t` | track from a5 |
| PMTR count (audio) | `0x400d38a8` | poke 30 → **32** when alone (**fill**) |
| PMTR count (MIDI) | `0x400d4214` (inferred) | optional; v0.1 audio-only |
| PMTR formatter | pointer at descriptor `A[6]` = `0x400d38d8` | grow/label **TSPD** at 31 (**fill**) |

## Track scale record

From Euclid `control.c` / playmodes `adapter.c`:

| what | value |
| --- | --- |
| bank blob | `0x400e21e0` |
| bank stride | 635712 |
| pattern stride | 36568 |
| track stride | 2330 |
| live bank / pattern | `0x800065bd` / `0x800065be` |
| track scale index | track + `0x51` (byte, 0..6) |
| pattern scale (NORMAL) | pattern + `0x8e54` |
| scale mode | pattern + `0x8e55` (0 = NORMAL, non-zero = PER TRACK) |
| scale names | 2X, 3/2X, 1X, 3/4X, 1/2X, 1/4X, 1/8X |

Ticks per step (stock `0x400aba50`, as Euclid): `{3,4,6,8,12,24,48}`.

## Publish without fighting Euclid

Euclid’s post-LFO frame hook owns `0x4000d562`. Prefer wiring
**ts_after_store** to the LFO destination store so publish runs only when
PMTR=TSPD. A future base `ev_after_lfo` remains the right shared fix.

## Panel / UI claims

| what | plan |
| --- | --- |
| Base edit | Stock SCALE page (no new gesture) |
| uiClaims | `[]` |
| Modulation | LFO SETUP → PMTR = TSPD |
| PER TRACK | Per-track publish is audible when scale mode is PER TRACK; under NORMAL the pattern scale still wins until the musician switches (documented limit) |

## Still to measure (**fill**)

- Exact halfword store after `0x4000d046` (opcode, length, rejoin).
- PMTR name table / formatter for appending `TSPD` at index 31.
- Whether indices past 29 need the scene-lock map extended.
- MIDI-track LFOs / MIDI scale byte at +0x29 (v0.1 audio only).
- Whether publishing should auto-switch SCALE mode to PER TRACK (deliberate stock-flow change; not done in 0.1.0).
- Interaction with Play Modes remapped steps and Euclid while both are installed.
