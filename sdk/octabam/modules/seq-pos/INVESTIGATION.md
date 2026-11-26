# Seq Pos — site plan (OS 1.40C)

Measured facts below come from published octabam docs and existing Modwerk
modules (especially Play Modes and the Trig Prob draft). Spans that need a
local OS extraction are marked **fill**. Run:

```sh
python3 sdk/drafts/seq-pos/fill_guards.py --os ~/path/to/section_3_MAIN_OS.bin
```

and paste the printed `stock_guard(...)` lines into `manifest.py`.

## Behaviour

| Piece | Mechanism |
| --- | --- |
| Per-track SPOS | `sp_pos_w[t]` halfword (LFO destination; knob in bits 8–15) |
| Address enable | `sp_en[t]`; 0 = follow stock playhead |
| Length | `sp_len[t]` (default 16; grows from observed playhead) |
| LFO mapping | PMTR index 37 = SPOS; engine store writes `sp_pos_w[t]` and arms enable |
| Step remap | On the tick audio pass, when enabled: `step = (value * len) >> 7` |
| Defaults | enable off → stock-identical until edited or an LFO targets SPOS |
| Manual edit | FUNC + TRACK n + LEVEL → set SPOS, enable; FUNC + TRACK n + NO → off |

Live position is the high byte of `sp_pos_w[t]` (bits 8–15), the same form
stock LFO stores into destination words (`docs/firmware/LFO.md`).

## LFO destination (audio)

From octabam `docs/firmware/LFO.md` (cited by Trig Prob / Play Modes notes):

| what | address | note |
| --- | --- | --- |
| PMTR load | `0x4000d032` | `mvsb a2@(0x1e,d2),d4` |
| destination lea | `0x4000d042` | `lea (0,a0,d4.l*2),a1` → **sp_dest_audio** |
| continue | `0x4000d046` | after the lea |
| voice record | `a5 = 0x80000110 + 64·t` | track from a5 |
| PMTR count (audio) | `0x400d38a8` | poke 30 → 38 when this module alone; sink 30–36; pad_to=8 dest rejoin `0x4000d04a` |
| PMTR formatter | pointer at descriptor `A[6]` = `0x400d38d8` | grow/label SPOS (**fill**) |

Destination rule today: `d < 12` → page record word `d`; `d ≥ 12` → voice
record halfword `d − 12`. Index 37 is past the stock 0..29 list, so the
lea must be redirected before stock indexes off the end of a record.

### Draft LFO PMTR index allocation (coordinator lock)

| Index | Dest | Module / PR |
|------:|------|-------------|
| 30 | PROB | Trig Prob #3 |
| 31 | RST | Seq Reset #4 |
| 32 | SLIC | Slice Num #7 |
| 33 | SWING | Swing #6 |
| 34 | TSPD | Track Speed #9 |
| 35 | TLEN | Track Len #10 |
| 36 | PHAS | Track Phase Offset #8 |
| **37** | **SPOS** | **Seq Pos (#5)** |
| 38 | (next) | Time stretch (queued) |

Prefer a base-owned LFO-destination table over pairwise lea/count conflicts.
Count poke when Seq Pos alone: `0x400d38a8` 30 → 38. When several of these
ship together, one owner must grow the count once and register all labels.

Trig Prob keeps PROB at 30. Seq Pos uses **37**. They still share FUNC+TRACK+LEVEL
(gesture conflict) until a shared
PMTR-extension table exists (or assign distinct panel gestures in a reviewed
base change).

## Step remap

| what | address | note |
| --- | --- | --- |
| tick audio step load | `0x400a2d6a` | playmodes `pm_audio_step`; **sp_audio_step** / base `ev_audio_step` |
| playhead bytes | `0x800064d0[t]` | stock raw step (**marches** under address; do not write remapped) |
| step handler | `0x4009d1e8` | consumes the remapped step |
| MIDI tick step | `0x400a39b6` | optional; v0.1 audio-only |
| UI step(track) LEDs | `0x4009b2b0` | playmodes `pm_step_getter`; **not** wired by SPOS in 0.1.x |

v0.1 uses the audio tick site and **conflicts with playmodes** while both
would own that remap (identical stock_guard
`1cb5e6a4478a2248b033baac126f63d4930860b767556518139cf5f717c08433`). Prefer
a base-owned `ev_audio_step` in a separate owner-reviewed PR rather than
stacking patches — see
`evidence/playmodes-audio-step-conflict-mop92-2026-11-24.md`. MIDI remap and
rebuild/look-ahead sites (playmodes §4) are **not** wired in 0.1.0.

## LED / UI playhead (MOP-261 dig → MOP-262 tip wire)

Stock LEDs, live recording and lock editing call `0x4009b2b0(track)`
(Play Modes INVESTIGATION round 3). Play Modes Detours that site to
`pm_step_getter` so the panel shows the *played* step while
`0x800064d0[t]` keeps counting. Before MOP-262, SPOS remapped audio only
(`ev_audio_step` / `sp_map`) and did **not** claim `0x4009b2b0`, so under
address mode the stock PLAYHEAD / LEDs kept marching (mop258).

| Tip wire (MOP-262) | Base-owned `ev_ui_step` @ `0x4009b2b0` (mirror `ev_audio_step`); Play Modes order 40 → SPOS order 50 via existing `sp_map` (both through `machine-ports.json`; native SPOS unit unchanged) |
| LED stick dig (MOP-265) | `0x800065b5` = stock master-step low byte (not remapper write); mop262 glue left master `-1`; tip glue remaps master via `CUR_TRACK`→`sp_map` |
| Panel / getter peeks (MOP-266) | Keep-safe Undo after #232 — tip + mop265 package + toast PASS; panel/getter stick **Open** (`0x800065b5` ignored); dens parked |
| Panel LED surface (MOP-267) | Remapped UI step has no stock SRAM home; latch `sp_ui_shown[track]`; master `-1` via live `0x80000000`; dens parked |
| `sp_ui_shown` peeks (MOP-268) | Keep-safe Undo after #234 — resolve `wordsPtr-0x28`; toast 0 vs 127; **`sp_ui_shown[0]` stick 0 then 15 PASS**; dens parked (ask before reopen) |
| --- | --- |
| Reject | Writing the mapped step into `0x800064d0[t]` (corrupts stock counter) |
| Reject as first patch | SPOS-alone private Detour @ `0x4009b2b0` without base event (hard conflict with Play Modes dual-install) |
| Stock guard (Play Modes cite) | `0x4009b2b0` length 6 → `6b9dc784b6d9954576ec3076f47f503b7e820106be6e2052c973c3ae96b761d0` |
| Evidence | `evidence/playhead-led-firmware-dig-mop261-2026-11-26.md`; impl `evidence/base-ev-ui-step-impl-mop262-2026-11-26.md` |

MOP-261 = dig only. MOP-262 = tip registry + machine-ports subscribe;
LED USB peeks / dens reopen still deferred.

## Panel gestures

| what | plan |
| --- | --- |
| Edit / enable | FUNC + TRACK n + LEVEL |
| Disable | FUNC + TRACK n + NO |
| uiClaims | `key:FUNC+TRACK+LEVEL`, `key:FUNC+TRACK+NO` |
| Toast | stock notifier `0x4005a2b8` |

FUNC+TRACK+LEVEL is also claimed by the Trig Prob draft → conflict.
Play Modes already takes TRACK + UP / DOWN (no FUNC).

## fill_guards.py checklist

1. Assert OS SHA-256 `164f31224bf61181e3f50e7dec40df9afcae5b16dbf6e4c0d0cc5e986af0a84e`.
2. Print `stock_guard` for:
   - `0x4000d042` length 4 (the lea) or 6 if padded
   - `0x400a2d6a` length 6 (confirm playmodes' known displace)
   - `0x400d38a8` length 4 (count word `30`; alone poke → 38)
   - PMTR formatter entry / label table span once located
   - LEVEL and NO handlers once located
3. Confirm MIDI engine lea / step sites if audio-only is lifted.
4. Wire `Detour` / `Poke` / `TableGrow` lines into `manifest.py`.

## Catalog / publish ceiling (MOP-83)

MOP-73 proved `sp_on_store` arm + `sp_audio_step` Detour under Undo. Keep-safe
Undo coexist WAV is **audibleProven** (mop157 / #130 — onset Δ −254; peaks
near-null). Honest (MOP-166): mop157 remapper showed package Detour bytes —
tip-matched base remapper **not** proven; jump-colour **not** verified.
That still does **not** open `sdk/catalog.json` — pin stays **SHUT**
(MOP-162 / MOP-113 / MOP-244). Base `ev_audio_step` landed (MOP-102); Play
Modes dual-install inventory+remapper **Proven** mop167; words-move
**Proven** tip remapper mop184 (mop169 stall @ `0x4000` cited —
`evidence/usb-words-move-mop184-2026-11-24.md`). Also open:
`tests.qualification` in the manifest — **Placed** mop197 after toast
USB **Proven** mop196 + memory tip-wired **944** (mop202; mop195 **908** /
mop192 **372** lineage)
(`evidence/qualification-place-mop197-2026-11-25.md`; recipe mop176 §G).
ColdFire cycles **Filled (emulator)** (`static`/`measured` **752**
mop178/mop179; load 287.8/287.8; stress **Proven REACHED** mop181 /#152).
Play Modes Detours → `runtime.json` **Proven** mop188 tip + mop189 USB
(published 0.1.1 `.mwrm` still Detours / `lagsBehind`). SETUP PMTR=SPOS
label **Proven** mop172; FUNC+TRACK toast USB **Proven** mop196; `sp_len`
default **16** **Proven** mop202/203. Catalog still **SHUT** — jump-colour
**Unproven/waived** (mop243 owner waive; not Proven; mop219 SLICE/STRT
S0≈S15 `slice-strt-mute-isolation` Open fixture retained — mop223 protocol
**consumed**; mop211 S0≈S15 abort C/D; mop216 `shared-Flex-attr-lock`
dead-end; mop203 toast+len OK / C≈D; mop209 SAMPLE/PTCH tip cited; mop209
remapper-colour **not** reached; mop227/mop242 decision path); Keep of
Seq Pos still **Open** (mop244 — needs Jon Accept / `device_keep` auth
before USB; tip must not Accept); remaining qual / catalog pin need
**separate** Jon authorization; drafts-only. See
`evidence/catalog-gate-mop83-2026-11-24.md` and
`evidence/keep-publish-gate-mop244-2026-11-25.md`. Twin without Screen Off
softs UP+NO until Keep returns (MOP-76).

## Play Modes site conflict (MOP-92)

Keep Play Modes and this draft both Detour `0x400a2d6a` length 6 with the
same stock_guard. Declared conflict remains; coexistence design (base
`ev_audio_step` remapper list, migration order, Undo dual-install proof)
is recorded in `evidence/playmodes-audio-step-conflict-mop92-2026-11-24.md`.
`verify.py` locks the shared hash. No audible claim; no catalog pin.

## Smallest base remapper (MOP-101)

Concrete tip design for the owner-reviewed base PR (SPOS + Play Modes only):
one **`call`** event `ev_audio_step` at `0x400a2d6a` (rejoin `0x400a2d74`),
prototype `int f(unsigned *step, unsigned track)` mirroring
`ev_play_increment`, Play Modes order 40 then SPOS order 50 (both return 0
to chain). PHAS stays off the list (MOP-99 / #71; fire-time `0x400a2e12`).
See `evidence/base-ev-audio-step-remapper-mop101-2026-11-24.md`. Docs only —
no behaviour change in this tip.

## Still to measure (**fill**)

- Catalog pin / Keep / qual before any `sdk/catalog.json` force-list
  (`tests.qualification` already **Placed** mop197 — cycles + functional +
  memory tip-wired **944** mop202; toast Proven mop196; audible half mop157;
  jump-colour **Unproven/waived** mop243 — mop219 Open fixture retained;
  mop216 `shared-Flex-attr-lock`; mop223 protocol **consumed**; Keep of
  Seq Pos **Open** mop244 — protocol tip-ready under Jon Accept /
  `device_keep` auth only; qual / pin still need separate Jon auth — see
  mop244);
  fill path tip MOP-168 / recipe MOP-176; cycles **Filled**
  (mop178/179/181); audible protocol tip retained in
  `evidence/next-audible-fixture-mop110-2026-11-24.md` (MOP-110) — no
  force-list.
- Keep-safe Undo dual-install **words-move** of Play Modes + SPOS on
  tip-matched `ev_audio_step` (orders 40 → 50; no private Detour) before
  dropping the declared conflict — inventory + remapper **Proven**
  (mop167); words-move **Proven** tip remapper (mop184; mop169 stall
@ `0x4000`). Protocol + USB:
  `evidence/dual-install-keep-proof-mop166-2026-11-24.md`,
  `evidence/usb-dual-install-mop167-2026-11-24.md`,
  `evidence/usb-words-dig-mop169-2026-11-24.md`. Hub sync MOP-242.
- ~~FUNC+TRACK toast USB pages~~ — **Proven** mop196 after tip wire mop195
  (SETUP Proven mop172; prior miss/stall mop175/185/194 cited).
- Published standalone Play Modes 0.1.1 `.mwrm` still Detours
  (`lagsBehind` 0.2.1) after tip-recipe `runtime.json` land + USB dual
  **Proven** (mop188 / mop189; recipe mop183).
- Jump-colour under address mode — still **Open** (mop203 toast+len OK,
  C≈D; mop209 SAMPLE/PTCH + mute-isolation tip; mop199/200/201 cited;
  mop157 peaks near-null).

## Open questions

- Exact PMTR name table and formatter for appending `SPOS` at 37.
- Whether index 37 needs the scene-lock map extended (PARAM_PAGES: destinations 0..29 use scene bytes).
- Reading exact track length from the pattern blob (`+0x50`) vs learning from the playhead.
- MIDI-track LFOs and MIDI step remap (v0.1 is audio tracks only).
- Owner may still flip Play Modes vs SPOS remapper order from the MOP-101 default (40 then 50).
