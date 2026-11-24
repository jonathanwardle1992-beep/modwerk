# USB stuck-sample twin — MOP-98 (DESKTOP, 24 Nov 2026)

Host tip: `023cf9df4` (main after Keep restore). Keep-safe Undo only.
Twin: RAM `--dev` `5dc7059cb2564384…` (mop71). Package tip-matched
`fd8c97d7443c4ab4…` / **1122 B**. **No Accept. No lifecycle.**

## Keep (pre-twin)

Base `eb6679620d0c9ed7…`, **24** (Mute Modes + Screen Off + tip set).
Media: store `media/mop91-stuck-sample/00-keep-before.json` (after Jon PC).

## Stick gate (product of this lever)

Strategy: assign non-`RECORDING1` under **STATIC** first (mop85 path), then
switch machine to **FLEX**, then RTRG/RTIM floor / LOOP OFF / sparse.

| Still | Observed |
| --- | --- |
| `09b-src-after-static-assign.png` | **SRC STATIC** · sample **`key gabout`** (stuck) |
| `16-fixture-ready-src.png` | **SRC FLEX** · sample **`RECORDING1`** (reset) |

**Stick on FLEX: failed.** Switching STATIC→FLEX restored `RECORDING1`.
Protocol abort: **no** drop-counter preflight, **no** WAV (would only re-run
the mop87 FLEX/`RECORDING1` class).

## Drop / WAV

| Gate | Status |
| --- | --- |
| Stick non-`RECORDING1` on FLEX SRC | **Not** proven |
| Drop-counter preflight | **Skipped** (stick abort) |
| Audible MAIN/T1 peak delta | **Not** proven / not measured |

## Leave

Undo trial → inventory `[]`. Twin left on RAM → **ASK JON power-cycle**
(MOP-76 / Screen Off soft). Never Accept.

## Verdict

Non-`RECORDING1` assign **does** stick under STATIC (`key gabout`). It does
**not** survive a subsequent FLEX machine select on this twin path. Catalog
stays closed. Next levers: assign while already on FLEX with a stick that
survives (different browser path), run drop/WAV on STATIC with stuck
`key gabout` only if a separate gate allows it, or histogram / PHAS paths
from MOP-111 — not another blind FLEX/`RECORDING1` peak pass.

Media: store `media/mop91-stuck-sample/` · build
`modwerk-builds/mop98-stuck-sample/publish/`.
