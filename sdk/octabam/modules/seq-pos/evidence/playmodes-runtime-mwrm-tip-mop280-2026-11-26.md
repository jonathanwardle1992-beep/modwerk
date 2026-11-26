# Play Modes published standalone `.mwrm` follow-up tip dig (MOP-280)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-279** /
tip dig **MOP-280**. Base:
[#2271](https://github.com/repeat98/modwerk/pull/2271)
(`ev_audio_step` remapper; Play Modes via **machine-ports**). **No USB.
No Accept. No upstream merge. Do not invent a published `.mwrm` rebuild.**

## Verdict

| Question | Answer |
| --- | --- |
| Upstream #2271 Play Modes path? | **machine-ports** order 40 (`pm_ev_audio_step` via `pm_step_entry`, replaces `pm_audio_step`); native sources **unchanged** |
| Fork tip module `runtime.json`? | **Landed** — Play Modes **0.2.1** mop188 (owner-approved); USB dual mop189 |
| Published standalone `.mwrm`? | Still **0.1.1-experimental** Detours `0x400a2d6a` (`lagsBehind` **0.2.1**) |
| Owner-approved published-mwrm follow-up done? | **No** — tip dig only; recipe rebuild **Open** |
| USB / Accept / upstream merge this tip? | **none** / **none** / **none** |

## Three layers (honest)

| Layer | What ships | Audio-step site `0x400a2d6a` |
| --- | --- | --- |
| **1. Base + machine-ports** (#2271 / fork mop102) | Tip/USB Modwerk sets; adapters apply `machine-ports.json` | Subscribe order **40** without touching native Play Modes inventory |
| **2. Tip module `runtime.json`** (fork mop188) | Play Modes **0.2.1-experimental** package + `sdk/playmodes-build-approval.json` | Subscribe order **40** in module `runtime.json`; machine-ports audio subscribe **retired** on fork tip |
| **3. Published standalone `.mwrm`** | `public/octatrack-modules/playmodes/0.1.1-experimental.mwrm` | Still **Detours** the site (`lagsBehind`) |

Upstream draft [#2271](https://github.com/repeat98/modwerk/pull/2271) is
layer **1**: coexistence for tip/USB sets while native Play Modes sources
stay byte-identical. It does **not** publish a non-Detour standalone
package. Fork mop188/189 are layer **2** tip + Undo dual-install — still
not a published `.mwrm` rebuild.

## Why published `.mwrm` still Detours

1. Standalone recipe / public package stays pinned at **0.1.1** Detour
   inventory (`standalone-recipes.json` + public row).
2. Tip `runtime.json` (0.2.1) is a **greater** version with owner approval
   for that exact source — it does not rewrite the published 0.1.1 image.
3. Loader rule: refuse a Detour Play Modes `.mwrm` on a base that already
   owns the site (dual-install Keep sheet). Site-owning bases need the
   subscribe path (machine-ports or module `runtime.json`), not the old
   Detour package.

## Follow-up plan (tip — not executed here)

| Step | Owner gate | Tip status |
| --- | --- | --- |
| Land base `ev_audio_step` (#2271 or fork mop102) | Owner base review | Upstream **open**; fork **landed** |
| Owner-approved Play Modes version with `runtime.json` subscribe (mop188 pattern) | `playmodes-build-approval.json` + version bump | Fork tip **landed**; upstream native inventory still needs the same arc after #2271 |
| Reviewed standalone recipe rebuild → non-Detour public `.mwrm` | Owner recipe / publish review | **Open** — do **not** invent |
| Drop `lagsBehind` for published package | After rebuild verifies | **Open** |
| USB / Accept / catalog invent this tip | — | **none** |

MIDI / rebuild / LED / project Detours stay Play Modes' own on every
layer. `ev_ui_step` LED migrate remains a separate owner-approved
`runtime.json` follow-up (mop262 machine-ports today).

## Gate matrix (after mop280 tip)

| Gate | Status |
| --- | --- |
| #2271 machine-ports coexist (native unchanged) | **Documented** (upstream open; tip dig) |
| Fork mop188 tip `runtime.json` + mop189 USB dual | **Prior Proven** (tip/USB — not published mwrm) |
| Published 0.1.1 `.mwrm` Detours / `lagsBehind` | **Still true** |
| Owner-approved published-mwrm / recipe rebuild | **Open** → leftover checklist [mop290](../playmodes/evidence/published-mwrm-leftover-checklist-mop290-2026-11-26.md) |
| USB / Accept / upstream merge this tip | **none** |

## Cross links

- Upstream Base: [#2271](https://github.com/repeat98/modwerk/pull/2271)
- Remapper tip: [mop102](base-ev-audio-step-impl-mop102-2026-11-24.md) /
  [mop101](base-ev-audio-step-remapper-mop101-2026-11-24.md)
- Tip runtime: [mop188](playmodes-runtime-mop188-2026-11-24.md) /
  recipe stall [mop183](playmodes-runtime-mop183-2026-11-24.md)
- USB dual: [mop189](usb-playmodes-dual-mop189-2026-11-24.md)
- Index clash note: [mop277](upstream-index63-rebase-mop277-2026-11-26.md)
- Conflict lineage: [mop92](playmodes-audio-step-conflict-mop92-2026-11-24.md)
