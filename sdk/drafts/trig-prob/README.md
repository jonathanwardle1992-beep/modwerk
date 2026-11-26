# Trig Prob

Version: `0.1.0-experimental` · author: [@jonathanwardle1992-beep](https://github.com/jonathanwardle1992-beep)

Per-track trig probability (0–100%) that any audio-track LFO can modulate
through a new PMTR destination, **PROB**. ColdFire only (no DSP, no effect
slot). Original OS 1.40C.

**Experimental / not catalog-listed.** USB packages contribute
`ot_lfo_pmtr_dest` (PROB) and drop base-owned count/formatter/beq/lea
alone-sink sites (#21/#23/#25). MOP-58 wires FUNC+TRACK+LEVEL (TRACK hold +
plain LEVEL pad_to=8). Still conflicts with Mute Modes (trig) and Play Modes
(TRACK site); not in `sdk/catalog.json`. Keep-safe Undo USB **ran** (mop160 / #132) — toast LCD OK; T1 words stuck
`4000`; WAV peaks null → **audibleProven false** (**not** 9/9 after #1–#8
proven). Catalog pin stays **SHUT** — do **not** force-list or invent
readiness. Checklist:
[MOP-113 / MOP-162](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#catalog-gate-checklist-mop-113).
Honesty after mop160 dig:
[MOP-291](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#trig-prob-catalog-gate-honesty-mop-291)
(tip audible digs exhausted; **ASK JON**). Keep-safe audible protocol tip
(historical; dig ran):
[MOP-111 fixture](evidence/next-audible-fixture-mop111-2026-11-24.md)
(queue lever #9 after MOP-100; catalog gates MOP-81/86/90). See
[TESTING.md](TESTING.md) and [INVESTIGATION.md](INVESTIGATION.md).

![Trig Prob thumbnail: probability bars feeding LFO PMTR PROB](presentation/thumbnail.svg)

## Overview

Stock Octatrack has trig conditions (A:B, FILL, …) but no continuous
per-track probability percentile that LFOs can address. Trig Prob adds
one:

- Each audio track has a probability 0–127 (shown as 0–100%).
- Default **127 (100%)**: installing the module alone does not change
  which trigs fire.
- Lower the value (or modulate it) and each would-be trig is kept or
  dropped by a roll against that percentile.
- On LFO SETUP, **PMTR** gains **PROB** (index 30). Point an LFO at it and
  use DEP / WAVE / MULT / TRIG as usual; p-locks and scenes that move DEP
  or the destination path apply through stock.

Tempo, track speed, swing and trig conditions stay stock. Probability runs
after stock has decided a trig would fire.

## Controls

| Control | Access | Values | Default |
| --- | --- | --- | --- |
| PROB (per track) | Hold **FUNC** + **TRACK n**, turn **LEVEL** | 0–100% (internal 0–127) | 100% |
| LFO → PROB | LFO SETUP → **PMTR = PROB** | stock LFO page | — |

No effect slot and no Part knob page of its own. The live value LFOs write
is the destination halfword for that track (`tp_prob_w`); the panel edits
the base byte and refreshes that word.

## Usage

### Quick tutorial

1. Include Trig Prob in a private/native build once guards are filled (not
   yet offered in the public configurator). Select an audio track with a
   steady pattern of trigs.
2. Hold FUNC and the track’s TRACK key, turn LEVEL down to about 50%. You
   should hear roughly half the trigs; the toast reads `Tn PROB 50%`.
3. Hold FUNC and press LFO. Set PMTR to PROB, WAVE to RND or SQR, DEP up,
   TRIG to HOLD or FREE. Probability now moves with the LFO. Stop or set
   PROB back to 100% to restore every trig.

## Compatibility and limitations

- OS 1.40C. Audio tracks T1–T8 only in 0.1.0; MIDI tracks and MIDI LFOs
  are not wired.
- **Conflicts with Mute Modes** while both would claim the new-trig voice
  starter (`0x40006844`). A future base-owned trig-gate event should
  replace that conflict.
- Stock trig conditions still run; probability is an extra gate after
  them (intended). Not verified beside Play Modes’ remapped steps.
- Opening a project that somehow stored PMTR=30 without the module is
  undefined until the label/count behaviour without the module is
  measured (expected: stock clamps or draws an empty label).
- `--dev` twin Undo (MOP-43 / MOP-49 / MOP-52): SETUP PMTR scrolls to **PROB**.
  USB MAIN capture works (WDM-KS); panel toast proven (incl. 00%). **MOP-74**:
  package hit/keep/drop counters prove `tp_trig` traffic and gate (T1 00% →
  drops; 100% → no new drops). Voice `+0x90` still frozen; audible MAIN WAV
  compare still open (see evidence/usb-fire-gate-mop74-2026-11-24.md).
  `cycles.static` / `cycles.measured` **640** (MOP-55 ot_emu); cfmeter load
  ISR **154.3→155.4 µs** and 62 s stress OK (MOP-57 ot_emu).

## Tests and measurements

See [TESTING.md](TESTING.md), `evidence/usb-audible-mop52-2026-11-23.md`,
`evidence/otemu-cycles-mop55-2026-11-23.md`, and
`evidence/cfmeter-load-stress-mop57-2026-11-23.md`.
`evidence/performance.json` has static=measured 640; load/stress filled (emulator).

## Authorship and licences

jonathanwardle1992-beep: design, ColdFire unit, documentation and
thumbnail. MIT, [LICENSE](LICENSE). Site plan cites published octabam
LFO and playmodes notes (addresses and SHA-256 guards only; no stock
bytes). No Elektron firmware or extracted tables are included.

## Screens and audio

Hardware SETUP PMTR=PROB panel PNGs live under `evidence/media/` (and the
Project store `media/mop49-prob-hw/`). Catalogue `otUi` + `media/capture.json`
provenance still needs an honest emulator or declared hardware capture
record before publication. The module makes no sound of its own.
