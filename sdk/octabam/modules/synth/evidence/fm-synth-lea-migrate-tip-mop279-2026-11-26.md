# FM Synth `po_lfo3b` lea-migrate tip / plan (MOP-279)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-279**.
After mop274 Base
[#2261](https://github.com/repeat98/modwerk/pull/2261) (`ot_lfo_pmtr_dest`)
and mop273 / mop276–277. **No USB. No invent Accept. No merge upstream.**

## Verdict

| Question | Answer |
| --- | --- |
| Why does Base #2261 omit dest lea? | Published FM Synth `po_lfo3b` still at `0x4000d03e` overlaps `0x4000d042` |
| Live published version? | **0.1.5-experimental** (modwerk.app) — still `0x4000d03e` |
| Fork tip migrate (MOP-39 / `6210dacde`)? | **Source yes** — `0x4000d03a` → rejoin `0x4000d042` |
| Owner-approved live migrate shipped? | **No** — plan only → leftover checklist [mop292](fm-synth-lea-leftover-checklist-mop292-2026-11-26.md) |
| Base can claim lea `0x4000d042`? | **Deferred** until migrate is live-published |
| USB / Accept / upstream merge? | **none** |

## Why the lea is blocked

Stock frame-builder LFO3 depth path:

| Address | Role |
| ---: | --- |
| `0x4000d03a` | stock `blt.s` (targets `0x4000d03e`) |
| `0x4000d03e` | published `po_lfo3b` pad 8 (overlaps lea) |
| `0x4000d042` | base dest lea + `cmpi.w #0x7f00,d0` (pad_to=8) |

Safe migrate (already on fork tip): plant at **`0x4000d03a` pad 8**
(`blt.s` + `movea.l` + depth), rejoin at **`0x4000d042`**. Never plant at
`0x4000d03c` alone — `blt.s` would land mid-jmp.

Upstream Base #2261 claims formatter / count / beq / **store**
(`0x4000d07a`) and leaves lea **unclaimed** until this migrate is
owner-approved and live.

## Published vs tip

| Tree | Version | `po_lfo3b` |
| --- | --- | --- |
| Live modwerk.app | 0.1.5-experimental | `0x4000d03e` |
| Fork tip (`sdk/octabam/…`) | 0.1.3-experimental (MOP-39 label) | `0x4000d03a` |
| Upstream main (`sdk/octatrack/…`) | matches live lineage | `0x4000d03e` |

Fork tip “0.1.3” does **not** supersede live 0.1.5. Next release must
carry the migrate onto the live lineage (exact semver at owner release
time — do not invent here).

## Owner-approved migrate steps (later — not this tip)

Executable leftover checklist:
[mop292](fm-synth-lea-leftover-checklist-mop292-2026-11-26.md).

1. Owner authorizes FM Synth release that includes the site move and
   supersedes live 0.1.5.
2. Port fork migrate: `LFO_DEPTH_HOOK2 = 0x4000d03a`, guard
   `edad6c34…`, jmp pad_to=8, rejoin `0x4000d042`; keep `po_lfo3` at
   `0x40003ca4`; keep 0.1.5 CPU-rest unless scoped otherwise.
3. Version-matched release notes + community changelog; disclose
   hardware/USB limits.
4. Owner publish; verify live `module-releases.json` + download hash.
5. Follow-up Base patch claims dest lea `0x4000d042` (amend #2261 after
   migrate is live, or later Base PR if #2261 already merged lea-free).
6. Owner OS rebuild before any unit runs the claimed lea.

Index clash (#2261 vs #2271 both draft **63**) is orthogonal — see
[MOP-276/277](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#upstream-pr-body-paste-pack-and-index-63-clash-mop-276277).

## Out of scope

USB Keep/twin/Accept; inventing Proven or a published version; merging
upstream Base/listing PRs; claiming lea in #2261 from this Docs tip.

## Hub

[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#fm-synth-polfo3b-lea-migrate-plan-mop-279).
