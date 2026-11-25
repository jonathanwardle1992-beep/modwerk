# USB hardware — MOP-230 Keep of Micro Timing Accept PASS (inventory)

Europe/London · 25 November 2026. Authorized Keep dig after tip
[`protocol-mop228-keep-usb-2026-11-25.md`](protocol-mop228-keep-usb-2026-11-25.md)
(#197). Jon authorized Accept / `device_keep` for **this dig only**.
Catalog **SHUT**. mop229 was Open-abort (No Accept) — not Keep.

## Envelope

| Check | Result |
| --- | --- |
| Jon Accept authorization | **Yes** (this dig) |
| Base | tip24 production `eb6679620d0c9ed7…` (not a twin) |
| Tip package | `53a3e55d…` / **2978** B tip-matched |
| Path | Single-package add (preserve tip24 companions) |
| Self-test | **PASS** (state 2; failed 0; modules 25/25 intact; dsp 5) |
| Accept / `session.accept` | **Yes** |
| Card save | **savedOnCard true** |
| Catalog | **SHUT** |

## Baseline (preflight)

| Field | Before |
| --- | --- |
| Inventory | **24** (Mute Modes + Screen Off present) |
| Micro Timing | **absent** |
| Companions to preserve | tip24 set (Jon: tip24 companions survive) |

## After Accept

| Field | After |
| --- | --- |
| Inventory | **25** |
| Micro Timing | **present** |
| Companions lost | **none** |
| Mute Modes / Screen Off | **present** |

## Verdict

| Gate | Result |
| --- | --- |
| Tip24 baseline confirm | **PASS** |
| Self-test before Keep | **PASS** |
| Keep Accept (inventory + save) | **PASS** |
| Physical reboot persistence | **PENDING** — ASK JON power-cycle; do **not** invent |
| Catalog pin | **SHUT** (measured / qual still Open) |

Honest: Keep of Micro Timing is **inventory/card-save Proven** for this
tip-matched package on tip24. Reboot persistence is a **separate** mop228
step and remains **unverified** until Jon PC + post-PC inventory /
MICRO T reachability.

## Leave

Unit left on tip24 with Micro Timing Kept. **ASK JON power-cycle** to
qualify reboot persistence. Do not invent Proven for reboot / measured
cycles / catalog.

## Artifacts

Private: `modwerk-builds/mop230-mt-keep-accept/publish/`  
Store: `media/mop230-mt-keep-accept/` (`summary.json`, inventories)

## Cross links

- Protocol: [`protocol-mop228-keep-usb-2026-11-25.md`](protocol-mop228-keep-usb-2026-11-25.md)
- Keep gate: [`keep-publish-gate-mop228-2026-11-25.md`](keep-publish-gate-mop228-2026-11-25.md)
- Prior Open abort: [`usb-hw-mop229-2026-11-25.md`](usb-hw-mop229-2026-11-25.md)
