# Upstream Base index 63 → 64 rebase (MOP-277 item)

Europe/London · 26 November 2026. Tip-docs only. **No USB. Do not merge.**

Freshness (MOP-364 · 27 Nov 2026 Europe/London): clash **still open**;
upstream max still **62**. mop364 rebased CLEAN Seq Pos [#2269](https://github.com/repeat98/modwerk/pull/2269)
to `5f1808bf687a…` (behind 0; was mop359 `fe26d2017f4a…` behind 3).
#2193/#2261/#2268/#2271 stay **DIRTY** — left for Jannik. See
[`upstream-index63-hygiene-mop364-2026-11-27.md`](upstream-index63-hygiene-mop364-2026-11-27.md).

## Clash

| PR | Hook | Draft index |
| --- | --- | --- |
| [#2261](https://github.com/repeat98/modwerk/pull/2261) | `ot_lfo_pmtr_dest` | **63** |
| [#2271](https://github.com/repeat98/modwerk/pull/2271) | `ev_audio_step` | **63** |

Upstream `main` max today is **62** (`ev_frame_deadline`). Contiguous
`events.json` indexes — second Base land rebases **63 → 64**.

Fork tip still uses `ot_lfo_pmtr_dest` **31** / `ev_audio_step` **32** — do
not confuse fork indexes with upstream drafts.

## Steps (second Base only)

Full copy:
`/cursor/stores/bc-13426b7a-69ff-4179-b40a-c789304a35d3/internal/mop277-index63-rebase-plan.md`.

Short form:

1. Wait until exactly one of #2261 / #2271 merges to `repeat98/modwerk` `main`.
2. Rebase the losing tip onto upstream `main`.
3. Change the losing event’s `"index": 63` → `64` in
   `sdk/machines/octatrack/events.json`.
4. `python3 -B sdk/machines/octatrack/events.py --write` then `--check`;
   `hook_coverage.py` for the remapper case.
5. Force-with-lease push; ask Jon to re-paste title/body for index **64**
   (agents still cannot `gh pr edit` on repeat98).
6. If #2261 moved to 64: rebuild/reprice Tempo listing [#2268](https://github.com/repeat98/modwerk/pull/2268)
   against the landed Base before merge.
7. If #2271 landed (any index): rebase Seq Pos listing [#2269](https://github.com/repeat98/modwerk/pull/2269)
   and green `module:doctor` before owner merge.

## Related

Paste pack:
[`upstream-pr-body-paste-pack-mop276-2026-11-26.md`](../../tempo-lfo/evidence/upstream-pr-body-paste-pack-mop276-2026-11-26.md).
Hub:
[MOP-276/277](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#upstream-pr-body-paste-pack-and-index-63-clash-mop-276277).

Freshness (MOP-358 tip-only recheck, Europe/London · 27 November 2026):
both Bases still claim **63**; upstream max still **62**; clean tips
#2268/#2269/#2271 behind 0 after mop357 rebase; #2261 still DIRTY —
[`upstream-index63-hygiene-mop358-2026-11-27.md`](upstream-index63-hygiene-mop358-2026-11-27.md).
Plan above **stands**; do not renumber while both open.
