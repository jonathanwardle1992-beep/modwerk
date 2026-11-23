# cfmeter load + stress — trig-prob (MOP-57)

Host: DESKTOP-JH92J0W · Europe/London · 23 November 2026  
Keep-safe: no Accept, no catalog pin, no elemod flash.

## Images (private upstream cache remixes)

| Role | Remix | Notes |
| --- | --- | --- |
| Stock | `test/cfmeter-port` BUILD=92 | CF METER + stock FX + SYNTH/USB; no CF METER IDLE |
| Module | `test/cfmeter-trig-prob` BUILD=93 | stock + TRIG PROB (`tp_trig` 0x40aa7b46) |

Upstream checkout `~/.cache/modwerk-upstream/octabam` HEAD `190f5c45…` (submodules inited).  
OS 1.40C at `~/.cache/modwerk-native/section_3_MAIN_OS.bin`.

## Project

`ot_fresh.py` on the stock image → NOPROJ; `ot_project.set_fx` stamped T8 FX2 = CF METER on all banks/parts; `stage_card.py` → CFMLOAD.

## Load (~12 s / 33,075 frames, same flood both images)

`cfmeter.py --dump` — four 2 s cycles:

| Image | idle % (meter) | isr max µs (per cycle) | longest used |
| --- | ---: | --- | ---: |
| Stock | 0.00 | 154.3, 153.9, 154.2, 153.5 | **154.3** |
| Module | 0.00 | 155.4, 154.9, 155.2, 154.5 | **155.4** |

Δ ISR = 1.1 µs (0.30 % of 362.8 µs frame). Idle meter 0 on both (no CF METER IDLE in cfmeter-port).

## Stress (62 s / 170,887 frames, module image)

- ~3,000 three-byte messages/s + clock 240 BPM; STOP+held note at 7/22/37/52 s then START; Part `callAsMain 0x4004a8a4` mid-run.
- Ended **REACHED**; MIDI queue 0; MIDI OUT 3 bytes (0 after transport).
- Watch hits matched sent note on/off/CC/clock exactly → **dropped 0**; hangs 0; stuck notes 0.

## Side measurement (LEVEL encoder stock_guard)

Exact OS 1.40C hashes for `0x4004eb24` (already used by MOP-58 pad_to=8):

| length | bytes | sha256 |
| ---: | --- | --- |
| 6 | `4feffff048d7` | `3d2695518d50d9d1cd4ed14fd391ccd9891f2ff58024327022f13b891dc99927` |
| 8 | `4feffff048d7003c` | `4c0570fc6ef0682508e64de2367e111c27f895b6b78e58c300b3f2e7b8010118` |
