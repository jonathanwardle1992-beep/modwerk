# STATIC drop-counter miss — MOP-88 (tip diagnosis, no twin)

Host tip: rebased onto main after #60/#61/#62 (MOP-87/90/89). Docs-only;
**no** twin boot, **no** Accept, **no** lifecycle, **no** `sdk/catalog.json`
force-list. Unit untouched.

## Question

Why did MOP-85 show toast `T1 PROB 00%` and words `0000` while `tp_drops`
stayed **+0** (keeps ≈ hits), when FLEX mop75/78/80 separated drops at 00%?

## Answer (tip `unit.s` + mop85 peeks)

| Claim | Result |
| --- | --- |
| Bug in `tp_roll` / panel `tp_level`? | **No** — `prob==0` always drops; toast writes `tp_prob_w[t]` |
| Missing STATIC branch at `0x40006844`? | **No** — `tp_trig` is machine-agnostic (`d1` = track) |
| Did T1 enter `tp_trig` on STATIC? | **No** — with T1 word `0000`, any T1 entry must bump `tp_drops` |

MOP-85 low take (`media/mop85-oneshot-audible/audible-oneshot-log.json`):

| Peek | Value |
| --- | --- |
| `wordsHex` | `00007f007f007f007f007f007f007f00` |
| deltaHits / deltaKeeps / deltaDrops | 147920 / 147920 / **0** |

FLEX mop75 @00% (same counter ABI): hits 184969, drops **38975**. Same tip
package family; different SRC machine on T1.

So toast/words prove the **panel** path. Aggregate hits prove the **site** is
live. Drops +0 with T1=`0000` prove **T1 never rolled** at `tp_trig` — traffic
was non-T1 tracks still at `7f00`.

## Path notes (from mute-modes / this draft)

- Fire gate: `0x40006844` → `tp_trig` (mute-modes `mt_trig` class).
- That site is on FUN_40006820’s per-track **fresh-bind** work; mute-modes also
  documents a **reuse** path inside `0x4000f450` that does not pass
  `0x40006844`, plus arena rebind `0x4000f4dc` for audible mute.
- Inferred (not re-measured here): STATIC/`key gabout`/LOOP OFF on this card
  did not put T1 onto the fresh-bind site during the PLAY window, while other
  tracks kept the hit flood. FLEX/`RECORDING1` T1 *does* appear in that flood.

No tip behaviour change in this PR. An extra STATIC arm would be new sites +
Mute Modes coexistence + Undo twin proof — not a silent `unit.s` tweak.

## Next hardware probe

Expanded executable recipe (ABI offsets, twin steps, pass/fail):
`tp-trig-histogram-plan-mop97-2026-11-24.md` (MOP-97). Consolidated Keep-safe
audible fixture (histogram + stuck-sample + drop-preflight):
`next-audible-fixture-mop111-2026-11-24.md` (MOP-111; queue lever #9).

1. Add private `tp_hits_t[8]` bumped from `d1&7` in `tp_trig` before the roll;
   USB peek `wordsPtr+28`. STATIC @00%: expect T1 ≈ 0; FLEX @00%: T1 ≈
   deltaDrops.
2. Keep MOP-86 drop-counter preflight before any WAV claim.
3. Prefer FLEX + short non-`RECORDING1` one-shot for audible energy **after**
   histogram; do not treat STATIC toast as counter-gate proof.
4. Screen Off soft warning on twin (MOP-76). Undo-only.

## Cross

- `usb-audible-mop85-2026-11-24.md`, `catalog-gate-mop86-2026-11-24.md`
- FLEX contrast: `usb-audible-mop87-2026-11-24.md` (drops separate; WAV still flat)
- Catalog: `catalog-gate-mop90-2026-11-24.md` (asked for this STATIC diagnosis)
- Histogram plan: `tp-trig-histogram-plan-mop97-2026-11-24.md`
- Consolidated fixture: `next-audible-fixture-mop111-2026-11-24.md`
- Store: `internal/mop88-static-drop-diagnosis.md`
