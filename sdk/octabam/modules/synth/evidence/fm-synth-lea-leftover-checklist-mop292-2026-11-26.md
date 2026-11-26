# FM Synth `po_lfo3b` lea-migrate leftover checklist (MOP-292)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-292**.
Consumes [mop279](fm-synth-lea-migrate-tip-mop279-2026-11-26.md) Open
gate: owner-approved live migrate. **No USB. No Accept. No invent
Proven. No upstream merge. Stop for Jon authorize.**

## Verdict

| Gate | Status |
| --- | --- |
| mop279 tip plan | **Done** |
| Live published `po_lfo3b` | Still **`0x4000d03e`** (0.1.5-experimental) |
| Fork tip migrate (MOP-39) | **`0x4000d03a`** (source; does not supersede live) |
| Leftover checklist | **This tip** (executable; not executed) |
| Owner-approved live migrate | **Open — ASK JON** |
| Base #2261 dest lea claim | **Deferred** until migrate is live |
| USB / Accept / upstream merge this tip | **none** |

## Why lea stays blocked

| Address | Role |
| ---: | --- |
| `0x4000d03a` | stock `blt.s` (targets `0x4000d03e`) |
| `0x4000d03e` | live published `po_lfo3b` pad 8 (overlaps lea) |
| `0x4000d042` | base dest lea + `cmpi` (unclaimed upstream until migrate) |

Safe plant: **`0x4000d03a` pad 8** → rejoin **`0x4000d042`**. Never
`0x4000d03c` alone.

## Owner leftover checklist (later — not this tip)

Stop before each step until Jon authorizes that step.

1. **Authorize** an FM Synth release that includes the site move and
   supersedes live **0.1.5-experimental**. Exact semver at owner release
   time — do **not** invent here. Fork tip “0.1.3” label does **not**
   supersede live.
2. **Port** fork migrate onto the live lineage: `LFO_DEPTH_HOOK2 =
   0x4000d03a`, guard `edad6c34…`, jmp pad_to=8, rejoin `0x4000d042`;
   keep `po_lfo3` at `0x40003ca4`; keep 0.1.5 CPU-rest unless scoped
   otherwise.
3. **Version-matched** release notes + `src/community/module-changelogs/synth.json`;
   disclose hardware/USB limits honestly.
4. **Owner publish**; verify live `module-releases.json` + download hash
   against the tested private image where deterministic.
5. **Follow-up Base** claims dest lea `0x4000d042` (amend
   [#2261](https://github.com/repeat98/modwerk/pull/2261) after migrate
   is live, or later Base PR if #2261 already merged lea-free). Do **not**
   claim lea from this Docs tip.
6. **Owner OS rebuild** (`npm run octatrack:base -- --write`) before any
   unit runs the claimed lea.

Index-63 clash (#2261 vs #2271) is orthogonal —
[MOP-276/277](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#upstream-pr-body-paste-pack-and-index-63-clash-mop-276277).

## What this tip does **not** claim

- A published migrate, version bump, or Base lea claim.
- New Keep / twin / Accept Proven.
- Upstream merge of #2261 / #2271 / listing PRs.

## Cross links

- Plan: [`fm-synth-lea-migrate-tip-mop279-2026-11-26.md`](fm-synth-lea-migrate-tip-mop279-2026-11-26.md)
- Hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#fm-synth-lea-leftover-checklist-mop-292)
