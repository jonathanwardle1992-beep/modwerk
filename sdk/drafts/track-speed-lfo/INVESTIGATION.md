# Track Speed LFO — site plan (OS 1.40C)

Measured facts below come from published octabam docs, Euclid / playmodes
sequencer-record layout, and the sibling LFO-PMTR drafts. Spans that need
a local OS extraction are marked **fill**. Run:

```sh
python3 sdk/drafts/track-speed-lfo/fill_guards.py --os ~/path/to/section_3_MAIN_OS.bin
```

and paste the printed `stock_guard(...)` lines into `manifest.py`.

## Behaviour

| Piece | Mechanism |
| --- | --- |
| Per-track scale | Stock pattern track byte at `tr+0x51` (0..6; UI 2X..1/8X) |
| LFO mapping | PMTR index **34** = **TSPD**; engine store writes `ts_spd_w[t]` |
| Publish | After store: high byte → `(hi * 7) >> 7` → clamp 0..6 → track byte |
| Sync | When `ts_dirty[t]` is clear, shadow ← `(index * 127) / 6` |
| Defaults | Follow the project’s existing track scale; no new DRAM base editor |
| Manual edit | Stock **SCALE** page (PER TRACK mode for per-track effect) |

Live amount is the high byte of `ts_spd_w[t]` (bits 8–15), the same form
stock LFO stores into destination words.

## PMTR index assignment (coordinated map)

| Index | Label | Module |
| --- | --- | --- |
| 30 | PROB | Trig Prob |
| 31 | RST | Seq Reset |
| 32 | SLIC | Slice (sibling) |
| 33 | SWING | Swing LFO |
| **34** | **TSPD** | **Track Speed LFO (this)** |

This module takes **34** (≥34 per coordinator map). Alone, the count word at
`0x400d38a8` must grow from stock **30** to at least **35**, which leaves
holes at 30..33. The unit sinks PMTR 30..33 into `ts_sink` so dialing those
holes does not index off a stock record.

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
| destination lea+cmpi | `0x4000d042` (pad_to=8) | → **ts_dest_audio**; rejoin `0x4000d04a` (not `0x4000d046`) |
| dest store | `0x4000d07a` (6 B) | base `mw_lfo_pmtr_store` (MOP-70/71); package must **not** detour — use contribute `after_store` → `ts_on_store` |
| voice record | `a5 = 0x80000110 + 64·t` | track from a5 |
| PMTR count (audio) | `0x400d38a8` | poke 30 → **35** when alone (guard filled) |
| PMTR count (MIDI) | `0x400d4214` (inferred) | optional; v0.1 audio-only |
| PMTR formatter | `0x4003bf64` (pad_to=8) | → **ts_format** prints **TSPD** at 34 (guard filled) |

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

Euclid’s post-LFO frame hook owns `0x4000d562`. MOP-71 wires contribute
`after_store` → `ts_on_store` so publish runs only when the base store hits
TSPD words — do not claim `0x4000d07a` from the package. A future base
`ev_after_lfo` remains useful if more modules need a post-LFO pass.

## Panel / UI claims

| what | plan |
| --- | --- |
| Base edit | Stock SCALE page (no new gesture) |
| uiClaims | `[]` |
| Modulation | LFO SETUP → PMTR = TSPD |
| PER TRACK | Per-track publish is audible when scale mode is PER TRACK; under NORMAL the pattern scale still wins until the musician switches (documented limit) |

## Catalog / publish ceiling (MOP-84 / MOP-137)

MOP-71 proved `ts_on_store` → `tr+0x51` under Undo. MOP-127 Keep-safe Undo
coexist WAV is **audibleProven** (onset Δ +574; peaks/ZC near-null; rate
colour weak). That does **not** open `sdk/catalog.json` — pin still needs
`tests.qualification` + owner review (stronger PER-TRACK rate/ZC if
required). See `evidence/catalog-gate-mop84-2026-11-24.md` and hub
[MOP-113](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#catalog-gate-checklist-mop-113).
Twin without Screen Off softs UP+NO until Keep returns (MOP-76).

## Still to measure (**fill**)

- Owner-reviewed `tests.qualification` / measured cycles before any catalog
  pin (audible half landed as mop127; SCALE→PER TRACK panel step not
  separately verified; no force-list).
- Whether indices past 29 need the scene-lock map extended.
- MIDI-track LFOs / MIDI scale byte at +0x29 (v0.1 audio only).
- Whether publishing should auto-switch SCALE mode to PER TRACK (deliberate stock-flow change; not done in 0.1.0).
- Interaction with Play Modes remapped steps and Euclid while both are installed.
