# Trig Prob — site plan (OS 1.40C)

Measured facts below come from published octabam docs and existing Modwerk
modules. Spans that need a local OS extraction are marked **fill**. Run:

```sh
python3 sdk/drafts/trig-prob/fill_guards.py --os ~/path/to/section_3_MAIN_OS.bin
```

and paste the printed `stock_guard(...)` lines into `manifest.py`.

## Behaviour

| Piece | Mechanism |
| --- | --- |
| Per-track PROB | `tp_base[t]` (panel) and `tp_prob_w[t]` (LFO destination halfword) |
| LFO mapping | PMTR index 30 = PROB; engine store writes `tp_prob_w[t]` |
| Fire gate | On new trig, roll 0..127; drop when `roll >= live_prob` |
| Defaults | 127 (100%): stock-identical until edited or modulated |
| Manual edit | FUNC + TRACK n + LEVEL → clamp base, toast `Tn PROB xx%` |

Live probability is the high byte of `tp_prob_w[t]` (bits 8–15), the same
form stock LFO stores into destination words (`docs/firmware/LFO.md`).

## LFO destination (audio)

From `docs/firmware/LFO.md` (octabam):

| what | address | note |
| --- | --- | --- |
| PMTR load | `0x4000d032` | `mvsb a2@(0x1e,d2),d4` |
| destination lea | `0x4000d042` | `lea (0,a0,d4.l*2),a1` → **tp_dest_audio** |
| continue | `0x4000d046` | after the lea |
| voice record | `a5 = 0x80000110 + 64·t` | track from a5 |
| PMTR count (audio) | `0x400d38a8` | poke 30 → 31 (**fill** expect) |
| PMTR count (MIDI) | `0x400d4214` (inferred beside WAVE `0x400d4218`) | optional; v0.1 audio-only |
| PMTR formatter | pointer at descriptor `A[6]` = `0x400d38d8` | grow/label PROB (**fill**) |

Destination rule today: `d < 12` → page record word `d`; `d ≥ 12` → voice
record halfword `d − 12`. Index 30 is past the stock 0..29 list, so the
lea must be redirected before stock indexes off the end of a record.

## Trig gate

| what | address | note |
| --- | --- | --- |
| new-trig voice starter | `0x40006844` | mute-modes `mt_trig`; **tp_trig** |
| condition tester | `0x400a5164` | playmodes investigation; alternative if an event lands |
| step fire | `0x4009d1e8` | derives trig/condition/locks from step |

v0.1 uses the voice-starter site and **conflicts with mute-modes** until a
base-owned `ev_trig_gate` (or similar) exists. Prefer proposing that event
in a separate owner-reviewed PR rather than stacking patches.

Also **conflicts with FM Synth (`synth`)**: its `po_lfo3b` detour at
`0x4000d03e` (pad 8) covers into `0x4000d042`, the audio LFO destination lea
this module needs. Measured on hardware 22 Nov 2026 (loader refusal 3 until
FM Synth was removed). A base-owned LFO-destination hook would clear both
overlaps.

## Panel gesture

| what | plan |
| --- | --- |
| Gesture | FUNC + TRACK n + LEVEL |
| uiClaims | `key:FUNC+TRACK+LEVEL` |
| Toast | stock notifier `0x4005a2b8` (apply-scene) |
| Key path | **fill**: TRACK held flag + LEVEL encoder handler |

Play Modes already takes TRACK + UP/DOWN. FUNC+TRACK+LEVEL is believed
free on the main screen (not measured).

## fill_guards.py checklist

1. Assert OS SHA-256 `164f31224bf61181e3f50e7dec40df9afcae5b16dbf6e4c0d0cc5e986af0a84e`.
2. Print `stock_guard` for:
   - `0x4000d042` length 4 (the lea) or 6 if padded
   - `0x40006844` length 6 (confirm mute-modes' known hash)
   - `0x400d38a8` length 4 (count word `30`)
   - PMTR formatter entry / label table span once located
   - LEVEL handler displace once located
3. Confirm MIDI engine lea offset if audio-only is lifted.
4. Wire `Detour` / `Poke` / `TableGrow` lines into `manifest.py`.

## Open questions

- Exact PMTR name table and formatter for appending `PROB`.
- Whether index 30 needs the scene-lock map extended (PARAM_PAGES: destinations 0..29 use scene bytes).
- MIDI-track LFOs and MIDI trigs (v0.1 is audio tracks only).
- Interaction with Play Modes' remapped steps (probability should follow the played step's fire, not the raw step).

## MOP-31 hardware finding (23 Nov 2026, Keep-safe Undo)

Private package `55863a3f…` on twin `a7227df2…` (no Accept):

- Live poke `@0x400d38a8` reads `0000001f` (31); formatter `@0x4003bf64` is
  detoured (repitch-ABI `tp_format` for value 30 → `"PROB"`).
- LFO SETUP encoder A still wraps at stock max: on-screen **DEL SEND** then
  **SRC PTCH**. Index 30 never selected; PROB label not observed.
- Stock A[6] is a page-classifier (not a WAVE flat label table). DejaVu’s
  WAVE pattern (count + in-place `moveq` clamp + icon bound) does not map
  1:1; PMTR’s display path already has `moveq #31`, and that does not raise
  the dial ceiling past 29.
- **Gap:** SETUP encoder cardinality for PMTR is still stock despite the
  count poke. Needs a found second clamp site or a base-owned LFO PMTR
  extension table before PROB is selectable on SETUP.
