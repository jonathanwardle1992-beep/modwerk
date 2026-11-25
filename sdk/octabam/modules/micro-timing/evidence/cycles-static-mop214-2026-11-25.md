# ColdFire cycles static dig (MOP-214)

Host: cloud tip · Europe/London · 25 November 2026  
Keep-safe: no Accept, no catalog pin, no twin, no lifecycle.

| Check | Result |
| --- | --- |
| Cross assemble | **Yes** — `m68k-linux-gnu-as -mcpu=54455` (Ubuntu `binutils-m68k-linux-gnu` 2.42) |
| Project `m68k-elf-as` | **Absent** on this host |
| Private MAIN OS / ot_emu compose | **Absent** — measured / load / stress **stall** |
| Static authored (object dump) | **795** → **12720** cycles (×16) |
| `cycles.measured` / budget / load / stress | **null** |
| Catalog | **SHUT** |
| Accept | none |

## Static method

```text
m68k-linux-gnu-as -mcpu=54455 -o mt.o sdk/drafts/micro-timing/microtiming.s
m68k-linux-gnu-objdump -d mt.o
```

One **LEVEL** event on MICRO T that changes the remembered byte and walks
all 64 steps (MIDI side; lo-clamp on input delta and result; `mt_ensure`
already warm):

| Block | Authored executed |
| --- | ---: |
| `mt_level` (MICRO T path) | 10 |
| `mt_apply` (lo/lo + rewrite) | 22 |
| `mt_current` | 20 |
| `mt_ensure` (steady magic hit) | 4 |
| `mt_rewrite` (MIDI) | 12 |
| `mt_steps` (1 + 64×11 + rts) | 706 |
| `mt_dirty` | 21 |
| **Total** | **795** |

ColdFire V4 envelope ×16 → `cycles.static = 12720`. Object-only
(unlinked); **not** a linked remix objdump and **not** ot_emu PC-watch.
Stock `jsr` targets are stock cost and are excluded from the authored
count. First-time `mt_ensure` (512× `clr.l` loop) is one-shot init, not
this LEVEL bound. Emulator instruction counts ≠ chip timing.

`evidence/performance.json`: `cycles.static` filled; `measured` /
`budget` / load / stress remain **null**. `npm run perf:audit -- check`
still fails on those — expected until a self-hosted mop55/mop57-shaped
run.

## Honest stall (measured / load / stress)

Same pattern as seq-pos mop178 partial fill, and the mop192 Cross gate:
without a private 1.40C extract + ot_emu remix, PC-watch and cfmeter
cannot run. This tip does **not** invent those numbers.

## What this dig does **not** claim

- That `perf:audit` passes.
- That measured / cfmeter / stress numbers exist.
- LEVEL offset / MIDI-side LCD Proven, Keep, qualification, or catalog pin.

## Cross links

- Stub/record: [`performance.json`](performance.json)
- Ceiling: mop25 / MOP-206 / MOP-207 / MOP-210 tip lineage
- SPOS static pattern (cite): [`../../seq-pos/evidence/usb-cycles-mop178-2026-11-24.md`](../../seq-pos/evidence/usb-cycles-mop178-2026-11-24.md)
