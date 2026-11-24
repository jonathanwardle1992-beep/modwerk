# USB audible compare — MOP-85 STATIC / non-RECORDING1 one-shot (DESKTOP, 24 Nov 2026)

Host tip: `f59611674` (main after #57 / MOP-82). Keep-safe Undo only.
Twin: RAM `--dev` `5dc7059cb2564384…` (mop71; default WinUSB chunk). Package
tip-matched `fd8c97d7443c4ab4…` / **1122 B**. **No Accept. No lifecycle.**

## Keep (pre-twin)

Base `eb6679620d0c9ed7…`, **24** (Mute Modes + Screen Off + tip set), nothing
missing. Media: store `media/mop85-oneshot-audible/00-keep-before.json`.

## Fixture (different from mop75/78/80)

A01 · **SRC STATIC** · sample **`key gabout`** (not continuous `RECORDING1`).
RTRG/RTIM forced to floor on SRC (`10-src-rtrg-rtim-off.png`,
`16-fixture-ready-src.png`). SRC SETUP **STATIC** + **LOOP OFF**
(`14` / `15` re-verify). Sparse TRIG1+TRIG9 attempt after clear. T2–T8 LEVEL
minimised; T1 boosted. Live TRIG1×8 under STOP as secondary take.

## Toast + counters

| Probe | Result |
| --- | --- |
| Toast low / high / floor | `T1 PROB 00%` / `100%` / `00%` |
| Words T1 low / high | `0000` / `7f00` |
| Gate low | hits +147920, drops **+0**, keeps +147920 |
| Gate high | hits +146489, drops **+0**, keeps +146489 |
| Counter drop gate | **not proven** on this STATIC path |

Toast + PROB words update as on FLEX. Unlike mop75/78/80 FLEX takes, `tp_drops`
did **not** advance at 00% (keeps ≈ hits). Same class of dense hit counts
(~147k / 8 s) as prior FLEX passes despite sparse-grid attempt.

## Audible USB energy

| Path | 00% peak | 100% peak |
| --- | --- | --- |
| MAIN | 0.0115 | 0.0100 |
| T1 (ch2–3) | **0.04766** | **0.04764** |
| Hot USB (ch12–13) | **0.1937** | **0.1937** |
| Live T1 (STOP TRIG1×8) | 0.000807 | 0.000001 |

Pattern PLAY T1/hot peaks bit-match mop75/78/80 class — **no** PROB-linked
energy move. MAIN carried small energy (~0.01) but not a claimed delta
(00% slightly above 100%). Live one-shots near-silent and **inverted**; not
claimed.

## Verdict

Different fixture landed (STATIC + non-`RECORDING1` + RTRG/RTIM off + LOOP OFF).
Toast/words yes. Drop-counter gate and audible MAIN/T1 delta **not** proven on
this path. **No catalog pin.** Twin left on RAM, inventory `[]` → ASK JON
power-cycle (Screen Off soft until Keep returns; MOP-76).

## Keep after power-cycle

Jon power-cycled. Confirmed Europe/London ~12:59, 24 Nov 2026: base
`eb667962…`, tip24, Screen Off + Mute Modes, nothing missing, twin off RAM.
Media: store `media/mop85-oneshot-audible/00-keep-post-pc.json`.

Media: store `media/mop85-oneshot-audible/` (`summary.json`,
`audible-oneshot-log.json`, toasts, STATIC/SETUP/RTRG stills, WAV/JSON pairs,
`99-leave.json`, `00-keep-post-pc.json`).
