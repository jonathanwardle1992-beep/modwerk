# USB audible PROB dig — MOP-160 exhaust fixtures (DESKTOP, 24 Nov 2026)

After [#134](https://github.com/jonathanwardle1992-beep/modwerk/pull/134)
honestNullAudible (gate pass, peaks identical) + Jon PC. Keep tip24 →
twin `5dc7059c…`. Alone **1122 B**, LFO park before toast. **No Accept.**

## Keep / twin

| Step | Result |
| --- | --- |
| Keep tip24 | `eb667962…`, inv **24** |
| Twin | mop71 RAM boot → `5dc7059c…` |

## Attempts (each: toast words + drops gate, then WAV A/B)

All five kept **gate PASS** (`0000`/`7f00`, Δdrops ≫0 → 0). None moved
USB energy with PROB.

| # | Fixture | playMode | T1 peak 00% | T1 peak 100% | Hot 00%/100% | energyMove |
| --- | --- | --- | ---: | ---: | --- | --- |
| A | LOOP OFF + short + sparse | pattern | 0.04759 | 0.04759 | 0.1937 / 0.1937 | **no** |
| B | cleared grid + live TRIG1 under PLAY | live-play | 0.04761 | 0.04759 | 0.1937 / 0.1937 | **no** |
| C | STOP + live TRIG1 only | live-stop | ~4e-5 | ~8e-7 | ~7.5e-5 both | **no** (near silence) |
| D | FLEX stick attempt + LOOP OFF + sparse | pattern | 0.04759 | 0.04759 | 0.1937 / 0.1937 | **no** |
| E | after D, live TRIG under PLAY | live-play | 0.04759 | 0.04759 | 0.1937 / 0.1937 | **no** |

### Stick assign (D)

SRC still after YES browser: still **`RECORDING1`** / FLEX
(`D-src-after.png`) — mop98-class stick fail. LEN still full on still;
RTRG/RTIM floored on SRC params stills.

### Reading

USB T1 ~0.047 and hot ~0.1937 are **bit-stable across 00%/100%** while
`tp_drops` separates — same mop75/78/80/85/87 class. Energy on those
channels is **not** the gated trig path. Live-stop is near silent at both
arms (no hearable fire-gate). Non-`RECORDING1` assign did not stick.

**Dead end** for this tip-matched package + this card project’s
FLEX/`RECORDING1` / live-TRIG USB capture path: counter gate is proven;
audible PROB energy is **not**. Catalog stays SHUT.

## Undo / leave

Undo → `[]`. Twin on RAM → **ASK JON power-cycle**. Media:
store `media/mop160-prob-dig/`.
