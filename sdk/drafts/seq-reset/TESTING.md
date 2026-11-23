# Seq Reset testing

## Publish ceiling (2026-11-23)

Honest stop. **Do not** force-list into `sdk/catalog.json`, build public
packages, forge audible RST, or Keep without behavioural evidence.

| Gate | Status |
| --- | --- |
| Source draft (`unit.s`, docs) in `sdk/drafts/` | Done — PR #4 |
| Dest lea `pad_to=8` → `0x4000d04a` | Done (`9d8f37ea5`) |
| Private package + USB Undo (load-safe) | Done — `0667c69f…` 606 B Undo OK (`973b8734e`) |
| Retired package `25d68eb5…` (4-byte lea) | **Do not load** (reboots) |
| `sr_lfo_store` detour | Deferred (needs OS span confirm + re-trial) |
| Audible rising-edge RST / panel one-shot | **Not observed** |
| Catalog list / public packages / Keep | **Blocked** until audible RST (+ store) |

Cloud cannot advance past this line: no local 1.40C OS, no USB sock.

## Hardware

- First Undo (unsafe): `evidence/usb-ram-trial-2026-11-22.md`
- pad_to=8 re-verify: `evidence/usb-ram-trial-pad8-2026-11-23.md`

## Next (self-hosted)

1. Confirm store insn span at `0x4000d07a`; wire `sr_lfo_store`; rebuild.
2. Observe audible RST (and panel if `--dev` base available).
3. Only then: promote to `sdk/octabam/modules/`, restore changelog, catalog list.
