# USB audible compare — MOP-75 (DESKTOP, 24 Nov 2026)

Host: DESKTOP-JH92J0W · tip `eb1ac5d8` (after #47) · Keep-safe Undo.

## Keep / twin

Keep before twin: `eb667962…`, **24** (Mute Modes + Screen Off + tip set),
nothing missing. Twin RAM `--dev` `5dc7059c…` (mop71 recipe; default WinUSB
chunk). Tip-matched package `fd8c97d7…` / 1122 B. **No Accept.** Inventory
after Undo `[]`. **ASK JON power-cycle** to restore Keep Screen Off.

## Toast + counter gate

TRACK→FUNC→LEVEL on A01 FLEX/`RECORDING1`:

| Setting | T1 word | deltaHits | deltaKeeps | deltaDrops |
| --- | --- | ---: | ---: | ---: |
| PROB 00% | `0000` | 184969 | 145994 | **38975** |
| PROB 100% | `7f00` | 185804 | 185804 | **0** |

Counter-level fire-gate **proven** (extends MOP-74).

## Audible MAIN / track / CUE

WDM-KS 20-ch capture during the same PLAY windows:

| Path | Peak @ 00% | Peak @ 100% | −40 dBFS onsets |
| --- | ---: | ---: | --- |
| MAIN ch0–1 | ~7e-7 | ~7e-7 | 0 / 0 |
| T1 ch2–3 | 0.04766 | 0.04766 | no separating delta |
| Hot pair ch12–13 | 0.1937 | 0.1937 | identical |

**Audible fire-gate drop not proven.** MAIN is silent; track/CUE energy is
present but does not move with PROB on this fixture. Likely continuous
FLEX/`RECORDING1` energy (loop/sustain) rather than new-trig-gated hits on the
captured pairs. No forged claim.

## Limits

- Same high hit-rate class as MOP-74 (site traffic + roll gate, not calibrated
  trigs-per-step).
- Conflicts with Mute Modes on `0x40006844` remain for catalog coexistence.
- No catalog pin / elemod / Keep wipe / lifecycle.

## Cross

- MOP-74 counters: `evidence/usb-fire-gate-mop74-2026-11-24.md`
- Earlier silent/fixture notes: mop63 / mop64 evidence
