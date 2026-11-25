# Micro Timing — buildability (draft)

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

1. Staging this draft folder to a temporary `sdk/octabam/modules/micro-timing/`
   (build path only; do not leave it promoted in git).
2. Running the local Elekloader / ColdFire module builder against original
   OS 1.40C (`section_3_MAIN_OS.bin` SHA-256
   `164f31224bf61181e3f50e7dec40df9afcae5b16dbf6e4c0d0cc5e986af0a84e`) so
   `manifest.py` stock guards verify.
3. Keeping the `.mwrm` under a private `modwerk-builds/` tree — never commit
   firmware, dumps, or packages.

Tip-matched rebuilds for later USB sheets (MOP-206 LEVEL / MOP-208 MIDI /
MOP-212 Shape B / MOP-217 trig-byte protocols) should repeat that path from
the current tip commit and record the new digest in `evidence/`. Unchanged
source may reuse `53a3e55d…`.

## Cloud-safe checks

```sh
npm run drafts:park-check
# drafts folder is skipped by modules:check publication gates
npm run modules:check -- --base origin/main
```

`verify.py` only prints readiness notes; it is not a behavioural pass.
`evidence/performance.json` has **static** ColdFire cycles from an object
dump (MOP-214); `measured` / load / stress stay null until ot_emu /
cfmeter on a host with a private package
([plan](evidence/cycles-performance-plan-mop228-2026-11-25.md);
[mop232](evidence/measured-qual-publish-gate-mop232-2026-11-25.md);
cloud tip **blocked** [mop233](evidence/host-measured-blocker-mop233-2026-11-25.md)).
Keep of this package is **PASS** (mop230 Accept + reboot). Catalog stays
**SHUT** (measured / qual Open) — see
[`evidence/measured-qual-publish-gate-mop232-2026-11-25.md`](evidence/measured-qual-publish-gate-mop232-2026-11-25.md).
