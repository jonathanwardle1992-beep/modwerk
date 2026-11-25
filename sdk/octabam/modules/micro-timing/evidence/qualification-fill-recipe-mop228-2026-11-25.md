# Qualification stub fill recipe (MOP-228, tip-only)

After mop222 MIDI stock / field **PASS**, mop214 `cycles.static`, mop228
Keep publish-gate honesty, mop230 Keep Accept + reboot **PASS**, and
mop234 measured **12688** + load/stress **PASS**. **Docs only** — no USB
twin, no Accept, no lifecycle, no `sdk/catalog.json` force-list. Do **not**
invent memory package totals, hardware check pass marks, or readiness.
`tests.qualification` was **placed** under Jon owner-review (G) in
[MOP-237](qualification-place-mop237-2026-11-25.md). Catalog pin remains
**SHUT**.

Cite TEMPO mop213 / SPOS mop176 **structure** only — never copy their
numbers.

Retargeted by [MOP-232 measured/qual gate](measured-qual-publish-gate-mop232-2026-11-25.md)
[MOP-235 qualification gate](qualification-gate-mop235-2026-11-25.md),
and [MOP-237 place](qualification-place-mop237-2026-11-25.md):
Keep inventory/card-save + reboot persistence are **Proven** (mop230);
measured + load/stress are **Filled** (mop234); `tests.qualification` is
**Placed** (mop237 owner review G). Catalog remains **SHUT**.

## Why this note

Publishability after stock opens + Keep + measured needs a ColdFire-shaped
fill path for later owner review. Undo dig ≠ Keep ≠ measured ≠
qualification ≠ catalog pin. Static cycles ≠ measured. Keep PASS ≠
qualification place. Measured fill ≠ place. This sheet is the hook;
filling / placing later is a separate dig.

## Anti-patterns (never)

| Trap | Why it fails |
| --- | --- |
| Copy [`../qualification.example.json`](../qualification.example.json) DSP fields into the manifest | Example stays a scaffold; Micro Timing is ColdFire-only |
| Fill nulls with zeros / peer integers | Invented measurements |
| Place `tests.qualification` before reports exist | Incomplete records fail publication |
| Treat mop25–222 Undo digs as Keep / reboot persistence | Undo ≠ Keep (Keep is mop230 PASS — cite that sheet) |
| Treat mop230 Keep PASS as placed `tests.qualification` | Keep ≠ qualification object |
| Treat mop234 measured fill as placed `tests.qualification` | Measured ≠ qualification object |
| Use twin digest alone as `imageSha256` | Qualification image is the local stress/functional image |
| Force-list `sdk/catalog.json` | Pin stays **SHUT** |

## Ordered recipe (object **placed** mop237; catalog still SHUT)

### A. Preconditions — **ready to cite**

1. `tests.report` → `TESTING.md`; evidence sheets declared.
2. `tests.evidenceRevision` will name the exact tested source commit
   (still set at place time — do not invent).
3. Cycles: static filled ([mop214](cycles-static-mop214-2026-11-25.md)
   **12720**); measured filled ([mop234](otemu-cycles-mop234-2026-11-25.md)
   **12688** + load/stress) — [`performance.json`](performance.json).
4. Screenshots: unit USB/LCD under `evidence/media/` (mop207–222) + emu
   `media/`; tutorial / black-and-white style still need publication
   listing when promoting.
5. No twin / Accept / lifecycle from this tip.

### B. Identity (cite; fill only when known) — **Filled (mop237)**

```sh
node --input-type=module - <<'JS'
import { readFile } from 'node:fs/promises'
import { resolve } from 'node:path'
import { parseModuleDocument } from './src/catalog/module-contract.ts'
import { moduleNativeSourceSha256 } from './scripts/module-qualification.mjs'
const folder = resolve('sdk/octabam/modules/micro-timing')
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

### C. `cycles[]` — one **coldfire** record (no DSP) — **numbers known**

| Rule | Detail |
| --- | --- |
| Count | Exactly one: `processor: "coldfire"` |
| Unit | `cycles/event` |
| Method | Point at [`performance.json`](performance.json); static **12720** (MOP-214); measured **12688** (MOP-234) |
| Conditions | One LEVEL rewrite on MICRO T (64-step walk); MIDI/audio side; clamp endpoints |
| Report | `TESTING.md` |
| Budget | **47900** owner-reviewed (mop237) — full 362.8 µs frame @ 132 MHz; LEVEL-event |

### D. Memory regions (named; totals when measured) — **Filled battery (mop237)**

Source-visible battery table: `mt_ensure` clears 0x200 longs (2048 bytes)
at `0x100f9000`–`0x100f97ff` plus 4-byte magic at `0x100f8ffc` → tip-wired
**2052** sharedBytes (mop237). Package file **2978** B remains Keep
identity only — linked flash/code unmeasured (limitation). No DSP.

### E. Hardware functional (QLR shape; Undo digs ≠ Keep ≠ measured ≠ qual)

Functional prose may **cite** mop25–222 Undo digs (MICRO T LCD, LEVEL
shapes, stock MICRO TIMING opens, field 0 vs 2), mop230 Keep Accept +
reboot persistence, and mop234 ≥60 s stress / load as prior evidence
only. Checks stay failed / pending until a real qualification report —
mop230 Keep PASS and mop234 measured fill do **not** place
`tests.qualification`.

### F. Documentation / screenshots — **paths exist**

Tutorial steps already in presentation. Unit frames under
`evidence/media/`; emu frames under `../media/`. List only when paths are
in-repo or declared; do not invent OCR Proven beyond recorded sheets.

### G. Place `tests.qualification` + owner review — **Placed (MOP-237)**

Jon AUTHORIZES owner-review (G). MOP-237 places the object from Proven
only — see
[`qualification-place-mop237-2026-11-25.md`](qualification-place-mop237-2026-11-25.md).
Catalog pin followed separately as **PINNED** (MOP-238 / #207; cite Keep
mop230 + measured mop234 + this place). Tip closeout
[mop241](publish-closeout-honesty-mop241-2026-11-25.md).

## Cross links

- Qual gate (current): [`qualification-gate-mop235-2026-11-25.md`](qualification-gate-mop235-2026-11-25.md)
- Measured/qual gate: [`measured-qual-publish-gate-mop232-2026-11-25.md`](measured-qual-publish-gate-mop232-2026-11-25.md)
- Keep gate: [`keep-publish-gate-mop228-2026-11-25.md`](keep-publish-gate-mop228-2026-11-25.md)
- Keep evidence: [`usb-hw-mop230-keep-2026-11-25.md`](usb-hw-mop230-keep-2026-11-25.md)
- Measured dig: [`otemu-cycles-mop234-2026-11-25.md`](otemu-cycles-mop234-2026-11-25.md)
- Cycles plan: [`cycles-performance-plan-mop228-2026-11-25.md`](cycles-performance-plan-mop228-2026-11-25.md)
- Static: [`cycles-static-mop214-2026-11-25.md`](cycles-static-mop214-2026-11-25.md)
- Catalog gate: [`catalog-gate-mop225-2026-11-25.md`](catalog-gate-mop225-2026-11-25.md)
- Field reference: [MODULE_QUALIFICATION.md](../../../../docs/MODULE_QUALIFICATION.md)
- TEMPO recipe structure (cite only): [`../../tempo-lfo/evidence/qualification-fill-recipe-mop213-2026-11-25.md`](../../tempo-lfo/evidence/qualification-fill-recipe-mop213-2026-11-25.md)
