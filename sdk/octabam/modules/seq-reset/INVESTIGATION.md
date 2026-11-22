# Seq Reset — site plan (OS 1.40C)

Measured facts below come from published octabam docs and existing Modwerk
modules. Spans that need a local OS extraction are marked **fill**. Run:

```sh
python3 sdk/octabam/modules/seq-reset/fill_guards.py --os ~/path/to/section_3_MAIN_OS.bin
```

and paste the printed `stock_guard(...)` lines into `manifest.py`.

## Behaviour

| Piece | Mechanism |
| --- | --- |
| Per-track RST word | `sr_rst_w[t]` (LFO destination halfword) |
| Edge memory | `sr_prev[t]` previous high byte |
| LFO mapping | PMTR index 30 = RST; engine store writes `sr_rst_w[t]` |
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
| continue | `0x4000d046` | after the lea |
| destination store | `0x4000d07a` | `movew d0,a1@` → **sr_lfo_store** watch |
| voice record | `a5 = 0x80000110 + 64·t` | track from a5 |
| PMTR count (audio) | `0x400d38a8` | poke 30 → 31 (**fill** expect) |
| PMTR count (MIDI) | `0x400d4214` (inferred beside WAVE `0x400d4218`) | optional; v0.1 audio-only |
| PMTR formatter | pointer at descriptor `A[6]` = `0x400d38d8` | grow/label RST (**fill**) |

Destination rule today: `d < 12` → page record word `d`; `d ≥ 12` → voice
record halfword `d − 12`. Index 30 is past the stock 0..29 list, so the
lea must be redirected before stock indexes off the end of a record.

**Conflict:** Trig Prob claims the same lea / count for **PROB** at index
30. Declare `conflicts: ["trig-prob"]` until a base-owned LFO-destination
table assigns distinct indices.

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
   - `0x4000d042` length 4 (the lea) or 6 if padded
   - `0x4000d07a` length enough for a 6-byte jmp displace (confirm insn span)
   - `0x400d38a8` length 4 (count word `30`)
   - PMTR formatter entry / label table span once located
   - YES handler displace once located
3. Confirm MIDI engine lea offset if audio-only is lifted.
4. Wire `Detour` / `Poke` / `TableGrow` lines into `manifest.py`.

## Open questions

- Exact PMTR name table and formatter for appending `RST`.
- Whether index 30 needs the scene-lock map extended (PARAM_PAGES: destinations 0..29 use scene bytes).
- MIDI-track LFOs and MIDI step counters (v0.1 is audio tracks only).
- Interaction with Play Modes remapped steps (expected fine; verify on unit).
- Whether clearing only `0x800064d0[t]` / `0x800064f0[t]` is enough, or a stock refill `jsr 0x400a536c(t)` is also required mid-play.
