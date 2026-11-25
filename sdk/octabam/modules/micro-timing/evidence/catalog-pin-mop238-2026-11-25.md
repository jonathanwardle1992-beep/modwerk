# Catalog pin — MOP-238 Micro Timing

Jon AUTHORIZES catalog pin for Micro Timing only after mop237
`tests.qualification` place (#206). Tip-docs + promote + pin. **No** Accept
invent. **No** Proven invent beyond cited Keep mop230 + measured mop234 +
qual place mop237.

## Citation chain (required)

| Gate | Cite |
| --- | --- |
| Keep Accept + reboot | [mop230](usb-hw-mop230-keep-2026-11-25.md) — package `53a3e55d…` / 2978 B |
| Measured / load / stress | [mop234](otemu-cycles-mop234-2026-11-25.md) — **12688**; load 287.8/287.8; stress REACHED |
| `tests.qualification` place | [mop237](qualification-place-mop237-2026-11-25.md) — budget **47900**; battery **2052**; owner-review G |
| Catalog pin auth | Jon AUTHORIZES (MOP-238) |

## What landed

1. Promote `sdk/drafts/micro-timing/` → `sdk/octabam/modules/micro-timing/`
2. Pin `{ id: "micro-timing", version: "0.1.0-experimental", addedAt }` in
   `sdk/catalog.json`
3. Remove `micro-timing` from `drafts:park-check` `PARKED` list
4. Hub honesty (HARDWARE_TRAPS + module docs + app CHANGELOG)
5. Community + module release notes for first catalog release

## What this does **not** claim

- New Accept / twin / lifecycle
- Invented Proven / WAV / measured numbers
- Linked-image flash/code byte map (still unmeasured)
- Chip wall-clock timing (emulator instruction counts)

## Cross links

- Place: [`qualification-place-mop237-2026-11-25.md`](qualification-place-mop237-2026-11-25.md)
- Keep: [`usb-hw-mop230-keep-2026-11-25.md`](usb-hw-mop230-keep-2026-11-25.md)
- Measured: [`otemu-cycles-mop234-2026-11-25.md`](otemu-cycles-mop234-2026-11-25.md)
- Prior shut stamp: [`catalog-gate-mop225-2026-11-25.md`](catalog-gate-mop225-2026-11-25.md)
