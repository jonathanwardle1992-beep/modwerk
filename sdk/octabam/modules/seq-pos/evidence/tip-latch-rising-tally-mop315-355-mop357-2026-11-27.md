# SPOS latch/rising campaign tip-only tally (MOP-357 / mop315–355)

Europe/London · 27 November 2026. Tracker **MOP-357**. Tip-only overnight
while Jon powered the Octatrack off. **No USB. No tip24 polls. No Accept.
No Proven invent. No upstream merge.** dens stays parked (host USB silence).

## Scope

Aggregate Keep-safe Undo **non-dens** latch + dial-39 rising ratchet
reconfirms already recorded as mop315–355. Sources:

- Project store notes `internal/mop315-spos-*` … `internal/mop355-spos-*`
- Project store `media/mop*/summary.json` (twin `cdfb0c2755afedfd…`,
  tipMatchedPackage true, ratchet verdicts)
- Fork evidence rows already AFK-merged under this directory
  (`usb-latch-ratchet-reconfirm-{pass,open}-mop*.md`)

This file invents no new USB dig and no overall Proven.

## Rates (n=41)

| Gate | Count | Rate |
| --- | ---: | ---: |
| Latch / stage PASS | 41 | 100% |
| Latch Open | 0 | 0% |
| Rising PASS | 21 | 51.2% |
| Rising Open | 20 | 48.8% |
| Both latch + rising PASS | 21 | 51.2% |
| Reverse / isolation | skipped ×41 | — |
| dens dig | parked ×41 | — |
| Overall Proven / Accept | 0 / none | — |

### Rising Open cause

All **20/20** Open rising digs are **reverseish** (meanEarly ≰ meanLate;
forwardish false). No Open rising dig was forwardish.

### Rising PASS shape

Of 21 PASS rising digs, **19/21** are forwardish. highUnique across the
campaign band is **16–23** (median **20**).

## PASS rising mop list

315, 318, 320, 321, 323, 325, 326, 327, 330, 333, 336, 337, 339, 340,
341, 342, 343, 349, 350, 352, 353.

## Open rising mop list (all reverseish)

316, 317, 319, 322, 324, 328, 329, 331, 332, 334, 335, 338, 344, 345,
346, 347, 348, 351, 354, 355.

## Honesty

- Latch is campaign-stable **PASS** on the dial-39 SPOS+Tempo+Trig Prob
  inventory (no Play Modes). That does **not** make rising or overall
  Proven.
- Rising remains ~coin-flip under the same forward arm (~51% PASS). Do
  **not** invent Proven from the PASS rate.
- Reverse A / TEMPO·TSPD isolation were skipped every dig — still Open /
  skipped from earlier slices (mop302 reverse A Open stands).
- dens parked — not a dens dig; host USB silence for tip-only night.
- Catalog already **PINNED**. Upstream first-release still waits on
  Base remapper / index-63 clash / Jannik owner merge (see MOP-357 tip
  PR hygiene note in Project store).

## Artifacts

- Store tally note:
  `/cursor/stores/bc-13426b7a-69ff-4179-b40a-c789304a35d3/internal/mop357-spos-latch-rising-tally-tip.md`
- Store PR hygiene note:
  `/cursor/stores/bc-13426b7a-69ff-4179-b40a-c789304a35d3/internal/mop357-tip-only-pr-hygiene.md`
- Hub § MOP-357 in `docs/OCTATRACK_LFO_PMTR_EXTENSION.md`
