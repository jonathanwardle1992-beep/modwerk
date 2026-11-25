# Micro Timing — evidence hooks

Self-hosted / USB workers drop real results here. Do not invent Keep, cycles, or LCD frames.

| Path | Purpose |
| --- | --- |
| `publish-closeout-honesty-mop241-2026-11-25.md` | MOP-241: tip closeout after #207/#208 — current summaries match PINNED + mwrm; no Accept / Proven invent |
| `catalog-pin-mop238-2026-11-25.md` | MOP-238: Jon-authorized `sdk/catalog.json` pin + promote (cite mop230 / mop234 / mop237) |
| `qualification-place-mop237-2026-11-25.md` | MOP-237: Jon owner-review (G) **places** `tests.qualification` (12688/47900; battery 2052; Keep package image) |
| `qualification-gate-mop235-2026-11-25.md` | MOP-235/236: Proven vs Open; A–G fill attempt — place then blocked; superseded by mop237 place |
| `otemu-cycles-mop234-2026-11-25.md` | MOP-234: DESKTOP ot_emu PC-watch measured **12688** + cfmeter load/stress |
| `host-measured-blocker-mop233-2026-11-25.md` | MOP-233: cloud tip cannot run ot_emu/cfmeter (superseded for numbers by mop234) |
| `measured-qual-publish-gate-mop232-2026-11-25.md` | MOP-232: Proven vs Open after Keep PASS; measured/qual blockers (measured later filled mop234) |
| `keep-publish-gate-mop228-2026-11-25.md` | MOP-228: Keep vs Proven / Open; what Keep of this package requires |
| `protocol-mop228-keep-usb-2026-11-25.md` | Authorized Keep / `device_keep` USB protocol (not AFK Undo) |
| `usb-hw-mop229-2026-11-25.md` | MOP-229: tip24 PASS; Keep of Micro Timing **Open** (Accept not authorized / No Accept AFK) |
| `usb-hw-mop230-keep-2026-11-25.md` | MOP-230: authorized Keep Accept **PASS** + reboot persistence **PASS** (tip24 + Micro Timing still in inv); catalog later **PINNED** mop238 |
| `qualification-fill-recipe-mop228-2026-11-25.md` | QLR-shaped `tests.qualification` fill hooks (placed mop237) |
| `cycles-performance-plan-mop228-2026-11-25.md` | Measured / load / stress plan after static 12720 (**done** mop234) |
| `catalog-gate-mop225-2026-11-25.md` | MOP-225: why catalog stays **SHUT**; Keep PASS mop230; measured mop234; qual → mop235 |
| `performance.json` | ColdFire `schema: 1` — static **12720** (MOP-214); measured **12688** + load/stress (MOP-234); budget **47900** (MOP-237); catalog **PINNED** (MOP-238) |
| `cycles-static-mop214-2026-11-25.md` | MOP-214 object-dump LEVEL walk + honest ot_emu/cfmeter stall |
| `usb-ram-trial-*.md` / `usb-hw-*.md` | Private `.mwrm` digest, base SHA, Undo/Keep outcome |
| `usb-hw-mop25-2026-11-23.md` | MOP-25: private `53a3e55d…` Undo + mid-trial MICRO T on grid |
| `usb-undo-production-mop25.txt` | Production Undo log (Keep Mute Modes + Screen Off intact) |
| `protocol-mop206-level-offset-usb-2026-11-25.md` | Tip sheet that MOP-207 ran |
| `usb-hw-mop207-2026-11-25.md` | MOP-207: LEVEL ±offset LCD PASS; MIDI write separation open |
| `media/hw-level-*-mop207.png` | Unit USB/LCD: ON GRID / +23 / −23 + MIDI TRIG EDIT MICRO T |
| `protocol-mop208-midi-side-usb-2026-11-25.md` | Tip sheet that MOP-210 ran |
| `usb-hw-mop210-2026-11-25.md` | MOP-210: Shape A MIDI LEVEL− PASS; Shape B / trig separation Open |
| `media/hw-midi-shapeA-*-mop210.png` | Unit USB/LCD: TRACK +23 / MIDI +23 / MIDI −23 / TRACK after |
| `protocol-mop212-shape-b-usb-2026-11-25.md` | Tip sheet that MOP-215 ran |
| `usb-hw-mop215-2026-11-25.md` | MOP-215: Shape B ON GRID→MIDI LEVEL+ PASS; trig separation Open |
| `media/hw-shapeB-*-mop215.png` | Unit USB/LCD: TRACK +23 / ON GRID / MIDI ON GRID / MIDI +23 |
| `protocol-mop217-trig-byte-usb-2026-11-25.md` | Tip sheet that MOP-220 ran |
| `usb-hw-mop220-2026-11-25.md` | MOP-220: audio stock MICRO TIMING open PASS; MIDI stock / field 0 vs 2 Open |
| `media/hw-trig-*-mop220.png` | Unit USB/LCD: ON GRID / MIDI +23 / audio MICRO TIMING / MIDI NOTE miss |
| `protocol-mop221-midi-stock-usb-2026-11-25.md` | Tip sheet that MOP-222 ran |
| `usb-hw-mop222-2026-11-25.md` | MOP-222: MIDI stock MICRO TIMING open **PASS** (+23/384); field 0 vs 2 **PASS** |
| `media/hw-midi-stock-*-mop222.png` | Unit USB/LCD: MIDI MICRO TIMING +23 / audio ON GRID |
| `media/` | Unit USB/LCD PNGs + capture provenance (not `ot_emu`) |

`../media/` already holds headless emulator frames only. `../BUILDABILITY.md`
explains private package rebuild and why there is no `runtime.json`
(Detour-only CF_PATCH). Catalog-gate honesty (MOP-225): LEVEL+Shape LCD
**PASS**; audio + MIDI stock MICRO TIMING open **PASS**; field 0 vs 2
**PASS** (mop222); `cycles.static` filled. Keep Accept + reboot **PASS**
(mop230). Measured / load / stress **filled** (MOP-234:
[`otemu-cycles-mop234-2026-11-25.md`](otemu-cycles-mop234-2026-11-25.md)).
`tests.qualification` **placed** (MOP-237 owner review G). Catalog
**PINNED** (MOP-238 / #207; cite Keep mop230 + measured mop234 + qual
place mop237). Published USB `.mwrm` (MOP-240 / #208). Tip closeout
honesty: [`publish-closeout-honesty-mop241-2026-11-25.md`](publish-closeout-honesty-mop241-2026-11-25.md).
Prior shut stamps remain historical —
[`catalog-pin-mop238-2026-11-25.md`](catalog-pin-mop238-2026-11-25.md),
[`qualification-place-mop237-2026-11-25.md`](qualification-place-mop237-2026-11-25.md),
[`qualification-gate-mop235-2026-11-25.md`](qualification-gate-mop235-2026-11-25.md),
[`otemu-cycles-mop234-2026-11-25.md`](otemu-cycles-mop234-2026-11-25.md),
[`measured-qual-publish-gate-mop232-2026-11-25.md`](measured-qual-publish-gate-mop232-2026-11-25.md),
[`keep-publish-gate-mop228-2026-11-25.md`](keep-publish-gate-mop228-2026-11-25.md)
and
[`catalog-gate-mop225-2026-11-25.md`](catalog-gate-mop225-2026-11-25.md).
