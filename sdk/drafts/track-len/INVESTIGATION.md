# Track Len — site plan (OS 1.40C)

Measured facts below come from published octabam docs and existing Modwerk
modules (Play Modes length readers, Trig Prob / Seq Reset / Seq Pos PMTR
drafts). Spans that need a local OS extraction are marked **fill**. Run:

```sh
python3 sdk/drafts/track-len/fill_guards.py --os ~/path/to/section_3_MAIN_OS.bin
```

and paste the printed `stock_guard(...)` lines into `manifest.py`.

## Behaviour

| Piece | Mechanism |
| --- | --- |
| Per-track TLEN | `tl_len_w[t]` halfword (LFO destination; knob in bits 8–15) |
| Apply enable | `tl_en[t]`; 0 = leave stock length alone |
| Saved length | `tl_saved[t]` captured on first arm; restored by FUNC+TRACK+NO |
| Map | high byte `v` → length `1 + (v >> 1)` clamped to 1..64 |
| Write | PER TRACK: `pattern + t·0x91a + 0x50`; NORMAL: `pattern + 0x8e53` |
| LFO mapping | PMTR index **35** = TLEN |
| Defaults | enable off → stock-identical until edited or an LFO targets TLEN |
| Manual edit | FUNC+TRACK+LEVEL → set / enable; FUNC+TRACK+NO → restore / disable |

Live length address is the high byte of `tl_len_w[t]` (bits 8–15), the same
form stock LFO stores into destination words (`docs/firmware/LFO.md`).

## PMTR index coordination

Agreed draft-family map (TLEN must be **≥35**):

| Index | Label | Module / draft |
| --- | --- | --- |
| 0..29 | stock destinations | stock |
| 30 | PROB | Trig Prob |
| 31 | RST | Seq Reset |
| 32 | SLIC | (slice sibling) |
| 33 | SWING | (swing sibling) |
| 34 | TSPD | (track-speed sibling) |
| **35** | **TLEN** | **this module** |

Alone, this module still needs the audio PMTR count at `0x400d38a8` poked
from 30 → **36** so index 35 is selectable (30..34 stay vacant unless
siblings fill them).

**Shared base-table need.** Every custom PMTR module also wants the
destination `lea` at `0x4000d042`. Two modules cannot each own that site
or the count poke. Before catalogue coexistence, land a base-owned
PMTR-extension table (labels + count + multiplexed lea) in an
owner-reviewed PR; modules then contribute rows instead of patching stock.

## LFO destination (audio)

| what | address | note |
| --- | --- | --- |
| PMTR load | `0x4000d032` | `mvsb a2@(0x1e,d2),d4` |
| destination lea | `0x4000d042` | `lea (0,a0,d4.l*2),a1` → **tl_dest_audio** |
| stock next | `0x4000d046` | stock `cmpi.w #0x7f00,d0` (do **not** rejoin here alone) |
| ColdFire rejoin | `0x4000d04a` | after lea+cmpi; **pad_to=8** detour required |
| dest store | `0x4000d07a` (6 bytes; rejoin `0x4000d080`) | base `mw_lfo_pmtr_store` (MOP-70/72); package must **not** detour — use contribute `after_store` → `tl_on_store` |
| voice record | `a5 = 0x80000110 + 64·t` | track from a5 |
| PMTR count (audio) | `0x400d38a8` | poke 30 → 36 alone; evidence stub used 32 |
| PMTR formatter | pointer at descriptor `A[6]` = `0x400d38d8` | grow/label TLEN (**fill**) |

**Hardware (MOP-16, MKII OS 1.40C):** a 4-byte lea-only detour that rejoins at
`0x4000d046` reboots the unit. Use trig-prob’s **pad_to=8** pattern
(lea + `cmpi.w #0x7f00,d0`, jump to `0x4000d04a`). Wired evidence stub is
`unit.s` (index 31 / count 32 for load safety); production path with TLEN=35
lives in `unit.full.s` (now pad_to=8-safe) and is not the USB-verified image.

Destination rule today: `d < 12` → page record word `d`; `d ≥ 12` → voice
record halfword `d − 12`. Index 35 is past the stock 0..29 list, so the
lea must be redirected before stock indexes off the end of a record.

## Pattern length sites (from Play Modes / ot_bank)

| what | address / offset | note |
| --- | --- | --- |
| playing bank / pattern | `0x800065bd` / `0x800065be` | |
| bank blob | `0x400e21e0` | stride `0x9b340` |
| pattern stride | `0x8ed8` | |
| audio track stride | `0x91a` | |
| track length | track + `0x50` | PER TRACK |
| pattern length | pattern + `0x8e53` | NORMAL |
| scale mode | pattern + `0x8e55` | non-zero = PER TRACK |

## Panel gestures

| what | plan |
| --- | --- |
| Edit / enable | FUNC + TRACK n + LEVEL |
| Restore / disable | FUNC + TRACK n + NO |
| uiClaims | `key:FUNC+TRACK+LEVEL`, `key:FUNC+TRACK+NO` |
| Toast | stock notifier `0x4005a2b8` |

FUNC+TRACK+LEVEL is also claimed by Trig Prob / Seq Pos drafts → list
conflicts once those modules are in-tree. Play Modes takes TRACK+UP/DOWN
(no FUNC).

## fill_guards.py checklist

1. Assert OS SHA-256 `164f31224bf61181e3f50e7dec40df9afcae5b16dbf6e4c0d0cc5e986af0a84e`.
2. Print `stock_guard` for:
   - `0x4000d042` length 4 (the lea) or 6 if padded
   - do **not** plan a private `0x4000d07a` jmp — base store + `tl_on_store` (MOP-72)
   - `0x400d38a8` length 4 (count word `30`)
   - PMTR formatter entry / label table span once located
   - LEVEL and NO handlers once located
3. Confirm MIDI engine lea if audio-only is lifted.
4. Contribute `ot_lfo_pmtr_dest` + `after_store` (no private store Detour).

## Catalog / publish ceiling (MOP-84)

MOP-72 proved `tr+0x50` length publish under Undo. Keep-safe Undo coexist
WAV is **audibleProven** (mop145 / #116 — onset Δ +526). That still does
**not** open `sdk/catalog.json` — pin stays **SHUT** (MOP-152 / MOP-113).
See `evidence/catalog-gate-mop84-2026-11-24.md`. Twin without Screen Off
softs UP+NO until Keep returns (MOP-76).

## Still to measure (**fill**)

- Owner-reviewed `tests.qualification` + measured cycles before any catalog
  pin (audible half already landed: mop145); protocol tip retained in
  `evidence/next-audible-fixture-mop106-2026-11-24.md` (MOP-106) — no
  force-list.
- Exact PMTR name table and formatter for appending `TLEN`.
- Whether index 35 needs the scene-lock map extended (PARAM_PAGES: destinations 0..29 use scene bytes).
- Whether writing pattern length mid-play needs an extra sequencer re-home call (stock SCALE edit path).
- MIDI-track lengths / MIDI LFOs (v0.1 is audio tracks only).
- Land the shared PMTR-extension table so siblings stop each owning the count poke / lea.
