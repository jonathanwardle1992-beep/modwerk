# Play Modes published `.mwrm` leftover checklist (MOP-290)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-290**.
Consumes [mop280](../seq-pos/evidence/playmodes-runtime-mwrm-tip-mop280-2026-11-26.md)
Open gate: owner-approved published-mwrm / recipe rebuild. **No USB.
No Accept. No invent Proven. No upstream merge. Stop for Jon authorize.**

## Verdict

| Gate | Status |
| --- | --- |
| mop280 tip dig (three layers) | **Done** |
| Fork tip 0.2.1 `runtime.json` + mop189 USB dual | **Prior Proven** (not published mwrm) |
| Published standalone row | Still **0.1.1-experimental** Detours (`lagsBehind` **0.2.1**) |
| Owner-approved leftover checklist | **This tip** (executable; not executed) |
| Published rebuild / drop `lagsBehind` | **Open — ASK JON** |
| USB / Accept / upstream merge this tip | **none** |

## What is still Detouring

| Artifact | Current |
| --- | --- |
| Public package | `public/octatrack-modules/playmodes/0.1.1-experimental.mwrm` |
| Packages row | `src/engine/assets/octatrack-module-packages.json` — version **0.1.1**, `lagsBehind` **0.2.1-experimental** |
| Standalone recipe | `sdk/machines/octatrack/module-adapters/standalone-recipes.json` → `ports.playmodes` (pins Detour-era sources; **no** `runtime.json` hash) |
| Tip approval | `sdk/playmodes-build-approval.json` — **0.2.1** tip wire only; reason still names published Detour / recipe rebuild |

Layer 2 tip package ≠ layer 3 published `.mwrm`. Do **not** rewrite the
published row from tip docs alone.

## Owner leftover checklist (later — not this tip)

Stop before each step until Jon authorizes that step.

1. **Authorize** a published Play Modes version that carries
   `runtime.json` subscribe (order 40 / `pm_ev_audio_step`) and supersedes
   the public **0.1.1** Detour image. Exact semver at owner release time —
   do **not** invent here.
2. **Refresh** `sdk/playmodes-build-approval.json` for that exact source
   (or a new owner-approved-update) — tip 0.2.1 approval does not auto-
   cover a standalone rebuild.
3. **Rebuild** standalone recipe: include module `runtime.json`, refresh
   `standalone-recipes.json` `ports.playmodes` source hashes +
   `imageSha256`, produce a non-Detour `.mwrm` under
   `public/octatrack-modules/playmodes/`.
4. **Update** `octatrack-module-packages.json`: new version/path/sha/bytes;
   **drop** `lagsBehind` / `lagReason` only after the rebuild verifies.
5. **Refuse** shipping a Detour Play Modes `.mwrm` onto a base that already
   owns `0x400a2d6a` (dual-install Keep rule from mop189). Site-owning
   bases need subscribe (machine-ports or module `runtime.json`).
6. **Qualify** per owner scope (USB dual / Keep / hardware as required for
   that version). Tip mop189 proves tip package dual — not the new
   published image.
7. **Upstream** native inventory / #2271 arc stays separate: machine-ports
   coexistence does not publish this standalone package.

MIDI / rebuild / LED / project Detours stay Play Modes' own on every
layer. `ev_ui_step` LED migrate remains a separate owner-approved
`runtime.json` follow-up (mop262 machine-ports today).

## What this tip does **not** claim

- A new published `.mwrm`, version bump, or recipe hash rewrite.
- New Keep / dual-install / Accept Proven for a published image.
- Upstream merge of [#2271](https://github.com/repeat98/modwerk/pull/2271).
- Dropping `lagsBehind` in packages JSON.

## Cross links

- Dig: [`playmodes-runtime-mwrm-tip-mop280-2026-11-26.md`](../seq-pos/evidence/playmodes-runtime-mwrm-tip-mop280-2026-11-26.md)
- Tip runtime: [`playmodes-runtime-mop188-2026-11-24.md`](../seq-pos/evidence/playmodes-runtime-mop188-2026-11-24.md)
- USB dual: [`usb-playmodes-dual-mop189-2026-11-24.md`](../seq-pos/evidence/usb-playmodes-dual-mop189-2026-11-24.md)
- Hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#play-modes-published-mwrm-leftover-checklist-mop-290)
