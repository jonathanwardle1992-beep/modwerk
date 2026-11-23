# Swing LFO — hardware evidence

**Status:** USB RAM Undo observed only on a temporary evidence stub
(index 31 / count 32). Production **SWING = 33** / count ≥ 34 has not been
re-trialed. No Keep. No force-list.

## Observed (MOP-16, 22 Nov 2026)

See [usb-ram-trial-2026-11-22.md](usb-ram-trial-2026-11-22.md). Private
package `b20cbeb6…`, pad_to=8 dest lea, 10 s `device try` + Undo on base
`6d23e888…`. Audible / panel not observed. Stub archived as
`unit.evidence-stub.s`.

## Production tip still needs

1. Native rebuild of production `unit.s` (SWING=33, count poke 34, 30..32 sunk).
2. Confirm / wire `sw_after_store` at `0x4000d07a` (deferred like seq-reset).
3. Fresh USB RAM trial + Undo on that tip; optional audible swing check.
4. PMTR label formatter for index 33; UI captures; then promote + catalog list.

Do not invent production-index results from the stub trial. Do not Keep or
force-list without owner authorization and matching evidence.
