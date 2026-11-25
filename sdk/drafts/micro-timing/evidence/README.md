# Micro Timing — evidence hooks

Self-hosted / USB workers drop real results here. Do not invent Keep, cycles, or LCD frames.

| Path | Purpose |
| --- | --- |
| `performance.json` | ColdFire `schema: 1` — **static 12720** (MOP-214); measured / load / stress still null |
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
| `protocol-mop221-midi-stock-usb-2026-11-25.md` | Tip sheet for next USB: MIDI stock MICRO TIMING open + field 2 |
| `media/` | Unit USB/LCD PNGs + capture provenance (not `ot_emu`) |

`../media/` already holds headless emulator frames only. `../BUILDABILITY.md`
explains private package rebuild and why there is no `runtime.json`
(Detour-only CF_PATCH). Promotion still needs audio/MIDI trig-byte
separation, measured/load/stress performance (`perf:audit -- check` still
fails until those fill; static alone is MOP-214), a filled
`tests.qualification`, and owner review before `sdk/octabam/modules/` or a
catalog pin.
