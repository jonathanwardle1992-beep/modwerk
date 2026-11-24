# Track Phase Offset — site plan (OS 1.40C)

Measured facts below come from published octabam `docs/firmware/LFO.md`
and Modwerk `playmodes/INVESTIGATION.md`. Spans that need a local OS
extraction are marked **fill**. Run:

```sh
python3 sdk/drafts/track-phase-offset/fill_guards.py --os ~/path/to/section_3_MAIN_OS.bin
```

and paste the printed `stock_guard(...)` lines into `manifest.py`.

## Draft PMTR map (do not collide)

| Index | Label | Module | Notes |
| --- | --- | --- | --- |
| 30 | PROB | trig-prob | |
| 31 | RST | seq-reset | |
| 32 | SLIC | slice-num | |
| 33 | SWING | swing-lfo | |
| 34 | TSPD | track-speed | PR #9 owns 34 |
| 35 | TLEN | track-length (sibling) | |
| **36** | **PHAS** | **track-phase-offset** | **this module** |
| 37 | SPOS | seq-pos | |
| ≥ 38 | — | next free | — |

Alone: poke audio PMTR count `0x400d38a8` from 30 → **≥ 37**. Co-install
still collides on that poke and the destination lea until a base-owned
LFO-destination table owns growth.

## Behaviour

| Piece | Mechanism |
| --- | --- |
| Per-track PHAS | `po_base[t]` (panel) and `poff_w[t]` (LFO destination halfword) |
| LFO mapping | PMTR index **36** = PHAS; engine store writes `poff_w[t]` |
| Apply | After stock schedules fire time `0x80001904[t]`, add signed offset |
| Encoding | High byte 0..127; signed = value − 64 (−64..+63); default 64 = 0 |
| Units | Provisional sub-step ticks (scale table `0x400aba50`); confirm on unit |
| Manual edit | FUNC + TRACK n + encoder A → clamp base, toast `Tn PHAS ±nn` |

Live value is the high byte of `poff_w[t]` (bits 8–15), the same form
stock LFO stores into destination words (`LFO.md`).

OS 1.40C has no stock UI “track phase offset” knob. This module adds one
as DRAM state and an LFO destination; it does not remap sample STRT,
per-step micro-timing alone, or LFO waveform phase.

## LFO destination (audio)

Hardware (MOP-16): displace **8** bytes at `0x4000d042` (`lea` + `cmpi.w #0x7f00,d0`)
and rejoin at **`0x4000d04a`**. A 4-byte lea-only detour rejoining at `0x4000d046`
reboots this unit. Linked `unit.s` follows that pad_to=8 pattern for **PHAS=36**,
sinking 30..35 when alone; count poke `0x400d38a8` → **37**.

From octabam `LFO.md`:

| what | address | note |
| --- | --- | --- |
| PMTR load | `0x4000d032` | `mvsb a2@(0x1e,d2),d4` |
| destination lea+cmpi | `0x4000d042` | 8-byte pad → **po_dest_audio** |
| continue | `0x4000d04a` | after lea+cmpi (4-byte/`0x4000d046` reboots) |
| voice record | `a5 = 0x80000110 + 64·t` | track from a5 |
| PMTR count (audio) | `0x400d38a8` | poke 30 → **≥37** (**fill** expect) |
| PMTR count (MIDI) | `0x400d4214` (inferred beside WAVE `0x400d4218`) | optional; v0.1 audio-only |
| PMTR formatter | pointer at descriptor `A[6]` = `0x400d38d8` | grow/label PHAS at **36** (**fill**) |

Destination rule today: `d < 12` → page record word `d`; `d ≥ 12` → voice
record halfword `d − 12`. Index ≥ 30 is past the stock 0..29 list, so the
lea must be redirected for PHAS=36 before stock indexes off the documented
list.

**Conflict:** Every sibling that extends PMTR also claims this lea and the
count poke. Declare `compatibility.conflicts: ["trig-prob"]` (and treat
other extenders the same once listed). A base-owned PMTR-extend event is
the intended shared fix; do not stack patches.

## Fire-time apply

| what | address | note |
| --- | --- | --- |
| step handler | `0x4009d1e8` | schedules fire time; playmodes |
| fire time per track | `0x80001904[t]` | **po_fire** adds signed offset (**fill** width/rejoin) |
| sub-step divider | `0x800064f0[t]` | alternative bias site if fire-time width disagrees |
| step-in-pattern | `0x800064d0[t]` | do not steal for MOP-6 seq-reset coexistence without review |
| trig-timing dispatcher | `0x400a3ca4..0x400a3ecc` | alternate apply window |

v0.1 prefers biasing the scheduled fire time so micro-timing, swing and
Play Modes’ remapped step still run, then the offset delays or advances
when that step sounds. Confirm register ABI and displace length with
`fill_guards.py` / `ot_emu --pcwatch`.

## Relation to base `ev_audio_step` (MOP-99)

MOP-92 / #68 prefers a base-owned `ev_audio_step` remapper list for the
Play Modes / Seq Pos clash on tick site `0x400a2d6a`. **PHAS does not join
that remapper list** — it Detours a distinct fire-time store at
`0x400a2e12` and consumes the post-remap schedule. Design note:
`evidence/audio-step-remapper-relation-mop99-2026-11-24.md`. A future
base-owned fire-time contrib (not the remapper list) is optional later
hygiene; not required for PHAS to coexist with `ev_audio_step`. after_store
hygiene remains MOP-89 / MOP-74 `po_on_store` (not NULL).

## Panel gesture

| what | plan |
| --- | --- |
| Gesture | FUNC + TRACK n + encoder A |
| uiClaims | `key:FUNC+TRACK+A` |
| Toast | stock notifier `0x4005a2b8` (apply-scene / mute-modes) |
| Key path | **fill**: TRACK held flag + A encoder handler |

Trig Prob claims `key:FUNC+TRACK+LEVEL`. Play Modes claims TRACK+UP/DOWN.
FUNC+TRACK+A is believed free on the main screen (not measured).

## fill_guards.py checklist

1. Assert OS SHA-256 `164f31224bf61181e3f50e7dec40df9afcae5b16dbf6e4c0d0cc5e986af0a84e`.
2. Print `stock_guard` for:
   - `0x4000d042` length 4 (the lea) or 6 if padded
   - `0x400d38a8` length 4 (count word `30` → poke ≥37)
   - fire-time / step-handler displace once the exact instruction is named
   - PMTR formatter entry / label table span for index **36** once located
   - FUNC+TRACK+A handler once located
3. Confirm MIDI engine lea offset if audio-only is lifted.
4. Wire `Detour` / `Poke` / `TableGrow` lines into `manifest.py`.

## Catalog / publish ceiling (MOP-83)

MOP-74 proved bias magnitude under Undo (broadcast + probe counters).
Keep-safe Undo coexist WAV is **audibleProven** (mop154 / #126 — onset Δ
+707). That still does **not** open `sdk/catalog.json` — pin stays **SHUT**
(MOP-162 / MOP-113). Keep-safe protocol tip (peeks + WAV plan):
`evidence/next-audible-fixture-mop109-2026-11-24.md` (MOP-109; elevates
MOP-89 sketch). Catalog ceiling:
`evidence/catalog-gate-mop83-2026-11-24.md`. Twin without Screen Off softs
UP+NO until Keep returns (MOP-76).

Manifest / verify / octamod summaries must say `after_store` → `po_on_store`
(MOP-74), not the pre-MOP-74 `NULL` line (hygiene fixed MOP-89).

## Still to measure (**fill**)

- Owner-reviewed `tests.qualification` + measured cycles before any catalog
  pin (audible half already landed: mop154); protocol tip retained in
  `evidence/next-audible-fixture-mop109-2026-11-24.md` (MOP-109) — no
  force-list.
- Exact PMTR name table and formatter for appending `PHAS` at index 36.
- Fire-time word width (word vs long) and the precise instruction after
  stock writes `0x80001904[t]`.
- Musical scale: ±63 sub-step ticks vs ±23 micro-timing units vs a
  fraction of one track step at the current scale.
- Whether indices ≥ 30 need the scene-lock map extended (PARAM_PAGES:
  destinations 0..29 use scene bytes).
- PLAY / STOP / pattern-change re-base policy for a live non-zero offset.
- MIDI-track LFOs (v0.1 is audio tracks only).
- Coexistence plan with the PMTR family via a base PMTR-extend event.
- Optional owner PR for base `ev_fire_time` (or equivalent) so PHAS can drop
  the private `0x400a2e12` Detour — separate from `ev_audio_step` remappers.
