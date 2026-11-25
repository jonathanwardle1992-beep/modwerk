# USB hardware — MOP-245 Keep of Seq Pos Accept PASS (inventory)

Europe/London · 25 November 2026. Authorized Keep dig after tip
[`protocol-mop244-keep-usb-2026-11-25.md`](protocol-mop244-keep-usb-2026-11-25.md)
(#212). Jon authorized Accept / `device_keep` for **SPOS Keep only**.
Catalog **SHUT**. Jump-colour remains **Unproven/waived** (mop243 / #211).

## Envelope

| Check | Result |
| --- | --- |
| Jon Accept authorization | **Yes** (SPOS Keep only) |
| Base | tip24 production `eb6679620d0c9ed7…` (not a twin) |
| Tip package | `97de37e698ac88a7…` / **1224** B tip-matched (mop202) |
| Path | Single-package add (preserve tip24 companions incl. Micro Timing) |
| Self-test | **PASS** (state 2; failed 0; modules 26/26 intact; dsp 5) |
| Accept / `session.accept` | **Yes** |
| Card save (at Accept) | **savedOnCard true** |
| Catalog | **SHUT** |

## Baseline (preflight)

| Field | Before |
| --- | --- |
| Inventory | **25** (Mute Modes + Screen Off + Micro Timing present) |
| Seq Pos | **absent** |
| Companions to preserve | current tip24 set (Jon: tip24 companions survive) |

## After Accept

| Field | After |
| --- | --- |
| Inventory | **26** |
| Seq Pos | **present** (`SEQ POS`) |
| Companions lost | **none** |
| Mute Modes / Screen Off / Micro Timing | **present** |

## Verdict

| Gate | Result |
| --- | --- |
| Tip24 baseline confirm | **PASS** |
| Self-test before Keep | **PASS** |
| Keep Accept (inventory + save) | **PASS** |
| Physical reboot persistence | **PENDING** — ASK JON power-cycle; do **not** invent |
| Catalog pin | **SHUT** (pin-bound qual review still Open) |

Honest: Keep of Seq Pos is **inventory/card-save Proven** for this
tip-matched package on tip24. Reboot persistence is a **separate** mop244
step and remains **unverified** until Jon PC + post-PC inventory.
DRAM-only Enable/SPOS address-mode state may clear on reboot (0.1.0
limit) — that is not a substitute for package Keep evidence.

## Leave

Unit left on tip24 with Seq Pos Kept. **ASK JON power-cycle** to
qualify reboot persistence. Do not invent Proven for reboot / catalog.

## Artifacts

Private: `modwerk-builds/mop245-spos-keep-accept/publish/`  
Store: `media/mop245-spos-keep-accept/` (`summary.json`, inventories)

## Cross links

- Protocol: [`protocol-mop244-keep-usb-2026-11-25.md`](protocol-mop244-keep-usb-2026-11-25.md)
- Keep gate: [`keep-publish-gate-mop244-2026-11-25.md`](keep-publish-gate-mop244-2026-11-25.md)
- Jump waive: [`publishability-gates-hub-mop243-2026-11-25.md`](publishability-gates-hub-mop243-2026-11-25.md)
