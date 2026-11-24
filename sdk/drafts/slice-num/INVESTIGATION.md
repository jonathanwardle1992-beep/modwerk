# Slice Num — site plan (OS 1.40C)

Measured facts below come from published octabam docs, poly8’s SRC SETUP
layout and the Trig Prob / Swing LFO draft LFO PMTR notes. Spans that need
a local OS extraction are marked **fill**. Run:

```sh
python3 sdk/drafts/slice-num/fill_guards.py --os ~/path/to/section_3_MAIN_OS.bin
```

and paste the printed `stock_guard(...)` lines into `manifest.py`.

## Behaviour

| Piece | Mechanism |
| --- | --- |
| Per-track slice index | Stock live SRC SETUP SLIC at `0x80000830 + 72·t + 1` |
| LFO mapping | PMTR index **32** = **SLIC**; engine store writes `sn_slic_w[t]` |
| Publish | After store: high byte clamped 0..63 → live SLIC byte |
| Sync | When `sn_dirty[t]` is clear, shadow ← live SLIC (menu stays authoritative) |
| Defaults | Follow the project’s existing SLIC; no new DRAM base editor |
| Manual edit | Stock **SRC SETUP → SLIC** |

Live index is the high byte of `sn_slic_w[t]` (bits 8–15), the same form
stock LFO stores into destination words. Clamp **0..63** is provisional
(Octatrack max slice count); confirm stock SLIC range with a unit.

## PMTR index coordination (important)

Coordinator lock `internal/lfo-pmtr-index-allocation.md`:

| Index | Dest | Module / PR |
| ---: | --- | --- |
| 30 | PROB | Trig Prob #3 |
| 31 | RST | Seq Reset #4 |
| **32** | **SLIC** | **Slice Num #7 (this)** |
| 33 | SWING | Swing #6 |
| 34 | TSPD | Track Speed #9 |
| 35 | TLEN | Track Len #10 |
| 36 | PHAS | Track Phase Offset #8 |
| 37 | SPOS | Seq Pos #5 |
| 38 | TSTR | Time Stretch #11 |

Only one module may own the audio PMTR count poke at `0x400d38a8` and the
destination lea at `0x4000d042` unless a **base-owned LFO-destination
table** (events/tables, owner-reviewed) grows the list and dispatches
indices. Until that lands:

- Alone, poke **30 → 33** and sink PMTR 30–31 so holes do not index off a
  stock record.
- Do not reuse another draft’s index. Prefer the shared table before
  catalogue coexistence.

## LFO destination (audio)

| what | address | note |
| --- | --- | --- |
| PMTR load | `0x4000d032` | `mvsb a2@(0x1e,d2),d4` |
| destination lea | `0x4000d042` | `lea (0,a0,d4.l*2),a1` → **sn_dest_audio** |
| continue | `0x4000d046` | after the lea |
| dest store | `0x4000d07a` (6 bytes; rejoin `0x4000d080`) | base `mw_lfo_pmtr_store` (MOP-70/72); package must **not** detour — use contribute `after_store` → `sn_on_store` |
| voice record | `a5 = 0x80000110 + 64·t` | track from a5 |
| PMTR count (audio) | `0x400d38a8` | poke 30 → **33** (**fill**) |
| PMTR count (MIDI) | `0x400d4214` (inferred) | optional; v0.1 audio-only |
| PMTR formatter | pointer at descriptor `A[6]` = `0x400d38d8` | grow/label **SLIC** at 32 (**fill**) |

Index 32 is past the stock 0..29 list, so the lea must be redirected before
stock indexes off the end of a record.

## Live SLIC byte

From poly8 (`polyphony.s`): after the config walk, six SRC SETUP bytes
`(LOOP SLIC LEN RATE TSTR TSNS)` live at `0x80000830 + 72·track`. SLIC is
offset **+1**. Playback pings copy those bytes into lane state; writing the
live byte is the intended modulation path for v0.1.

| what | value |
| --- | --- |
| live block | `0x80000830` |
| stride | 72 |
| SLIC offset | +1 |
| Part / battery copies | not rewritten in v0.1 (live modulation only) |

## Panel gesture

| what | plan |
| --- | --- |
| Base edit | Stock SRC SETUP → SLIC (no new uiClaim) |
| uiClaims | `[]` |
| Toast | none in v0.1 |

## fill_guards.py checklist

1. Assert OS SHA-256 `164f31224bf61181e3f50e7dec40df9afcae5b16dbf6e4c0d0cc5e986af0a84e`.
2. Print `stock_guard` for:
   - `0x4000d042` length 4 (the lea) or 6 if padded
   - do **not** plan a private `0x4000d07a` jmp — base store + `sn_on_store` (MOP-72)
   - `0x400d38a8` length 4 (count word `30`)
   - PMTR formatter entry / label table span once located
3. Confirm MIDI engine lea offset if audio-only is lifted.
4. Contribute `ot_lfo_pmtr_dest` + `after_store` (no private store Detour).

**MOP-16 status:** dest lea + count guards filled for a **pad_to=8** USB
evidence stub (`unit.s`); 4-byte lea-only rejoins at `0x4000d046` reboot
this unit. Full draft (`unit.full.s`, index 32 + publish) still needs a
base-owned destination table and audible confirmation before promotion.

## Catalog / publish ceiling (MOP-84)

MOP-72 proved live SLIC publish under Undo. Keep-safe Undo coexist WAV is
**audibleProven** (mop135 / #114 — onset Δ +860). That still does **not**
open `sdk/catalog.json` — pin stays **SHUT** (MOP-162 / MOP-113). See
`evidence/catalog-gate-mop84-2026-11-24.md`. Twin without Screen Off softs
UP+NO until Keep returns (MOP-76).

## Still to measure (**fill**)

- Owner-reviewed `tests.qualification` + measured cycles before any catalog
  pin (audible half already landed: mop135); protocol tip retained in
  `evidence/next-audible-fixture-mop105-2026-11-24.md` (MOP-105) — no
  force-list.
- Exact stock SLIC value range / OFF encoding (clamp 0..63 provisional).
- Whether Part shadow / battery-backed SRC SETUP bytes must also be written
  for p-lock/scene identity (v0.1 live-only).
- Scene-lock map for destinations past 29 (`PARAM_PAGES`).
- Shared base PMTR-extension table (preferred over pairwise conflicts).
- Interaction with Beat Slicer / SNAP / reverse / timestretch (unmeasured).
- Why audible LFO→SLIC was not observed on the stub trial (expected for
  dest-only stub without publish path; confirm on `unit.full.s`).
