# Track Len — MOP-72 after_store publish (Undo)

| Field | Value |
| --- | --- |
| Twin | RAM `--dev` `5dc7059c…` (mop71 tip-matched) |
| Tip packages | `mop72-remaining-after-store/track-len.mwrm` `2730e2e1…` 516 B |
| SETUP PMTR | 35 |
| after_store | non-NULL (`tl_on_store`) |
| Words under PLAY | moved — unique 11 |
| Track length `tr+0x50` | **moved** — unique 11 (`1,3,5,10,12,17,19,24,26,31,33`) |
| after_store calls (dbg) | 28454 (after TLEN pass) |
| Accept / catalog / elemod | **none** |
| Inventory after Undo | `[]` |

NORMAL scale-mode shared pattern length and panel enable/restore remain in
`unit.full.s` (not claimed by this linked publish path).

Cross: Project store `internal/mop72-remaining-after-store.md`, `media/mop72-remaining-after-store/`.
