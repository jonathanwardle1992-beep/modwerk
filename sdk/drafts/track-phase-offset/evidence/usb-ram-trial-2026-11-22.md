# USB RAM trial — TRACK PHASE (MOP-16 evidence stub)

Date: 22 November 2026
Host: DESKTOP-JH92J0W (self-hosted)
Agent: bc-e8a5b0c4-9a46-51bd-9b97-38e6437c5652

## Package (private, not catalog-listed)

| Field | Value |
| --- | --- |
| Bytes | 282 |
| SHA-256 | `b47af265e4cccfdf35dc74ceca029147e27882a77b4eb41666e2106c2b55ecea` |
| Sites | dest lea `0x4000d042` pad_to=8 + PMTR count poke `0x400d38a8` → 32 |
| Unit | ColdFire-safe lea+cmpi stub (index 31; index 30 sunk). Full draft in `unit.full.s`. |

## Unit

| Field | Value |
| --- | --- |
| OS | 1.40C `164f3122…` |
| Base | `6d23e888…` (not `--dev`) |
| Command | `npm run device -- try …/track-phase-offset.mwrm --seconds 10 --socket 47811` (no `--accept`) |

## Outcome

- Precondition: FM Synth and Mute Modes cleared for lea/trig conflicts as needed; card restored after.
- Trial digest `b47af265e4cccfdf…` ran 10 s; DIAG slot running; **Undo/rollback**.
- Audible / panel / Keep **not observed** (base without `--dev`; no force-list).

## Note

4-byte lea-only rejoins at `0x4000d046` reboot this unit; use trig-prob's pad_to=8 / `0x4000d04a` pattern.

**Production source (later on this branch):** `unit.s` / manifest now target **PHAS index 36** with count poke **37** and sinks for 30..35, still pad_to=8. That build was **not** USB-trialled here — do not treat this note as evidence for index 36.
