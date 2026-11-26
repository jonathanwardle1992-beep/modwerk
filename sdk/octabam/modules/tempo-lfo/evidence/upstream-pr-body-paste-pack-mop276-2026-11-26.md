# Upstream PR body paste pack (MOP-276)

Europe/London · 26 November 2026. Tip-docs only. **No USB. Do not merge.**

## Why

Agents cannot `gh pr edit` on `repeat98/modwerk` (**403** — Resource not
accessible by integration). Jon pastes each upstream PR body from the Project
store pack.

## Pack (hand Jon)

`/cursor/stores/bc-13426b7a-69ff-4179-b40a-c789304a35d3/internal/mop276-upstream-pr-body-paste-pack.md`

Per-PR: URL, exact title, paste body for:

| PR | Role |
| --- | --- |
| [#2261](https://github.com/repeat98/modwerk/pull/2261) | Base `ot_lfo_pmtr_dest` index 63 |
| [#2268](https://github.com/repeat98/modwerk/pull/2268) | Tempo LFO listing (cpuPrice 0) |
| [#2269](https://github.com/repeat98/modwerk/pull/2269) | Seq Pos listing (cpuPrice 0; blocked on #2271) |
| [#2271](https://github.com/repeat98/modwerk/pull/2271) | Base `ev_audio_step` index 63 |

## Index-63 clash

#2261 and #2271 both claim upstream hook index **63** (next after
`ev_frame_deadline` 62). Whichever Base merges second rebases to **64**.
Rebase steps:
[`upstream-index63-rebase-mop277-2026-11-26.md`](../../seq-pos/evidence/upstream-index63-rebase-mop277-2026-11-26.md)
and Project
`/cursor/stores/bc-13426b7a-69ff-4179-b40a-c789304a35d3/internal/mop277-index63-rebase-plan.md`.

## Honesty

- Tip facts verified against draft heads on 26 Nov 2026 (Europe/London).
- Tempo listing depends on #2261; Seq Pos listing depends on #2271.
- Do not auto-merge; do not invent cpuPrice / Accept / Keep.
- Hub: [MOP-276/277](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#upstream-pr-body-paste-pack-and-index-63-clash-mop-276277).
