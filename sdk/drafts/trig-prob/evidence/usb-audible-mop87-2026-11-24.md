# USB audible compare — MOP-87 FLEX drop-preflight then WAV (DESKTOP, 24 Nov 2026)

Host tip: `ebdf5152b` (main after #59 / MOP-86). Keep-safe Undo only.
Twin: RAM `--dev` `5dc7059cb2564384…` (mop71). Package tip-matched
`fd8c97d7443c4ab4…` / **1122 B**. **No Accept. No lifecycle.**

## Keep (pre-twin)

Base `eb6679620d0c9ed7…`, **24** (Mute Modes + Screen Off + tip set), nothing
missing. Media: store `media/mop87-flex-oneshot-drop/00-keep-before.json`.

## Fixture intent vs stills

Intent: FLEX + short non-`RECORDING1` + RTRG/RTIM floor + LOOP OFF + sparse.
Stills: **SRC FLEX** restored (`16-fixture-ready-src.png`). Sample browser
attempted; ready still still shows **`RECORDING1`** — assign did **not** stick
(honest). Short LEN / LOOP OFF / sparse attempted. RTRG at floor-ish (value 1
on one still).

## Drop-counter preflight (required before WAV)

| Probe | Result |
| --- | --- |
| Toast low / high | `T1 PROB 00%` / `100%` |
| Gate low | hits +88171, drops **+14239**, T1 `0000` |
| Gate high | hits +88290, drops **+0**, T1 `7f00` |
| Counter drop gate | **proven** (FLEX path; contrast MOP-85 STATIC drops +0) |

## Audible USB energy (only because preflight passed)

| Path | 00% peak | 100% peak |
| --- | --- | --- |
| MAIN | ~7e-7 | ~7e-7 |
| T1 (ch2–3) | **0.04764** | **0.04766** |
| Hot USB (ch12–13) | **0.1937** | **0.1937** |

T1/hot peaks bit-match mop75/78/80/85 class — **no** PROB-linked energy move.

## Verdict

Drop-counter gate **re-proven on FLEX** under Undo (STATIC mop85 did not).
Audible MAIN/T1 delta **not** proven. Sample still `RECORDING1` on ready
still — non-recorder assign failed. **No catalog pin.** Twin left on RAM,
inventory `[]` → ASK JON power-cycle (MOP-76).

Implication vs STATIC: toast/words alone are not enough; FLEX still arms
`tp_drops`. Next levers: stick a real non-`RECORDING1` assign, or diagnose
STATIC keeps≈hits, or try PHAS bias — not another RECORDING1 peak pass.

Media: store `media/mop87-flex-oneshot-drop/`.
