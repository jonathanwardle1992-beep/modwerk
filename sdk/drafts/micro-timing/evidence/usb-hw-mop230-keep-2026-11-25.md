# USB hardware — MOP-230 Keep of Micro Timing Accept PASS (+ reboot)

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
| Card save (at Accept) | **savedOnCard true** |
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

## Post-reboot (Jon PC done · Europe/London ~15:56)

Bridge restarted after PC (I/O err → new bridge on 47811). Re-IDENTIFY +
inventory:

| Field | Result |
| --- | --- |
| Base | tip24 `eb6679620d0c9ed7…` (**PASS**) |
| Inventory count | **25** |
| Micro Timing | **present** (`Micro Timing pe` truncated name; module `36200ffc`) |
| Mute Modes / Screen Off | **present** |
| Companions lost | **none** |
| Reboot persistence | **PASS** |

Honest limit: post-reboot inventory entries reported `savedOnCard false`
for every name (including Micro Timing). Persistence Proven here is
**inventory survival across physical reboot** on tip24 — not a second
card-save bit read. MICRO T LCD reachability not re-checked this pass.

## Verdict

| Gate | Result |
| --- | --- |
| Tip24 baseline confirm | **PASS** |
| Self-test before Keep | **PASS** |
| Keep Accept (inventory + save) | **PASS** |
| Physical reboot persistence | **PASS** (post-PC tip24 + Micro Timing still in inv) |
| Catalog pin | **SHUT** (qual Open; measured later filled mop234 — see mop235) |

Honest: Keep of Micro Timing is **inventory/card-save Proven** and
**reboot-persistence Proven** for this tip-matched package on tip24.
Measured cycles / qualification object / catalog pin remain **Open**.

## Leave

Unit left on tip24 with Micro Timing Kept after Jon PC. Catalog **SHUT**.

## Artifacts

Private: `modwerk-builds/mop230-mt-keep-accept/publish/`  
Store: `media/mop230-mt-keep-accept/` (`summary.json`, inventories,
`02-reboot-confirm.json`)

## Cross links

- Protocol: [`protocol-mop228-keep-usb-2026-11-25.md`](protocol-mop228-keep-usb-2026-11-25.md)
- Keep gate: [`keep-publish-gate-mop228-2026-11-25.md`](keep-publish-gate-mop228-2026-11-25.md)
- Prior Open abort: [`usb-hw-mop229-2026-11-25.md`](usb-hw-mop229-2026-11-25.md)
