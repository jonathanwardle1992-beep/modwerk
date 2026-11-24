# USB fire-gate counters — MOP-74 (DESKTOP, 24 Nov 2026)

Host: DESKTOP-JH92J0W · tip `2fec13733` (after #46) · Keep-safe Undo.

## Keep / twin

Keep before twin: `eb667962…`, **24** (Mute Modes + Screen Off + tip set),
nothing missing. Accidental `device lifecycle` residue removed with Accept of
removal alone (same as MOP-67). Twin RAM `--dev` `5dc7059c…` (mop71 recipe;
default WinUSB chunk). **No Accept** of trial packages. Inventory after Undo
`[]`.

## Package counters (new path)

`tp_trig` bumps `tp_hits` / `tp_keeps` / `tp_drops` immediately after
`tp_prob_w` (USB peeks `wordsPtr+16..+24`). Detour site `0x40006844` → jmp
installed (`4ef940d23100`).

| Probe | deltaHits | deltaKeeps | deltaDrops |
| --- | ---: | ---: | ---: |
| A01 PLAY ~3.5 s | 65323 | 65323 | 0 |
| Live TRIG1×12 stopped | 43231 | 43231 | 0 |
| Live TRIG1×12 under PLAY | 49249 | 49249 | 0 |
| Banks A–D pats 01/05/09/13 | 16/16 HIT | — | — |

Voice `VOICE_BASE+t·0xA8+0x90` stayed frozen (same as MOP-64). Package
counters are the traffic oracle on this card project.

## Gate proof (T1 only)

| Setting | words T1 | deltaHits | deltaKeeps | deltaDrops |
| --- | --- | ---: | ---: | ---: |
| PROB 00% | `0000…` | 60207 | 51606 | **8601** |
| PROB 100% | `7f00…` | 60256 | 60256 | **0** |

Other tracks stayed at 100% during the 00% pass (mixed keeps expected).
**Counter-level gate proven.** Audible MAIN WAV hit-rate compare not run this
pass.

## Limits

- Hit rate is high vs a sparse pattern trig model; claim is “site traffic +
  roll gate”, not a calibrated trig-per-step count.
- Conflicts with Mute Modes on `0x40006844` remain for catalog coexistence.
- No catalog pin / elemod / Keep wipe.
