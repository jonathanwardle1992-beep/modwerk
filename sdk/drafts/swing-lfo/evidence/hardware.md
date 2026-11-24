# Swing LFO — hardware evidence

**Status:** USB RAM Undo observed only on a temporary evidence stub
(index 31 / count 32). Production **SWING = 33** / count ≥ 34 has not been
re-trialed for audible swing. No Keep. No force-list.

MOP-71: tip-matched contribute package publishes via `sw_on_store`
(`after_store`); base owns `0x4000d07a` (`mw_lfo_pmtr_store`). Do **not**
plan a private store detour.

## Observed (MOP-16, 22 Nov 2026)

See [usb-ram-trial-2026-11-22.md](usb-ram-trial-2026-11-22.md). Private
package `b20cbeb6…`, pad_to=8 dest lea, 10 s `device try` + Undo on base
`6d23e888…`. Audible / panel not observed. Stub archived as
`unit.evidence-stub.s`.

## Production tip still needs

1. Tip-matched private rebuild of contribute `unit.s` (SWING=33) when the
   twin host changes.
2. Audible swing energy move under Undo (null delta allowed; do not invent) —
   Keep-safe protocol tip: [next-audible-fixture-mop103-2026-11-24.md](next-audible-fixture-mop103-2026-11-24.md).
3. PMTR label formatter / UI captures for index 33; then promote + catalog
   list after owner review.
4. Keep only if separately authorized.

Do not invent production-index audible results from the stub trial. Do not
Keep or force-list without owner authorization and matching evidence.
