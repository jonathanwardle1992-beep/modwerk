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
| TRACK hold | `0x40040250` → **tp_track_key** (playmodes site; length 6) |
| LEVEL enc | `0x4004eb24` → **tp_level_enc** (pad_to=8; rejoin `0x4004eb2c`) |
| FUNC flag | stock `0x46c7dd26` (nonzero while FUNCTION held) |
| USB order | Hold **TRACK first**, then FUNC, then LEVEL (MOP-59: FUNC-first often skips TRACK into the site) |
| Audible proof | Voice `+0x90` frozen. **FLEX** drop gate proven (MOP-74/75/78/80/**87**); **STATIC** mop85 drops stayed 0. **MOP-87** preflight +14239→0 then WAV peaks identical on FLEX/`RECORDING1` (non-recorder assign failed) — audible **not** proven (`evidence/usb-audible-mop87-2026-11-24.md`). **MOP-88** tip diagnosis of STATIC keeps≈hits: not a `tp_roll`/toast bug — with T1 word `0000`, drops+0 means T1 never entered `0x40006844` (site traffic was non-T1); no STATIC-only arm at that address alone (`evidence/static-drop-mop88-2026-11-24.md`). Catalog blocked (MOP-90). **MOP-97** Undo recipe: per-track `tp_hits_t[8]` from `d1&7` (`evidence/tp-trig-histogram-plan-mop97-2026-11-24.md`) — STATIC @00% expect T1≈0; FLEX expect T1≈`Δdrops`; audible only after histogram + drop-preflight, prefer non-`RECORDING1` (MOP-91 stuck-sample protocol: `evidence/protocol-mop91-stuck-sample-2026-11-24.md`). Twin softs UP+NO (MOP-76). |

### MOP-58 LEVEL site (DESKTOP stock_guard, OS 1.40C)

| Field | Value |
| --- | --- |
| Address | `0x4004eb24` |
| Length / pad | **8** (prefer pad_to=8; same prologue as CUE+LEVEL `0x4004e98c`) |
| Stock bytes | `4feffff048d7003c` (`lea -16(sp),sp; movem.l d2-d5,(sp)`) |
| stock_guard | `4c0570fc6ef0682508e64de2367e111c27f895b6b78e58c300b3f2e7b8010118` |
| Rejoin | `0x4004eb2c` |
| Length-6 alt | bytes `4feffff048d7` → guard `3d2695518d50d9d1cd4ed14fd391ccd9891f2ff58024327022f13b891dc99927` (not used) |

Play Modes takes TRACK + UP/DOWN on the same TRACK site — listed in
`compatibility.conflicts`. FUNC+TRACK+LEVEL consumes LEVEL when both
FUNC and a TRACK key are held so stock track LEVEL does not also move.

## fill_guards.py checklist

1. Assert OS SHA-256 `164f31224bf61181e3f50e7dec40df9afcae5b16dbf6e4c0d0cc5e986af0a84e`.
2. Print `stock_guard` for:
   - `0x40006844` length 6 (trig; mute-modes known hash)
   - `0x40040250` length 6 (TRACK; playmodes known hash)
   - `0x4004eb24` length 8 (LEVEL; MOP-58 DESKTOP hash above)
3. Confirm MIDI engine lea offset if audio-only is lifted.
4. Dest lea / count / formatter / beq stay base-owned — do not re-add.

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
- **Gap (named MOP-34):** SETUP encoder cardinality for PMTR is still stock
  despite the count poke.

## MOP-34 encoder clamp site (23 Nov 2026) — USB proven

LFO page-2 encoder entry `0x40038e04`. After selecting audio/MIDI `P`, at
`0x4003923a` stock does `tst.l d4; beq.s` (`6734` at `0x4003923c`):

- **WAVE** (encoder B, `d4==1`) falls into the descriptor-count clamp body
  starting at `0x4003923e` (`move.l d5,-(sp)` then `0x40039240` …
  `d1 = d4+6` → `count[slot]-1`) — a count poke raises it.
- **PMTR** (encoder A, `d4==0`) **skips** that clamp to `0x40039272`, so
  `0x400d38a8→31` alone never lets the dial select index 30.

### Proven live-patch (twin `a7227df2…`, Undo-only)

Private package `f1463b5d…` (5 sites: 3 Detour + count poke + beq nop):

| Field | Value |
| --- | --- |
| Site | `0x4003923c` |
| Displace length | **2** (in-place poke, not a Detour) |
| Stock bytes | `6734` (`beq.s` → `0x40039272`) |
| Write | `4e71` (`nop`) |
| stock_guard | `c874bc29e99f2e67290d6cdb1caa2a67a4d8ec079434fef4eaa0715e902f4ac1` |
| Rejoin | N/A for poke; fall-through continues at **`0x4003923e`** (`move.l d5,-(sp)`) |
| Common path after clamp | `0x40039272` (stock beq-skip target) |

USB mid-trial (coarse +8 then fine edge): PMTR 15→…→29→**30**; further +1
saturates at 30. LCD **LFO SETUP / PMTR = PROB**. Inventory rolled back empty.

### Note for base PR #21 (`mw_lfo_pmtr_enc`)

Claim **`0x4003923c` length 2** (Own/Poke), not a Detour at function entry
`0x40038e04`. A stub that `jmp 0x40039240` skips the `move.l d5,-(sp)` at
`0x4003923e` — enter the clamp at **`0x4003923e`**, or keep the 2-byte nop.
Landed in #21; #23 fixed double-link of the reader.

## MOP-40 contribute port (23 Nov 2026)

USB `runtime.json` contributes `tp_lfo_pmtr` → `ot_lfo_pmtr_dest` (index 30,
order 10). Alone-sink `tp_format` / count poke / beq nop are removed from the
manifest (base owns those sites). After #25 the package is lea-free: only trig
`0x40006844` plus `ot_lfo_pmtr_dest` contribute (base owns `0x4000d042`).
MOP-37/MOP-43/MOP-49 `--dev` twins proved SETUP PMTR=PROB under Undo.
MOP-49 (23 Nov 2026): main-tip twin `b20f20f1…` hardware `otUi` capture filed;
audible/cycles still open. No catalog pin; no octabam promote.

