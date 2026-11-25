# Micro Timing per track testing

## Tip readiness vs mop25 ceiling (MOP-238)

Assessed against mop25 publication ceiling. After mop230 Keep Accept
+ reboot **PASS**, mop234 measured / load / stress **PASS**, mop237
`tests.qualification` place (owner-review G), **MOP-238** Jon AUTHORIZES
catalog pin — promote to `sdk/octabam/modules/micro-timing/` +
`sdk/catalog.json` entry. Cite Keep mop230 + measured mop234 + qual place
mop237. No Accept invent; no Proven invent. See
[catalog pin](evidence/catalog-pin-mop238-2026-11-25.md) /
[qualification place](evidence/qualification-place-mop237-2026-11-25.md).

| Gate | mop25 ceiling | Tip now |
| --- | --- | --- |
| Parked in `sdk/drafts/` only | Was required | **Promoted** MOP-238 → `sdk/octabam/modules/` |
| No `sdk/catalog.json` pin | Was required | **PINNED** MOP-238 — [catalog-pin](evidence/catalog-pin-mop238-2026-11-25.md) |
| `runtime.json` | n/a (Detour-only) | **Honestly absent** — see [BUILDABILITY.md](BUILDABILITY.md) |
| Private `.mwrm` of tip | Soft / self-hosted | Done MOP-25 (`53a3e55d…`); tip-matched for LEVEL / MIDI / Keep sheets |
| Published USB `.mwrm` | Soft after pin | **Published** MOP-240 — `octatrack-module-packages.json` ABI-7 row (2978 B, module `36200ffc`, `d71e3cc5…`); catalogue name **Micro Timing** (≤15). Tip Keep title `Micro Timing pe` (`53a3e55d…`) differs only in the title field; no Accept / Proven invent |
| USB Undo of this package | Soft | **Done** MOP-25 / MOP-207 / MOP-210 / MOP-215 / MOP-220 / MOP-222 |
| Hardware LCD MICRO T on grid | Soft | **Done** mid-trial twin MOP-25 |
| LEVEL offset + MIDI-side LCD | Blocks promotion | LEVEL ±offset **PASS** (MOP-207); MIDI LEVEL− **PASS** (MOP-210 Shape A); Shape B MIDI LEVEL+ **PASS** (MOP-215); audio stock MICRO TIMING open **PASS** (MOP-220); MIDI stock open **PASS** + field 0 vs 2 **PASS** (MOP-222) |
| Keep of this package | Blocks promotion | **PASS** Accept + reboot ([mop230](evidence/usb-hw-mop230-keep-2026-11-25.md); [mop228](evidence/keep-publish-gate-mop228-2026-11-25.md)) |
| Measured cycles / qualification | Soft after place | **Static 12720** (MOP-214); **measured 12688** + load/stress **PASS** ([mop234](evidence/otemu-cycles-mop234-2026-11-25.md)); `tests.qualification` **placed** ([mop237](evidence/qualification-place-mop237-2026-11-25.md); recipe [mop228](evidence/qualification-fill-recipe-mop228-2026-11-25.md)) |
| Catalog / `sdk/octabam/modules/` | Was forbidden | **PINNED** + promoted (MOP-238) |

MOP-207 USB: Keep-safe Undo LEVEL footers `MT1:ON GRID` → `+23/384` →
`-23/384`. Evidence
[`evidence/usb-hw-mop207-2026-11-25.md`](evidence/usb-hw-mop207-2026-11-25.md).

MOP-210 USB (mop208 Shape A): MIDI TRIG EDIT LEVEL− from `+23/384` →
`-23/384`. Evidence
[`evidence/usb-hw-mop210-2026-11-25.md`](evidence/usb-hw-mop210-2026-11-25.md).

MOP-212 tip: Shape B + early trig note. Sheet
[`evidence/protocol-mop212-shape-b-usb-2026-11-25.md`](evidence/protocol-mop212-shape-b-usb-2026-11-25.md).

MOP-215 USB (mop212 Shape B): TRACK/MIDI `MT1:ON GRID` then MIDI LEVEL+
→ `+23/384`. Trig-byte separation still **Open** (REC off / bare hold →
MIDI NOTE / SRC FLEX / ARR). Evidence
[`evidence/usb-hw-mop215-2026-11-25.md`](evidence/usb-hw-mop215-2026-11-25.md).

MOP-217 tip: stock MICRO TIMING trig-byte A/B. Sheet
[`evidence/protocol-mop217-trig-byte-usb-2026-11-25.md`](evidence/protocol-mop217-trig-byte-usb-2026-11-25.md).

MOP-220 USB (mop217 trig-byte): audio stock **MICRO TIMING** open **PASS**
(ON GRID / +1/384) with REC + hold TRIG + LEFT=`0x34`; MIDI stock still
**MIDI NOTE**; field 0 vs 2 separation **Open**. Evidence
[`evidence/usb-hw-mop220-2026-11-25.md`](evidence/usb-hw-mop220-2026-11-25.md).

MOP-221 tip + MOP-222 USB: MIDI stock **MICRO TIMING** open **PASS**
(+23/384 matching MIDI LEVEL footer); field 0 vs 2 **PASS** (audio ON
GRID). Tip
[`evidence/protocol-mop221-midi-stock-usb-2026-11-25.md`](evidence/protocol-mop221-midi-stock-usb-2026-11-25.md);
evidence
[`evidence/usb-hw-mop222-2026-11-25.md`](evidence/usb-hw-mop222-2026-11-25.md).

## Publish ceiling (2026-11-23, updated 2026-11-25)

**Promoted** under `sdk/octabam/modules/micro-timing/` and pinned in
`sdk/catalog.json` (MOP-238). Publication gates now apply. Cite Keep
mop230 + measured mop234 + qual place mop237. Do **not** invent Accept /
Proven.

| Gate | Status |
| --- | --- |
| Source draft (`microtiming.s`, docs, thumbnail, emu LCD) | This folder |
| Stock guards in `manifest.py` vs original 1.40C | Recorded hashes; fill/verify on a machine with the extract |
| Private USB / card package of **this** tip | **Done** (MOP-25) — private ``53a3e55d…``; MICRO T9 remains a different card |
| USB RAM trial + Undo / Keep of this package | **Undo done** (MOP-25 / mop207–222); Keep Accept + reboot **PASS** (mop230) — [Keep gate](evidence/keep-publish-gate-mop228-2026-11-25.md) |
| Hardware LCD (USB screenshot bridge) of this tip | On-grid MOP-25; LEVEL ±offset PASS MOP-207; MIDI LEVEL− PASS MOP-210 Shape A; Shape B PASS MOP-215; audio stock MICRO TIMING open PASS MOP-220; MIDI stock open + field 0 vs 2 PASS MOP-222 |
| Catalog list / public packages / forge approvals | **PINNED** MOP-238 after mop237 place — [catalog-pin](evidence/catalog-pin-mop238-2026-11-25.md) / [mop237](evidence/qualification-place-mop237-2026-11-25.md) |

### Promotion checklist (after drafts land)

1. Self-hosted: tip-matched private ABI rebuild if source moved; USB Undo behavioural digs done (MOP-25 / mop207–222); Keep Accept + reboot **PASS** (mop230).
2. ColdFire cost in `evidence/performance.json` — static **12720** (MOP-214); measured **12688** + load/stress (MOP-234). Budget null (LEVEL-event).
3. ~~Fill `tests.qualification` per [recipe mop228](evidence/qualification-fill-recipe-mop228-2026-11-25.md) + owner review~~ — **placed** MOP-237 ([place sheet](evidence/qualification-place-mop237-2026-11-25.md)).
4. ~~Move to `sdk/octabam/modules/`, catalog pin, community changelog~~ — **done** MOP-238 ([catalog-pin](evidence/catalog-pin-mop238-2026-11-25.md)); cite mop230 / mop234 / mop237.

## Commands and exact revision

Stock guards for the TRACK TRIG EDIT sites in `manifest.py` match original OS 1.40C (`section_3_MAIN_OS.bin` SHA-256 `164f31224bf61181e3f50e7dec40df9afcae5b16dbf6e4c0d0cc5e986af0a84e`) as hashed locally from the developer's own extract. Those bytes are not in this folder. `npm run module:verify` **ran** MOP-239 (142 selections; 68 match / 74 refuse / **0 mismatches** — `sdk/native-comparisons/micro-timing.json`). A private USB package of this tip was built and Undo'd in MOP-25; tip-matched rebuild + LEVEL ±offset LCD Undo'd in MOP-207; MIDI Shape A LEVEL− PASS in MOP-210; Shape B MIDI LEVEL+ PASS in MOP-215; audio stock MICRO TIMING open PASS in MOP-220; MIDI stock open + field 0 vs 2 PASS in MOP-222; Keep Accept + reboot PASS in MOP-230; measured + load/stress PASS in MOP-234 (see Hardware / evidence). `tests.qualification` **placed** (MOP-237); catalog **PINNED** (MOP-238); published USB `.mwrm` (MOP-240).

## What was reported

The behaviour in `microtiming.s` is the private card image MICRO T9 (ELEK `MICRO T9`, SHA-256 `be88f1993be56e07af1f6528e85cff831a998f26cd7ed2bad4bd7a8f3b662f12`), reported by the author on a unit. That image is not this module package, and it is not in the repository.

Reported for that card:

1. FUNC+BANK TRACK TRIG EDIT shows MICRO T under TRIGS and above SLIDE.
2. The window stays four rows. Scrolling past SWING reveals REC.TRG and moves TRIGS off the top.
3. LEVEL sets every step of the selected track to the row's value as the pot turns. There is no YES to apply.
4. MIDI button off writes the audio field only. MIDI button on writes the MIDI field only. The other side stays as it was.
5. The footer shows the stock fraction (`MTn:+1/384` or `MTn:ON GRID`). The lane is dashes, a centre 0, and a cursor that sits on that 0 when the value is on grid.

Earlier private cards failed as the author reported them: a crash from a stub in the trailing pad, no visible row, both list counts at five so REC.TRG sat outside the border, LEVEL dead on audio, the cursor one step off grid, and a pot turn that wrote both audio and MIDI. Do not treat those cards as a pass. MICRO T9 is the reported behaviour pass for that different card image. This tip's private package `53a3e55d…` was USB Undo'd (MOP-25) with mid-trial LCD showing MICRO T; LEVEL offset / MIDI-side writes and Keep were not closed.

## Stock flows

Not tested on a module build. Intended checks once a package or card of this source exists:

1. With the row at 0, existing trig micro timing is unchanged until LEVEL moves.
2. Turn LEVEL on an audio track: the MICRO TIMING page for that track's steps shows the same fraction. MIDI tracks are unchanged.
3. Turn the MIDI button on and turn LEVEL: the MIDI track's micro timing follows. The audio track is unchanged.
4. Individual trig edits do not change the row. The next LEVEL turn sets all 64 steps to the new absolute value.
5. Power off: the remembered row number is gone. Trig values already written stay in the pattern.

## Performance

**Static (MOP-214):** `cycles.static = 12720` (795 authored ×16) — see
[`evidence/cycles-static-mop214-2026-11-25.md`](evidence/cycles-static-mop214-2026-11-25.md).
**Measured / load / stress (MOP-234):** `cycles.measured = 12688`
(793 ×16); load stock/module longest **287.8** / **287.8** µs; ≥60 s
stress **REACHED** (hangs=0) — see
[`evidence/otemu-cycles-mop234-2026-11-25.md`](evidence/otemu-cycles-mop234-2026-11-25.md)
and [`evidence/performance.json`](evidence/performance.json). Budget
**47900** (MOP-237 owner-reviewed full-frame LEVEL-event envelope).
`tests.qualification` **placed** (mop237); catalog **PINNED** (mop238).

## Resources

Storage still unmeasured. Processing: static **12720** / measured
**12688** cycles/event (MOP-214 / MOP-234). One ColdFire unit, thirteen
detours, one LEVEL pointer and the row-index pokes. No DSP memory.

## Hardware

Reported behaviour on the private MICRO T9 card, as above. This tip: USB Undo done (MOP-25); LEVEL+Shape LCD PASS (MOP-207/210/215); audio stock open PASS (MOP-220); MIDI stock open + field 0 vs 2 PASS (MOP-222); Keep Accept + reboot PASS (MOP-230); measured cycles + cfmeter load/stress PASS (MOP-234); `tests.qualification` **placed** (MOP-237); catalog **PINNED** (MOP-238); published USB `.mwrm` (MOP-240). Emulator LCD frames remain under `media/`; unit mid-trial frames under `evidence/media/`. Do not invent Accept / Proven beyond cited — [mop238](evidence/catalog-pin-mop238-2026-11-25.md); [mop237](evidence/qualification-place-mop237-2026-11-25.md); [mop234](evidence/otemu-cycles-mop234-2026-11-25.md).

## OT UI capture evidence

Headless `ot_emu` (SHA-256 `54cc5664b893b68dd12fc52678d8cd8b0c11dea7ca907b804b606b89842e46f0`), MKII panel, `--dsp --frame`, empty scratch card, stopped transport, 3 November 2026. Private MAIN OS SHA-256 `2388ec30162fa38aae071704c6f65f6312b96c879e3175003a1ba17276b884cf`, file written `2026-11-03T00:21:03Z`, before commit `13d33940` (the signed lower clamp). That image is not in this folder.

Plan, recorded in `media/capture.json`: dismiss the date prompt, press REC, FUNC+BANK, DOWN onto MICRO T, capture `media/ot-micro-t.png`, then three DOWN presses and capture `media/ot-rec-trg.png`. Key interval 150 ms. Palette on 240, off 24, scaled by 6.

Observed on those frames: MICRO T is highlighted under TRIGS, the lane cursor sits on the centre mark, and the footer reads `MT1:ON GRID`. After the scroll, TRIGS is off the top and REC.TRG is the bottom row.

Not captured: a LEVEL turn (offset fraction), the MIDI button, audio and MIDI trig pages, and any frame of the source at `13d33940`. Unit USB/LCD evidence belongs under `evidence/media/` with its own provenance. Never commit firmware, dumps or cards.

## MOP-25 hardware (23 Nov 2026)

- Private package `53a3e55d…` (2978 B) built and USB Undo'd on production `6d23e888…` (Keep Mute Modes + Screen Off left intact).
- Twin mid-trial LCD: TRACK TRIG EDIT shows **MICRO T** / `MT1:ON GRID` — see `evidence/usb-hw-mop25-2026-11-23.md` and `evidence/media/hw-trig-edit*.png`.
- LEVEL audio/MIDI behaviour and Keep still open. No catalogue force-list.

## MOP-206 tip (25 Nov 2026)

- Tip readiness: honesty sync (README / manifest / octamod limitations),
  [BUILDABILITY.md](BUILDABILITY.md) (no forged `runtime.json`), LEVEL
  offset Undo protocol tip-sheet under `evidence/`.
- No twin / Accept / catalog pin in this pass. Next USB worker runs the
  MOP-206 protocol after Keep tip24 confirm (Jon PC done).

## MOP-208 tip (25 Nov 2026)

- MIDI-side LEVEL / trig separation protocol tip sheet under `evidence/`.
- Documents mop207 MIDI LEVEL+ miss as shared-byte ±23 clamp (fixture),
  not a dead MIDI path; shapes A/B require headroom + trig-page A/B.
- No twin / Accept / catalog pin / assembler change in this pass. Next
  USB worker runs the MOP-208 protocol after Keep tip24 confirm.

## MOP-212 tip (25 Nov 2026)

- Shape B MIDI LEVEL+ + early trig-byte note under `evidence/`.
- Documents mop210 miss: Shape B needs a captured `ON GRID` start (do not
  chain after Shape A without it); bare TRIG hold opens SRC FLEX / MIDI
  NOTE — use stock MICRO TIMING for field 0 vs 2 confirm.
- Shape B closed by MOP-215; trig-byte still Open → MOP-217 sheet.

## MOP-217 tip (25 Nov 2026)

- Stock MICRO TIMING trig-byte A/B USB protocol tip sheet under `evidence/`.
- Documents mop210/215 miss: GRID RECORDING (REC lit) required before
  hold written TRIG + LEFT/RIGHT; bare hold → SRC FLEX / MIDI NOTE;
  LEFT without REC → ARR.
- No twin / Accept / catalog pin / assembler change in this pass. Next
  USB worker runs the MOP-217 protocol after Keep tip24 confirm.

## MOP-221 tip (25 Nov 2026)

- MIDI stock MICRO TIMING open USB protocol tip sheet under `evidence/`.
- Documents mop220 miss: identical `m-rec1` / `m-hold-left` MIDI NOTE
  (hold never left that page); MIDI retry lost MIDI mode (SRC FLEX);
  require MIDI on + home not MIDI NOTE + written trig LED + hold then
  LEFT=`0x34` / RIGHT=`0x21` for field `2` confirm. Audio open already
  PASS (MOP-220) — do not re-claim.
- USB consumer: MOP-222 **PASS** (MIDI stock open + field 0 vs 2).

## MOP-222 USB (25 Nov 2026)

- Keep-safe Undo MIDI stock MICRO TIMING open **PASS** (+23/384);
  field 0 vs 2 **PASS** (audio ON GRID). Evidence
  [`evidence/usb-hw-mop222-2026-11-25.md`](evidence/usb-hw-mop222-2026-11-25.md).
- Catalog still **SHUT**. No Accept. Twin left on RAM → ASK JON PC.

## MOP-225 tip (25 Nov 2026)

- Catalog-gate honesty sheet under `evidence/` after LEVEL+Shape PASS,
  stock opens, and `cycles.static` (MOP-214). Updated after mop222 /
  mop230 / mop234: MIDI stock / field 0 vs 2 **PASS**; Keep Accept +
  reboot **PASS**; measured filled; `tests.qualification` still open; no
  force-list.
- See [`evidence/catalog-gate-mop225-2026-11-25.md`](evidence/catalog-gate-mop225-2026-11-25.md).

## MOP-228 tip (25 Nov 2026)

- Keep publish-gate honesty after mop222 stock opens **PASS**: Proven vs
  Open table; what Keep of this package requires (explicit `device_keep`,
  not Undo / tip24 restore); qualification fill recipe + cycles measured
  plan hooked; authorized Keep USB protocol tip-ready (AFK must not run).
- See [`evidence/keep-publish-gate-mop228-2026-11-25.md`](evidence/keep-publish-gate-mop228-2026-11-25.md),
  [`evidence/protocol-mop228-keep-usb-2026-11-25.md`](evidence/protocol-mop228-keep-usb-2026-11-25.md).
  Catalog still **SHUT**. No Accept / Proven invent this tip.

## MOP-230 USB (25 Nov 2026)

- Jon-authorized Keep Accept **PASS** on tip24 (package `53a3e55d…`;
  inv 24→25; companions preserved; card save true) + reboot persistence
  **PASS** after Jon PC. Evidence
  [`evidence/usb-hw-mop230-keep-2026-11-25.md`](evidence/usb-hw-mop230-keep-2026-11-25.md).
- Catalog still **SHUT** (qual Open; measured later filled mop234).

## MOP-232 tip (25 Nov 2026)

- Measured + qualification publish-gate honesty after mop230 Keep **PASS**:
  Proven vs Open; cycles plan + qual recipe retargeted; **no new USB
  protocol** (host ot_emu / cfmeter only). Catalog still **SHUT**.
- See [`evidence/measured-qual-publish-gate-mop232-2026-11-25.md`](evidence/measured-qual-publish-gate-mop232-2026-11-25.md).

## MOP-234 dig (25 Nov 2026)

- DESKTOP ot_emu PC-watch + cfmeter: measured **12688**; load 287.8/287.8;
  stress REACHED. Evidence
  [`evidence/otemu-cycles-mop234-2026-11-25.md`](evidence/otemu-cycles-mop234-2026-11-25.md).
- Catalog still **SHUT** (qual Open).

## MOP-235 tip (25 Nov 2026)

- Qualification publish-gate honesty after mop230 Keep **PASS** + mop234
  measured **PASS**: Proven vs Open; only `tests.qualification` remains;
  recipe A–G next steps retargeted; **no** place / Accept / force-list.
- See [`evidence/qualification-gate-mop235-2026-11-25.md`](evidence/qualification-gate-mop235-2026-11-25.md).

## MOP-236 tip (25 Nov 2026)

- Qualification fill/place attempt: A–G audited; cycles stub in
  `qualification.example.json` (worstCase **12688**; budget **null**);
  place **blocked** (owner review + Open `imageSha256` / memory package
  totals / hardware checks); object **absent**; catalog **SHUT**;
  **stop for Jon**. No Accept / Proven invent / force-list.
- See [`evidence/qualification-gate-mop235-2026-11-25.md`](evidence/qualification-gate-mop235-2026-11-25.md).

## MOP-237 tip (25 Nov 2026)

- Jon-authorized owner-review (G) **places** `tests.qualification`:
  cycles **12688** / budget **47900**; memory battery **2048+4=2052**;
  hardware functional citing mop230 Keep + mop234 measured/load/stress;
  `imageSha256` Keep package `53a3e55d…`. Catalog still **SHUT** at this
  stamp (pin follows mop238).
- See [`evidence/qualification-place-mop237-2026-11-25.md`](evidence/qualification-place-mop237-2026-11-25.md).

## MOP-238 / MOP-240 / MOP-241 tip (25 Nov 2026)

- Catalog **PINNED** + promote (mop238 / #207); packages + native verify
  (mop239); published USB `.mwrm` row (mop240 / #208).
- Tip closeout honesty (MOP-241): current summary sections no longer say
  catalog **SHUT** / qual Open / `module:verify` unrun after those lands;
  historical dig stamps stay as-written. No Accept invent; no Proven invent.
- See [`evidence/catalog-pin-mop238-2026-11-25.md`](evidence/catalog-pin-mop238-2026-11-25.md)
  and [`evidence/publish-closeout-honesty-mop241-2026-11-25.md`](evidence/publish-closeout-honesty-mop241-2026-11-25.md).

