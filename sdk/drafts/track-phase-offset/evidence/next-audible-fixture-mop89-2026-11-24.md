# Next audible fixture plan — PHAS bias energy (MOP-89, tip-only)

Host tip after #59 / MOP-86. **Docs only** — no twin boot, no Accept, no
lifecycle, no `sdk/catalog.json` force-list. Do **not** invent a WAV / USB
peak delta here.

Later Keep-safe Undo protocol (peeks + WAV plan; elevates this sketch):
[`next-audible-fixture-mop109-2026-11-24.md`](next-audible-fixture-mop109-2026-11-24.md)
(MOP-109; queue lever #7 after MOP-100).

## Why this note

MOP-74 proved fire-time bias **magnitude** (probe counters + broadcast).
MOP-83 closed the honest catalog gate: counters alone do **not** publish.
The remaining publish gate is an Undo-only fixture where USB / MAIN (or a
track pair) energy **moves with signed PHAS bias** vs a reference — not
another counter-only pass.

## Preflight (must pass before any energy claim)

On tip-matched private package, RAM `--dev` Undo twin (never lifecycle):

| Check | Pass rule |
| --- | --- |
| Detour installed | jmp at `0x400a2e12` → `po_fire` |
| afterStore | non-NULL `po_on_store` |
| PLAY window | `po_fire_hits` advances |
| Bias isolation | unique biases in −64..0; `delta === bias_last`; broadcastOk |
| Screen Off | warn Jon: twin without Screen Off softs UP+NO until Keep returns (MOP-76) |

If preflight fails, stop — do not compare peaks.

## Candidate fixture (when twin is allowed)

Prefer a **two-track reference** so timing shift can show as energy
misalignment, not a mute gate:

1. Keep-safe inventory check; tip-matched PHAS package only (or MWMS that
   still leaves PHAS alone on the fire-time site).
2. T1 = reference pattern (steady trigs, FLEX or STATIC with a short non-
   continuous sample if RECORDING1 densifies like PROB mop75–85).
3. T2 = same grid; PMTR=PHAS; set a large signed bias (panel or DEP) while
   T1 stays centre.
4. Capture USB MAIN (and T1/T2 channels if available) for centre vs extreme
   bias under matched PLAY length / LEVEL.
5. Record peak / envelope tables honestly. A null or near-null delta is a
   valid result — write it; do not invent movement.
6. Undo → `[]`. Leave unit for Keep restore (power-cycle if twin softed
   Screen Off).

## What does **not** count

- Counter/broadcast proof alone (already MOP-74).
- Emulator-only timing.
- Catalog pin / elemod / Accept.
- Relabeling PROB audible misses as PHAS evidence.

## Cross links

- Catalog ceiling: `catalog-gate-mop83-2026-11-24.md`
- Bias counters: Project store `internal/mop74-prob-or-phas.md`
- Soft UP+NO: MOP-76 / `docs/OCTATRACK_HARDWARE_TRAPS.md`
