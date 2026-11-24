# USB audible compare — MOP-78 LOOP OFF fixture (DESKTOP, 24 Nov 2026)

Host: DESKTOP-JH92J0W · tip `be70c6f4` (after #50 / MOP-77) · Keep-safe Undo.

## Keep / twin

Keep before twin: `eb667962…`, **24** (Mute Modes + Screen Off + tip set).
Twin RAM `--dev` `5dc7059c…` (mop71 recipe; default WinUSB chunk). Tip-matched
package `fd8c97d7…` / 1122 B. **No Accept / lifecycle.** Inventory after Undo
`[]`. Jon power-cycled; Keep restored (`eb667962…` / 24 / Screen Off).

## Fixture (LOOP OFF / trig-gated attempt)

A01 · SRC FLEX · `RECORDING1`. SRC SETUP showed **FLEX** cursor with **LOOP OFF**
before slot YES (`06-setup-after-flex-yes.png`). Later YES/RIGHT briefly opened
LOAD FILE TO RECORDING 1; final SRC page is FLEX/`RECORDING1` with T2–T8 level
floored. Toast `T1 PROB 00%` / `100%` / floor `00%` reconfirmed.

## Toast + counter gate

| Setting | T1 word | deltaHits | deltaKeeps | deltaDrops |
| --- | --- | ---: | ---: | ---: |
| PROB 00% | `0000` | 185105 | 146096 | **39009** |
| PROB 100% | `7f00` | 186428 | 186428 | **0** |

Counter-level fire-gate **proven** (extends MOP-74/75).

## Audible MAIN / track / CUE

WDM-KS 20-ch capture during the same PLAY windows:

| Path | Peak @ 00% | Peak @ 100% | −40 dBFS onsets |
| --- | ---: | ---: | --- |
| MAIN ch0–1 | ~7e-7 | ~7e-7 | 0 / 0 |
| T1 ch2–3 | 0.04766 | 0.04766 | no separating delta |
| Hot pair ch12–13 | 0.1937 | 0.1937 | identical |

**Audible fire-gate drop not proven.** Peaks match MOP-75 bit-for-bit on this
card/USB map despite the LOOP OFF attempt. No forged claim. Catalog pin stays
forbidden.

## Limits

- Fixture navigation entered a LOAD FILE dialog after LOOP OFF was visible;
  LOOP OFF stickiness through that path is not independently re-verified on a
  later SETUP still.
- Continuous / non-trig USB energy on track/hot pairs remains the honest
  blocker for publication.
- Conflicts with Mute Modes on `0x40006844` unchanged.
- No catalog pin / elemod / Keep wipe / lifecycle.

## Cross

- MOP-75 non-result: `evidence/usb-audible-mop75-2026-11-24.md`
- MOP-77 catalog gate: `evidence/catalog-gate-mop77-2026-11-24.md`
- Twin soft Screen Off trap: MOP-76 / `docs/OCTATRACK_HARDWARE_TRAPS.md`
