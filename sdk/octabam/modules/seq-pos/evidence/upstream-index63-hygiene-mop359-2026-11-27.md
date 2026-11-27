# Upstream tip hygiene + index-63 after mop358 (MOP-359)

Europe/London · 27 November 2026. Tracker **MOP-359**. Tip-only after
fork [#324](https://github.com/jonathanwardle1992-beep/modwerk/pull/324)
(MOP-358) merged. **No USB. No renumber. No upstream merge. Do not invent
indexes.**

## What changed since mop358

`repeat98/main` moved (~183 commits after the mop357 behind-0 tips). Fresh
merge-tree vs `upstream/main` (`2abd7c3ee…`):

| Upstream PR | Role | Tip SHA | vs `repeat98/main` | merge-tree |
| --- | --- | --- | --- | --- |
| [#2261](https://github.com/repeat98/modwerk/pull/2261) | Base `ot_lfo_pmtr_dest` **63** | `9cd7428c47c5…` | behind **391** / ahead 1 | **DIRTY** — leave alone |
| [#2268](https://github.com/repeat98/modwerk/pull/2268) | Tempo listing | `bcfe24cc1d15…` | behind **183** / ahead 8 | **DIRTY** (`sdk/catalog.json` / `module-documents.json`) — leave alone |
| [#2269](https://github.com/repeat98/modwerk/pull/2269) | Seq Pos listing | **`fe26d2017f4a…`** | behind **0** / ahead 1 | **CLEAN** — **rebased** this tip (was `6976b14e3218…`) |
| [#2271](https://github.com/repeat98/modwerk/pull/2271) | Base `ev_audio_step` **63** | `2619cb02cb4c…` | behind **183** / ahead 1 | **DIRTY** (`octatrack-base-sources.json`) — leave alone |
| [#2193](https://github.com/repeat98/modwerk/pull/2193) | Micro Timing first-release | `f4e4768f6e1a…` | behind **392** / ahead 1 | **DIRTY** (catalog) — leave alone |
| Fork [#243](https://github.com/jonathanwardle1992-beep/modwerk/pull/243) | same tip as #2271 vs fork `main` | `2619cb02cb4c…` | wrong target | **DIRTY** — not AFK docs |

Upstream `main` max hook index is still **62** (`ev_frame_deadline`). Both
#2261 and #2271 still append `"index": 63`. Clash **stands**.

## Hygiene this tip

1. Rebased only the CLEAN tip: Seq Pos [#2269](https://github.com/repeat98/modwerk/pull/2269)
   `cursor/seq-pos-publish-f021` onto `upstream/main` → force-with-lease
   `fe26d2017f4a…` (behind 0 / ahead 1). **No merge.**
2. Skipped conflicted rebases: #2193, #2261, and newly DIRTY #2268 / #2271.
3. Did **not** AFK-merge or rebase fork #243 onto fork `main`.

## Still true (mop277 plan)

Whichever Base merges second rebases **63 → 64**. Do **not** renumber while
both are open.

- If #2271 lands first → #2261 → **64**; rebuild/reprice Tempo [#2268](https://github.com/repeat98/modwerk/pull/2268)
  (now also needs conflict resolve).
- If #2261 lands first → #2271 → **64**; then #2269 already tip-fresh —
  green `module:doctor` before owner merge.

Full steps:
[`upstream-index63-rebase-mop277-2026-11-26.md`](upstream-index63-rebase-mop277-2026-11-26.md).

## Out of scope

- Merging any upstream Base or listing PR (Jannik)
- Conflicted rebases (#2193, #2261, #2268, #2271)
- Fork #243 rebase / AFK merge
- USB / Accept / Proven invent / dens / cycle reinvent
