# USB audible compare — MOP-80 sparse / one-shot fixture (DESKTOP, 24 Nov 2026)

Host tip: `0e5a19580` (main after #52 / MOP-79). Keep-safe Undo only.
Twin: RAM `--dev` `5dc7059cb2564384…` (mop71; default WinUSB chunk). Package
`fd8c97d7443c4ab4…` / **1122 B**. **No Accept. No lifecycle.**

## Keep (pre-twin)

Base `eb6679620d0c9ed7…`, **24** (Mute Modes + Screen Off + tip set), nothing
missing. Media: store `media/mop80-sparse-audible/00-keep-before.json`.

## Fixture (sparse / one-shot attempt)

A01 · SRC FLEX · `RECORDING1`. SRC SETUP showed **FLEX** with **LOOP OFF**
(screens `08` / `09` re-verify). Short LEN on SRC. Attempted T1 grid clear
(TRIG+NO steps 1–16) then place TRIG1+TRIG9 only. Also a live TRIG1 one-shot
burst compare under STOP. T2–T8 LEVEL minimised; T1 boosted.

## Toast + counter gate

| Probe | Result |
| --- | --- |
| Toast low / high / floor | `T1 PROB 00%` / `100%` / `00%` |
| Gate low | hits +186531, drops **+39073**, T1 `0000` |
| Gate high | hits +186644, drops **+0**, T1 `7f00` |
| Counter gate | **proven** |

## Audible USB energy

| Path | 00% peak | 100% peak |
| --- | --- | --- |
| MAIN | ~7e-7 | ~7e-7 |
| T1 (ch2–3) | **0.04766** | **0.04764** |
| Hot USB (ch12–13) | **0.1937** | **0.1937** |
| Live T1 (STOP TRIG1×8) | 0.000257 | 0.000002 |

Pattern PLAY peaks bit-match mop75/78 class — **no** PROB-linked energy move.
Live one-shots were near-silent and **inverted** (00% slightly above 100%);
not claimed. Hit deltas stayed ~186k despite the sparse-grid attempt (same
class as dense mop75/78), so either the clear/place did not stick on the
card pattern or package counters are not sparse-pattern-limited on this
fixture. RTRG/RTIM appeared engaged on SRC stills — may sustain dense
fires into `RECORDING1` even with LOOP OFF.

## Verdict

Counter/toast gate reconfirmed. Sparse / LOOP OFF / live-one-shot attempt did
**not** prove audible drop. **No catalog pin.** Twin left on RAM → ASK JON
power-cycle (Screen Off soft until Keep returns; MOP-76).

Media: store `media/mop80-sparse-audible/` (`summary.json`,
`audible-sparse-log.json`, toasts, SETUP/LOOP OFF stills, WAV/JSON pairs,
`99-leave.json`).
