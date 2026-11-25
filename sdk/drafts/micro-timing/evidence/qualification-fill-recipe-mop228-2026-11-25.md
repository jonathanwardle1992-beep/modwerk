# Qualification stub fill recipe (MOP-228, tip-only)

After mop222 MIDI stock / field **PASS**, mop214 `cycles.static`, mop228
Keep publish-gate honesty, and mop230 Keep Accept + reboot **PASS**.
**Docs only** — no USB twin, no Accept, no lifecycle, no
`sdk/catalog.json` force-list. Do **not** invent cycle measured, memory
package totals, or readiness. Leave `tests.qualification` **absent** from
the manifest until A–G are honest.

Cite TEMPO mop213 / SPOS mop176 **structure** only — never copy their
numbers.

Retargeted by [MOP-232 measured/qual gate](measured-qual-publish-gate-mop232-2026-11-25.md):
Keep inventory/card-save + reboot persistence are **Proven** (mop230);
measured + placed qualification remain **Open**.

## Why this note

Publishability after stock opens + Keep needs a ColdFire-shaped fill path
for later owner review. Undo dig ≠ Keep ≠ qualification ≠ catalog pin.
Static cycles ≠ measured. Keep PASS ≠ qualification place. This sheet is
the hook; filling it later is a separate dig.

## Anti-patterns (never)

| Trap | Why it fails |
| --- | --- |
| Copy [`../qualification.example.json`](../qualification.example.json) DSP fields into the manifest | Example stays a scaffold; Micro Timing is ColdFire-only |
| Fill nulls with zeros / peer integers | Invented measurements |
| Place `tests.qualification` before reports exist | Incomplete records fail publication |
| Treat mop25–222 Undo digs as Keep / reboot persistence | Undo ≠ Keep (Keep is mop230 PASS — cite that sheet) |
| Treat mop230 Keep PASS as placed `tests.qualification` | Keep ≠ qualification object |
| Use twin digest alone as `imageSha256` | Qualification image is the local stress/functional image |
| Force-list `sdk/catalog.json` | Pin stays **SHUT** |

## Ordered recipe (leave object absent until A–G are honest)

### A. Preconditions

1. `tests.report` → `TESTING.md`; evidence sheets declared.
2. `tests.evidenceRevision` will name the exact tested source commit.
3. Cycles: static filled ([mop214](cycles-static-mop214-2026-11-25.md));
   measured stays null until ot_emu
   ([plan](cycles-performance-plan-mop228-2026-11-25.md);
   cloud tip blocked [mop233](host-measured-blocker-mop233-2026-11-25.md)).
4. Screenshots: unit USB/LCD under `evidence/media/` (mop207–222) + emu
   `media/`; tutorial / black-and-white style still need publication
   listing when promoting.
5. No twin / Accept / lifecycle from this tip.

### B. Identity (cite; fill only when known)

```sh
node --input-type=module - <<'JS'
import { readFile } from 'node:fs/promises'
import { resolve } from 'node:path'
import { parseModuleDocument } from './src/catalog/module-contract.ts'
import { moduleNativeSourceSha256 } from './scripts/module-qualification.mjs'
const folder = resolve('sdk/drafts/micro-timing')
const document = parseModuleDocument(JSON.parse(await readFile(resolve(folder, 'octamod.module.json'), 'utf8')))
console.log(await moduleNativeSourceSha256(folder, document))
JS
```

| Field | Fill rule |
| --- | --- |
| `moduleVersion` | Manifest version at publication |
| `sourceSha256` | Command above — never invent |
| `imageSha256` | Local image the **hardware** report used — not Undo twin digest alone |
| `tests.evidenceRevision` | Exact Git commit of the tested source tree |

### C. `cycles[]` — one **coldfire** record (no DSP)

| Rule | Detail |
| --- | --- |
| Count | Exactly one: `processor: "coldfire"` |
| Unit | `cycles/event` |
| Method | Point at [`performance.json`](performance.json); static **12720** now; measured null until plan B |
| Conditions | One LEVEL rewrite on MICRO T (64-step walk); MIDI/audio side; clamp endpoints |
| Report | `TESTING.md` |

### D. Memory regions (named; totals when measured)

Source-visible battery table: `mt_ensure` clears 0x200 longs (2048 bytes)
at `0x100f9000`–`0x100f97ff` plus 4-byte magic at `0x100f8ffc` (named in
octamod / TESTING). Package / flash / shared totals stay **null** until a
linked image accounts them. No DSP.

### E. Hardware functional (QLR shape; Undo digs ≠ Keep ≠ qual)

Functional prose may **cite** mop25–222 Undo digs (MICRO T LCD, LEVEL
shapes, stock MICRO TIMING opens, field 0 vs 2) and mop230 Keep Accept +
reboot persistence as prior evidence only. Stress / measured cycles remain
**Open** until [cycles plan](cycles-performance-plan-mop228-2026-11-25.md)
runs on a host. Checks stay failed / pending until a real qualification
report — mop230 Keep PASS does **not** place `tests.qualification`.

### F. Documentation / screenshots

Tutorial steps already in presentation. Unit frames under
`evidence/media/`; emu frames under `../media/`. List only when paths are
in-repo or declared; do not invent OCR Proven beyond recorded sheets.

### G. Place `tests.qualification` + owner review

Only after A–F are honest and an owner (or scoped author) reviews.
Until then the object stays **absent**. Catalog pin remains **SHUT**
even after place — measured + migration remain separate (Keep already
**PASS** mop230).

## Cross links

- Measured/qual gate: [`measured-qual-publish-gate-mop232-2026-11-25.md`](measured-qual-publish-gate-mop232-2026-11-25.md)
- Keep gate: [`keep-publish-gate-mop228-2026-11-25.md`](keep-publish-gate-mop228-2026-11-25.md)
- Keep evidence: [`usb-hw-mop230-keep-2026-11-25.md`](usb-hw-mop230-keep-2026-11-25.md)
- Cycles plan: [`cycles-performance-plan-mop228-2026-11-25.md`](cycles-performance-plan-mop228-2026-11-25.md)
- Static: [`cycles-static-mop214-2026-11-25.md`](cycles-static-mop214-2026-11-25.md)
- Catalog gate: [`catalog-gate-mop225-2026-11-25.md`](catalog-gate-mop225-2026-11-25.md)
- Field reference: [MODULE_QUALIFICATION.md](../../../../docs/MODULE_QUALIFICATION.md)
- TEMPO recipe structure (cite only): [`../../tempo-lfo/evidence/qualification-fill-recipe-mop213-2026-11-25.md`](../../tempo-lfo/evidence/qualification-fill-recipe-mop213-2026-11-25.md)
