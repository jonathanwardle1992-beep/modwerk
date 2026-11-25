# Keep of Micro Timing — USB protocol (MOP-228 tip)

Tip-only sheet. Catalog **SHUT**. **Do not run** during Keep-safe Undo
AFK digs. **Do not** invent Proven. Execute only after Jon explicitly
authorizes an Accept / `device_keep` session for this package.

Prior behavioural digs (Undo-only) are **PASS** and are **not** Keep:
mop25 / mop207 / mop210 / mop215 / mop220 / mop222. Keep tip24 restore
after those digs is **not** Keep of Micro Timing.

## Why this sheet exists

mop225 / mop228 Keep publish gate: catalog stays closed while **Keep of
this package** is **Open**. FRONTEND_MCP already defines review → trial →
self-test → `device_keep` vs `device_undo`. HARDWARE_TRAPS already warns
that Accept on an empty `--dev` twin can rewrite the card set. This sheet
binds those published rules to Micro Timing without inventing companion
lists or inventing that Keep already ran.

## Envelope (authorized Keep session only)

| Check | Rule |
| --- | --- |
| Jon authorization | Explicit Accept/Keep for Micro Timing — not implied by AFK Undo dig |
| Tip package | `53a3e55d…` / 2978 B tip-matched, or rebuild from exact tip under test |
| Self-test | Actual passed device self-test on the trial — required before Keep |
| Accept path | Explicit `device_keep` only — never `device lifecycle` accident |
| Catalog / Proven invent | **SHUT** / none |

## Keep tip24 vs Keep of Micro Timing

| Concept | Meaning |
| --- | --- |
| Keep tip24 | Production base `eb667962…` (or SHA Jon names), inventory **24**, Screen Off + Mute Modes — restore via power-cycle after Undo digs |
| Keep of Micro Timing | Card set **retains** the tip-matched Micro Timing package after an explicit Keep of a reviewed trial |

Confusing the two forges Proven. mop25 production Undo left tip24 intact
and did **not** Keep Micro Timing.

## Ordered steps (when authorized)

1. **Preflight with Jon.** Confirm which card inventory must survive
   (tip24 companions vs intentional empty / replacement). Do not invent
   a companion allowlist. Record the named baseline.
2. **Tip-matched package.** Build or reuse `53a3e55d…` from the exact tip
   commit; record digest + byte length in evidence.
3. **`device_review`** of the module set that includes Micro Timing (and
   only the companions Jon named).
4. **`device_trial`** within the review window; require **actual** passed
   self-test. Mid-trial LCD may show MICRO T (already Proven on Undo
   twins — do not re-claim as Keep).
5. **Explicit `device_keep`.** Use the trial token; refuse if identity
   changed. Do **not** call lifecycle Accept helpers.
6. **Inventory after Keep.** Confirm Micro Timing is present on the saved
   set. Record before/after inventory host-local (never commit Keep dumps).
7. **Physical reboot persistence** (separate check). Power-cycle; confirm
   Micro Timing still present and MICRO T still reachable. Emulator /
   Undo dig ≠ reboot Keep.
8. **Evidence.** Write `usb-hw-*-keep-*.md` + frames under `media/` with
   provenance. Catalog pin stays **SHUT** until measured cycles +
   `tests.qualification` + owner review also clear
   ([keep-publish-gate](keep-publish-gate-mop228-2026-11-25.md)).

## Abort / honest miss

| Condition | Action |
| --- | --- |
| No Jon Accept authorization | **Do not run** — leave Keep **Open** |
| Self-test fails | Undo; record miss; no Keep |
| Foreign saved set / Keep refused | Record MCP refusal; do not invent recovery |
| Accidental lifecycle Accept | Stop; ASK JON; treat as Keep-tip24 incident (MOP-67 / MOP-74 class) |
| Empty-twin Accept wiped tip24 | Honest miss; restore Keep tip24 before further digs |

## What this tip does **not** claim

- That Keep of Micro Timing already ran (it has **not**).
- That mop25 / mop222 Undo digs are Keep Proven.
- Companion inventory Jon did not name.
- Measured cycles, placed `tests.qualification`, or a catalog pin.
- That tip-only AFK may Accept.

## Cross links

- Keep gate: [`keep-publish-gate-mop228-2026-11-25.md`](keep-publish-gate-mop228-2026-11-25.md)
- Catalog gate: [`catalog-gate-mop225-2026-11-25.md`](catalog-gate-mop225-2026-11-25.md)
- Undo production (no Keep): [`usb-hw-mop25-2026-11-23.md`](usb-hw-mop25-2026-11-23.md)
- MCP Keep/Undo: [FRONTEND_MCP.md](../../../../docs/FRONTEND_MCP.md)
- Card Accept trap: [OCTATRACK_HARDWARE_TRAPS.md](../../../../docs/OCTATRACK_HARDWARE_TRAPS.md)
