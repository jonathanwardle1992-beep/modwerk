# USB RAM trial — Seq Reset 0.1.0-experimental

Date: 22 November 2026  
Host: DESKTOP-JH92J0W (self-hosted worker)  
Agent: bc-e8a5b0c4-9a46-51bd-9b97-38e6437c5652 (MOP-16)

## Package (superseded — do not retry)

| Field | Value |
| --- | --- |
| Path | private `seq-reset.mwrm` (not published / not catalog-listed) |
| Bytes | 592 |
| SHA-256 | `25d68eb517d5e2819fa9eaad2e2acb0c1605c1280b41b21f6bb538f23589e91d` |
| Module id | `98c20779` |
| Sites | 2 (dest lea `0x4000d042` **4-byte** → `0x4000d046`, PMTR count poke `0x400d38a8` → 32) |
| Deferred | `sr_lfo_store` at `0x4000d07a` (6-byte span needs confirmed rejoin); FUNC+TRACK+YES key path |

## Unit

| Field | Value |
| --- | --- |
| Model | OCTATRACK 1.40C |
| Base | `6d23e888c47ab959762044c4facaa0b2b55fed85527284f38f3cea4d80beb58a` |
| Command | `npm run device -- try …/seq-reset.mwrm --seconds 12 --socket 47811` (no `--accept`) |

## Outcome (first trial)

- Precondition: temporary accepted removal of FM Synth (dest lea overlap at `0x4000d03e`/`0x4000d042`).
- Trial digest `25d68eb5…` ran 12 s; DIAG slot running; then **Undo/rollback**.
- FM Synth restored with published `0.1.2-experimental.mwrm --accept`. Mute Modes stayed installed (`73bab3b1`).

## Follow-up (critical) — 23 Nov 2026

Retrying the same package **reboots** the unit. Cause: 4-byte lea-only
displace rejoining at `0x4000d046`, which skips stock
`cmpi.w #0x7f00,d0`. Trig Prob and sibling drafts that load safely use
`pad_to=8` and rejoin at `0x4000d04a` after replaying that cmpi in the stub.

**Do not load `25d68eb5…` again.** Source in this PR now uses `pad_to=8`
(same 8-byte stock_guard as Trig Prob). A new private package + USB trial is
required before any further hardware claims.

## Not observed

- Rising-edge RST fire (store detour deferred).
- FUNC+TRACK+YES one-shot / panel (base `6d23e888…` does not answer `--dev` key/screen requests).
- Keep / catalog list.
- Safe load of a `pad_to=8` Seq Reset package (pending rebuild).

No force-list. No forged approvals.
