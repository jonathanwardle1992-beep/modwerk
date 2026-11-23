# USB audible fixture probe — MOP-64 (DESKTOP, 23 Nov 2026)

Host: DESKTOP-JH92J0W · tip main `6d660b2c6` (after #36) · Keep-safe Undo.

## Keep (post power-cycle)

Base `eb6679620d0c9ed7…`, **24**-module Keep (Mute Modes `73bab3b1` + Screen Off
`66166c56` + companions), nothing missing.

## Twin

RAM `--dev` `b20f20f14e72a195…` (mop49 recipe, default WinUSB chunk). TRIG PROB
package `2dd3f8d8…` / 1074 B was **not loaded** — the voice trig counter never
advanced, so an audible 00%/100% compare would not be honest `tp_trig` proof.
**No Accept.**

## Voice trig counter

Mute-modes field `VOICE_BASE + t·0xA8 + 0x90` (T1 `0x800001a0`) stayed frozen
(`00004000` / BE 16384 for T1) for:

- A01 STATIC PLAY (~3 s): other voice bytes moved; counters did not
- live TRIG1 bursts (stopped and while PLAY)
- STATIC SRC SETUP **LOOP OFF**, then PLAY / TRIG
- T1 switched to **FLEX** (unsaved working Part), LOOP OFF / short LEN, PLAY / TRIG
- banks A–D patterns 01/05/09/13 PLAY 1.2 s (16 patterns)
- wide RAM search around the voice region for a small monotonic trig bump

No 8/16-bit field in the T1 `0xA8` voice struct rose monotonically across eight
TRIG1 presses. Same class as MOP-60/63: MAIN/voice activity without
`0x40006844` / `tp_trig` traffic on this card project.

## Audible

Not claimed. Blocker remains: need a fixture whose PLAY (or live trig) advances
the documented counter before PROB 00% vs 100% MAIN hit-rate can be honest.

## Leave

Inventory `[]`. Ask Jon power-cycle for Keep. No catalog pin / elemod.
