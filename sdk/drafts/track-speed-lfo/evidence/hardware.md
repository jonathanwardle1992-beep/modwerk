# Track Speed LFO — hardware evidence

**Status:** private USB RAM **Undo** reported for a ColdFire `pad_to=8`
destination stub (MOP-16, 22 Nov 2026). Production TSPD=34 path, audible
SCALE/LFO behaviour, Keep and Part/reboot persistence are **not** claimed.

## Reported (stub)

See [usb-ram-trial-2026-11-22.md](usb-ram-trial-2026-11-22.md).

| Field | Value |
| --- | --- |
| Host | self-hosted DESKTOP-JH92J0W |
| OS | 1.40C `164f3122…` |
| Base | `6d23e888…` (not `--dev`) |
| Package | 282 B, SHA-256 `3a83ba0a52ed6c8fe1fb3808d189da3a62aa1934f85a31cdbe042f80c746d445` |
| Sites | dest lea `0x4000d042` `pad_to=8`; PMTR count poke `0x400d38a8` → 32 |
| Unit under trial | `unit.s` lea+cmpi stub (index **31**, sink **30**). Full draft retained as `unit.full.s` (TSPD **34**). |
| Outcome | 10 s RAM trial; DIAG slot running; **Undo/rollback**. No Keep. Audible/panel not observed. |

Trap: 4-byte lea-only rejoins at `0x4000d046` reboot this unit; use the
trig-prob `pad_to=8` / `0x4000d04a` pattern.

## Still required before catalog list

1. Wire production TSPD=34 (`unit.full.s`) with count ≥35 + pad_to=8, private package.
2. Audible SCALE / LFO→TSPD checks; NORMAL vs PER TRACK; Part save/reload.
3. Keep only if requested; otherwise Undo remains the ceiling.
4. Measured ColdFire performance (`evidence/performance.json`) and OT UI captures.
5. Only then list in `sdk/catalog.json` — **do not force-list**.
