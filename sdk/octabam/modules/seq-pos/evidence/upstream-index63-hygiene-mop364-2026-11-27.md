# Upstream tip hygiene + index-63 after mop359 (MOP-364)

Europe/London · 27 November 2026. Tracker **MOP-364**. Tip-only after
fork [#325](https://github.com/jonathanwardle1992-beep/modwerk/pull/325)
(MOP-359) + [#326](https://github.com/jonathanwardle1992-beep/modwerk/pull/326)
(MOP-356 USB) + USB mop360/361 (#327/#328) landed on fork `main`. Tip
arm started as tracker MOP-361 but renumbered to **MOP-364** to avoid
USB collision. **No USB. No hook renumber. No upstream merge. Do not
invent indexes.**

## What changed since mop359

`repeat98/main` moved again (~3 commits after mop359’s #2269 rebase to
`fe26d2017f4a…`). Fresh mergeability vs `upstream/main` (`b925c29f9…`):

| Upstream PR | Role | Tip SHA | vs `repeat98/main` | merge state |
| --- | --- | --- | --- | --- |
| [#2261](https://github.com/repeat98/modwerk/pull/2261) | Base `ot_lfo_pmtr_dest` **63** | `9cd7428c47c5…` | behind **394** / ahead 1 | **DIRTY** — leave alone |
| [#2268](https://github.com/repeat98/modwerk/pull/2268) | Tempo listing | `bcfe24cc1d15…` | behind **186** / ahead 8 | **DIRTY** — leave alone |
| [#2269](https://github.com/repeat98/modwerk/pull/2269) | Seq Pos listing | **`5f1808bf687a…`** | behind **0** / ahead 1 | **CLEAN** — **rebased** this tip (was `fe26d2017f4a…`, behind 3) |
| [#2271](https://github.com/repeat98/modwerk/pull/2271) | Base `ev_audio_step` **63** | `2619cb02cb4c…` | behind **186** / ahead 1 | **DIRTY** — leave alone |
| [#2193](https://github.com/repeat98/modwerk/pull/2193) | Micro Timing first-release | `f4e4768f6e1a…` | behind **395** / ahead 1 | **DIRTY** — leave alone |
| Fork [#243](https://github.com/jonathanwardle1992-beep/modwerk/pull/243) | same tip as #2271 vs fork `main` | `2619cb02cb4c…` | wrong target | **DIRTY** — not AFK docs |

Upstream `main` max hook index is still **62** (`ev_frame_deadline`). Both
#2261 and #2271 still append `"index": 63`. Clash **stands**.

## Hygiene this tip

1. Rechecked #2269 — still **CLEAN** / `MERGEABLE` (draft `blocked` only);
   rebased `cursor/seq-pos-publish-f021` onto `upstream/main` →
   force-with-lease **`5f1808bf687a…`** (behind 0 / ahead 1). **No merge.**
2. Skipped conflicted rebases: #2193, #2261, #2268, #2271 (all still DIRTY).
3. Did **not** AFK-merge or rebase fork #243 onto fork `main`.
4. No other open CLEAN empty docs PRs on the fork at tip start — only #243
   (DIRTY); this tip’s own docs PR is the AFK-merge candidate.

## Still true (mop277 plan)

Whichever Base merges second rebases **63 → 64**. Do **not** renumber while
both are open.

- If #2271 lands first → #2261 → **64**; rebuild/reprice Tempo [#2268](https://github.com/repeat98/modwerk/pull/2268)
  (still needs conflict resolve).
- If #2261 lands first → #2271 → **64**; then #2269 already tip-fresh —
  green `module:doctor` before owner merge.

Full steps:
[`upstream-index63-rebase-mop277-2026-11-26.md`](upstream-index63-rebase-mop277-2026-11-26.md).

## Out of scope

- Merging any upstream Base or listing PR (Jannik)
- Conflicted rebases (#2193, #2261, #2268, #2271)
- Fork #243 rebase / AFK merge
- USB / Accept / Proven invent / dens / cycle reinvent
