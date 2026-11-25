# Micro Timing — buildability

Cloud / tip agents cannot materialize a private `.mwrm` here (no firmware,
no `m68k-elf` OS extract in CI). Self-hosted USB workers can.

## Why there is no `runtime.json`

This module is a ColdFire **Detour / poke / symbol_ref** patch of TRACK TRIG
EDIT (`Kind.CF_PATCH` in `manifest.py`). It does not subscribe to a base
event or contribute a table record. A valid module `runtime.json` needs
`schema` **and** at least one `subscribe` or `contribute`
([Events](../../../docs/module-guides/README.md#events)). An empty scaffold
would be refused; forging a fake subscription would be dishonest. Same
honest absence as other Detour-only parked drafts (e.g. Mute Modes). LFO
PMTR drafts carry `runtime.json` because they contribute to
`ot_lfo_pmtr_dest` — that does not apply here.

## Private package (self-hosted)

MOP-25 built package `53a3e55d…` (2978 B, module id `36200ffc`) by:

1. Building from `sdk/octabam/modules/micro-timing/` (catalog-pinned MOP-238;
   earlier USB digs staged a temporary promote before pin).
2. Running the local Elekloader / ColdFire module builder against original
   OS 1.40C (`section_3_MAIN_OS.bin` SHA-256
   `164f31224bf61181e3f50e7dec40df9afcae5b16dbf6e4c0d0cc5e986af0a84e`) so
   `manifest.py` stock guards verify.
3. Keeping the `.mwrm` under a private `modwerk-builds/` tree — never commit
   firmware, dumps, or packages.

Tip-matched rebuilds for later USB sheets (MOP-206 LEVEL / MOP-208 MIDI /
MOP-212 Shape B / MOP-217 trig-byte protocols) should repeat that path from
the current tip commit and record the new digest in `evidence/`. Unchanged
source may reuse `53a3e55d…` (title `Micro Timing pe`, the 15-char truncate
of the pre-MOP-240 catalogue name).

## Published USB package (MOP-240)

Catalogue display name is **Micro Timing** (≤15 printable ASCII) so
`npm run octatrack:module-packages` / `build.py --octabam` can fill the
package header without `--name`. Published row:

- path `public/octatrack-modules/micro-timing/0.1.0-experimental.mwrm`
- ABI 7, 2978 B, module `36200ffc`, sha256 `d71e3cc5…`
- tip Keep package `53a3e55d…` differs only in the 16-byte title field

Rebuild alone (full `octatrack:module-packages` may stop on unrelated
standalone recipe pins):

```sh
python3 -B sdk/runtime/loader/build.py --octabam micro-timing \
  --upstream ~/.cache/modwerk-upstream/elekloader \
  -o public/octatrack-modules/micro-timing/0.1.0-experimental.mwrm
```

## Cloud-safe checks

```sh
npm run drafts:park-check
npm run modules:check -- --base origin/main
```

`verify.py` only prints readiness notes; it is not a behavioural pass.
`evidence/performance.json` has **static** **12720** (MOP-214),
**measured** **12688** + load/stress (MOP-234 —
[otemu-cycles](evidence/otemu-cycles-mop234-2026-11-25.md)), and budget
**47900** (MOP-237 owner review). Keep of this package is **PASS**
(mop230 Accept + reboot). `tests.qualification` is **placed** (MOP-237).
Catalog **PINNED** (MOP-238) — see
[`evidence/catalog-pin-mop238-2026-11-25.md`](evidence/catalog-pin-mop238-2026-11-25.md)
(after [`qualification-place-mop237`](evidence/qualification-place-mop237-2026-11-25.md)).
