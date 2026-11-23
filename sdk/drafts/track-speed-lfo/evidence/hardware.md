# Track Speed LFO — hardware evidence

**Status:** production unit is TSPD=**34** (linked `unit.s`). Private USB
RAM **Undo** is reported only for a temporary index-31 stub (`unit.stub.s`).
Audible TSPD=34, store publish, Keep and Part/reboot persistence are **not**
claimed.

## Reported (stub, MOP-16)

See [usb-ram-trial-2026-11-22.md](usb-ram-trial-2026-11-22.md).

| Field | Value |
| --- | --- |
| Host | self-hosted DESKTOP-JH92J0W |
| OS | 1.40C `164f3122…` |
| Base | `6d23e888…` (not `--dev`) |
| Package | 282 B, SHA-256 `3a83ba0a52ed6c8fe1fb3808d189da3a62aa1934f85a31cdbe042f80c746d445` |
| Sites | dest lea `0x4000d042` `pad_to=8`; PMTR count → 32 |
| Unit under trial | `unit.stub.s` (index **31**, sink **30**) |
| Outcome | 10 s RAM trial; **Undo**. No Keep. Audible/panel not observed. |

Trap: 4-byte lea-only rejoins at `0x4000d046` reboot this unit; production
uses `pad_to=8` / `0x4000d04a`.

## Production unit (source)

Linked `unit.s`: TSPD **34**, count poke **35**, dest + formatter wired,
`ts_lfo_store` coded at `0x4000d07a` but deferred in the manifest until its
stock_guard is filled.

## Still required before catalog list

1. Confirm/wire `ts_lfo_store`; private TSPD=34 package.
2. Audible SCALE / LFO→TSPD; NORMAL vs PER TRACK; Part save/reload.
3. Keep only if requested.
4. Measured ColdFire performance and OT UI captures.
5. Only then list in `sdk/catalog.json` — **do not force-list**.
