# Seq Reset — MOP-72 after_store edge path (Undo)

| Field | Value |
| --- | --- |
| Twin | RAM `--dev` `5dc7059c…` (mop71 tip-matched) |
| Tip packages | `mop72-remaining-after-store/seq-reset.mwrm` `755fef58…` 600 B |
| SETUP PMTR | 31 |
| after_store | non-NULL (`sr_on_store`) |
| Behaviour | rising-edge high byte across THRESH → clear step/sub-step |
| Continuous field samples | not applicable (edge event, not a live knob byte) |
| Accept / catalog / elemod | **none** |
| Inventory after Undo | `[]` |

Audible RST still unverified. Cross: Project store
`internal/mop72-remaining-after-store.md`.
