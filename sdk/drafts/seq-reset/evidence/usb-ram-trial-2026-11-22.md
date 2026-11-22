# USB RAM trial — Seq Reset 0.1.0-experimental

Date: 22 November 2026  
Host: DESKTOP-JH92J0W (self-hosted worker)  
Agent: bc-e8a5b0c4-9a46-51bd-9b97-38e6437c5652 (MOP-16)

## Package

| Field | Value |
| --- | --- |
| Path | private `seq-reset.mwrm` (not published / not catalog-listed) |
| Bytes | 592 |
| SHA-256 | `25d68eb517d5e2819fa9eaad2e2acb0c1605c1280b41b21f6bb538f23589e91d` |
| Module id | `98c20779` |
| Sites | 2 (dest lea `0x4000d042`, PMTR count poke `0x400d38a8` → 32) |
| Deferred | `sr_lfo_store` at `0x4000d07a` (6-byte span needs confirmed rejoin); FUNC+TRACK+YES key path |

## Unit

| Field | Value |
| --- | --- |
| Model | OCTATRACK 1.40C |
| Base | `6d23e888c47ab959762044c4facaa0b2b55fed85527284f38f3cea4d80beb58a` |
| Command | `npm run device -- try …/seq-reset.mwrm --seconds 12 --socket 47811` (no `--accept`) |

## Outcome

- Precondition: temporary accepted removal of FM Synth (dest lea overlap at `0x4000d03e`/`0x4000d042`).
- Trial digest `25d68eb5…` ran 12 s; DIAG slot running; then **Undo/rollback**.
- FM Synth restored with published `0.1.2-experimental.mwrm --accept`. Mute Modes stayed installed (`73bab3b1`).

## Not observed

- Rising-edge RST fire (store detour deferred).
- FUNC+TRACK+YES one-shot / panel (base `6d23e888…` does not answer `--dev` key/screen requests).
- Keep / catalog list.

No force-list. No forged approvals.
