# Upstream index-63 clash hygiene after mop357 (MOP-358)

Europe/London · 27 November 2026. Tracker **MOP-358**. Tip-only after
fork [#323](https://github.com/jonathanwardle1992-beep/modwerk/pull/323)
(MOP-357) merged and mop357 rebased clean upstream heads. **No USB. No
renumber. No upstream merge. Do not invent indexes.**

## Live tips (rechecked this tip)

| Upstream PR | Role | Tip SHA | vs `repeat98/main` | merge-tree |
| --- | --- | --- | --- | --- |
| [#2261](https://github.com/repeat98/modwerk/pull/2261) | Base `ot_lfo_pmtr_dest` **63** | `9cd7428c47c5…` | behind **208** / ahead 1 | **DIRTY** — leave alone |
| [#2268](https://github.com/repeat98/modwerk/pull/2268) | Tempo listing | `bcfe24cc1d15…` | behind **0** / ahead 8 | clean (needs #2261) |
| [#2269](https://github.com/repeat98/modwerk/pull/2269) | Seq Pos listing | `6976b14e3218…` | behind **0** / ahead 1 | clean (needs #2271) |
| [#2271](https://github.com/repeat98/modwerk/pull/2271) | Base `ev_audio_step` **63** | `2619cb02cb4c…` | behind **0** / ahead 1 | clean |
| [#2193](https://github.com/repeat98/modwerk/pull/2193) | Micro Timing first-release | — | conflicted | **DIRTY** — leave alone |
| Fork [#243](https://github.com/jonathanwardle1992-beep/modwerk/pull/243) | same tip as #2271 vs fork `main` | `2619cb02cb4c…` | wrong target | **DIRTY** — not AFK docs |

Upstream `main` max hook index is still **62** (`ev_frame_deadline`). Both
#2261 and #2271 still append **"index": 63** in
`sdk/machines/octatrack/events.json`. Clash **stands**.

## Still true (mop277 plan)

Whichever Base merges second rebases **63 → 64**. Do **not** renumber while
both are open. Contiguous `FIRST + i` indexes — never leave a hole.

- If #2271 lands first → #2261 → **64**; rebuild/reprice Tempo [#2268](https://github.com/repeat98/modwerk/pull/2268).
- If #2261 lands first → #2271 → **64**; rebase Seq Pos [#2269](https://github.com/repeat98/modwerk/pull/2269) + green `module:doctor`.

Full steps:
[`upstream-index63-rebase-mop277-2026-11-26.md`](upstream-index63-rebase-mop277-2026-11-26.md)
and Project
`/cursor/stores/bc-13426b7a-69ff-4179-b40a-c789304a35d3/internal/mop277-index63-rebase-plan.md`.

## What mop357 hygiene already did

Rebased #2268 / #2269 / #2271 onto current `repeat98/main` (behind 0).
Skipped conflicted #2193 / #2261. Did **not** rebase fork #243 onto fork
`main`. This tip only **rechecks and stamps** that state — no further
force-push.

## Out of scope

- Merging any upstream Base or listing PR
- Conflicted rebases (#2193, #2261)
- Fork #243 rebase / AFK merge
- USB / Accept / Proven invent / dens
