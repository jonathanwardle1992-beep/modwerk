# Seq Pos — buildability

Cloud / tip agents cannot materialize a private `.mwrm` here (no firmware,
no `m68k-elf` OS extract in CI). Self-hosted USB workers can.

## `runtime.json`

This module carries a real `runtime.json`: it contributes `sp_lfo_pmtr` to
`ot_lfo_pmtr_dest` and subscribes to `ev_audio_step` / `module_key` /
`module_enc` on the tip remapper path (MOP-48/61/73/195). Card Detour
`0x400a2d6a` remains in `manifest.py` for native remixes and conflicts with
Play Modes on that site.

## Private package (self-hosted)

MOP-245 Keep used tip package `97de37e698ac88a7…` (1224 B, module
`f7bb3258`) built from tip remapper lineage:

1. Building from `sdk/octabam/modules/seq-pos/` (catalog-pinned MOP-248;
   earlier USB digs lived under `sdk/drafts/seq-pos/`).
2. Running the local Elekloader / ColdFire module builder against original
   OS 1.40C so `manifest.py` stock guards verify.
3. Keeping the `.mwrm` under a private `modwerk-builds/` tree — never commit
   firmware, dumps, or packages.

## Published USB package (MOP-248)

Catalogue display name is **Seq Pos** (≤15 printable ASCII). Published row:

- path `public/octatrack-modules/seq-pos/0.1.0-experimental.mwrm`
- ABI 8 (`machine`), 1224 B, module `f7bb3258`, sha256 `9bb78c63…`
- features **128** (site-event subscriber); sites/copies/fills **0**
- tip Keep package `97de37e6…` is the same size/module id (title / remapper lineage)

Rebuild alone:

```sh
python3 -B sdk/runtime/loader/build.py --octabam-machine seq-pos \
  --upstream ~/.cache/modwerk-upstream/elekloader \
  -o public/octatrack-modules/seq-pos/0.1.0-experimental.mwrm
```

## Cloud-safe checks

```sh
npm run drafts:park-check
npm run modules:check -- --base origin/main
```

`verify.py` only prints readiness notes; it is not a behavioural pass.
`evidence/performance.json` has static/measured **752**, load 287.8/287.8,
stress **62 s REACHED** (mop178/179/181). Keep Accept + reboot **PASS**
(mop245/247). Jump-colour **Unproven/waived** (mop243).
`tests.qualification` **placed** (mop197). Catalog **PINNED** (mop248) —
see [`evidence/catalog-pin-mop248-2026-11-25.md`](evidence/catalog-pin-mop248-2026-11-25.md).
