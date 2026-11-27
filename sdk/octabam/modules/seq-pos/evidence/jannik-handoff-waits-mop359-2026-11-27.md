# What still waits on Jannik — tip handoff (MOP-359)

Europe/London · 27 November 2026. Tracker **MOP-359**. Tip-only. **No
upstream merge from this tip. No USB. No Proven invent.**

Companion hygiene:
[`upstream-index63-hygiene-mop359-2026-11-27.md`](upstream-index63-hygiene-mop359-2026-11-27.md).

## Owner / Jannik first-release queue (do not AFK-merge)

| PR | Role | Tip state after mop359 | What Jannik still owns |
| --- | --- | --- | --- |
| [#2261](https://github.com/repeat98/modwerk/pull/2261) | Base `ot_lfo_pmtr_dest` @63 | **DIRTY** · behind 391 | Conflict resolve + index-63 clash vs #2271 + owner base rebuild |
| [#2271](https://github.com/repeat98/modwerk/pull/2271) | Base `ev_audio_step` @63 | **DIRTY** · behind 183 | Conflict resolve (`octatrack-base-sources.json`) + clash vs #2261 + owner base rebuild |
| [#2268](https://github.com/repeat98/modwerk/pull/2268) | Tempo listing 0.1.0-experimental | **DIRTY** · behind 183 | Conflict resolve + needs #2261 land (+ rebuild/reprice if Base → 64) |
| [#2269](https://github.com/repeat98/modwerk/pull/2269) | Seq Pos listing 0.1.0-experimental | **CLEAN** tip `fe26d2017f4a…` · behind 0 | Needs #2271 land + green `module:doctor` + owner first-release merge |
| [#2193](https://github.com/repeat98/modwerk/pull/2193) | Micro Timing 0.1.1-experimental | **DIRTY** · behind 392 | Catalog conflict + first-release review |

Index-63 clash plan (mop277) **stands**: second Base → **64**. Do **not**
renumber while both Bases are open. Agents must **not** merge these into
`repeat98/main`.

## Tip-side already done (not waiting on Jannik)

| Lane | Stamp |
| --- | --- |
| mop357 latch/rising campaign tally | Latch **41/41**; rising **21/41** — not overall Proven |
| mop358 cycles / cpuPrice honesty | `performance.json` **752/752** + stress 62 s; listing cpuPrice **0** |
| mop359 #2269 rebase | behind **0** / CLEAN — leave for doctor after Base |
| Fork tip docs #323 / #324 | Merged; mop359 docs PR follows |
| dens / USB digs | Parked; resume on Jon **`p`** (separate arm) |

## Not for AFK tip merge

Fork [#243](https://github.com/jonathanwardle1992-beep/modwerk/pull/243) —
same tip branch as upstream #2271, wrong target vs fork `main`, **DIRTY**.
Real Base path is upstream #2271.
