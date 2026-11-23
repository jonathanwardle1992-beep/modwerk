# USB audible / trig-pattern — MOP-63 (DESKTOP, 23 Nov 2026)

Host: DESKTOP-JH92J0W · tip `76b204e21` (main after #35) · Keep-safe Undo.

## Keep (pre twin)

After Jon’s tip-base update (MOP-62): base `eb6679620d0c9ed7…`, 24-module Keep
inventory (Mute Modes + Screen Off + companions), nothing missing.

## Twin

RAM `--dev` `b20f20f14e72a195…` (mop49 recipe, default WinUSB chunk). Private
TRIG PROB `2dd3f8d8…` / 1074 B. **No Accept.**

## Toast

TRACK then FUNC then LEVEL: `T1 PROB 00%` and `T1 PROB 100%` on A01 STATIC
(store `media/mop63-trig-pattern/10-toast-low.png`, `12-toast-high.png`).

## Pattern / voice trig counter

Mute-modes counter `VOICE_BASE + t·0xA8 + 0x90` did **not** advance for:

- full banks A–D × 16 patterns (PLAY ~2.2 s)
- BANK-forced A–H subsample (patterns 1/5/9/13)
- live TRIG1 while stopped and while playing A01

PLAY on A01 did move DSP active bytes (T1 0→2). So this card’s MAIN energy
is still not new-trig traffic through `tp_trig` / `0x40006844` (same class as
MOP-60 STATIC A04).

## Audible (WDM-KS device 21, MAIN L/R)

Peak **0.004416** identical for PLAY with no module, PROB low, high, and floor.
−40 dBFS onsets = 0 in every take. **No honest fire-gate drop claimed.**

## Leave

Undo → inventory `[]`. Ask Jon power-cycle for Keep. No catalog pin / elemod.
