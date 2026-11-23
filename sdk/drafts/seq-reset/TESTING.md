# Seq Reset testing

## Publish ceiling (2026-11-23)

Honest stop line for this draft. **Do not** force-list into
`sdk/catalog.json`, build public packages, or forge approvals.

| Gate | Status |
| --- | --- |
| Source draft (`unit.s`, docs) | In PR #4 |
| Dest lea `pad_to=8` → `0x4000d04a` (Trig Prob pattern) | **Source fixed** (supersedes 4-byte rejoin) |
| `fill_guards.py` against original 1.40C + wired lea/count | Done (self-hosted); expect length now 8 |
| Private ABI USB package | Old `25d68eb5…` **unsafe to retry** (reboots); rebuild required |
| USB RAM trial + Undo | First Undo on `6d23e888…` was with the unsafe 4-byte package |
| Store detour / audible RST / panel | Deferred / not observed |
| Catalog list | **Not allowed** without safer package evidence + review |

## Critical hardware finding (MOP-16 follow-up)

Retrying the prior Undo evidence package (`25d68eb5…`, 4-byte lea rejoin at
`0x4000d046`) **reboots** the unit. Sibling drafts #5–#11 that load safely use
Trig Prob’s **`pad_to=8`** (lea + `cmpi.w #0x7f00,d0` → rejoin `0x4000d04a`).
Seq Reset source now matches that pattern. Do not load `25d68eb5…` again.
Self-hosted must rebuild the private package from this commit and re-trial.

## Hardware (DESKTOP-JH92J0W, 22 Nov 2026)

See `evidence/usb-ram-trial-2026-11-22.md` (first Undo — superseded for
load-safety) and the pad_to=8 note below it.

## MOP-16 pad_to=8 re-verify (23 Nov 2026)
- Rebuilt from `9d8f37ea5`; private pkg `0667c69f…` (606 B); RAM Undo 12 s OK. Old `25d68eb5…` retired.

