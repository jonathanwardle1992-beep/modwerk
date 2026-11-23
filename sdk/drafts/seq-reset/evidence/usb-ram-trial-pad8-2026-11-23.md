# USB RAM trial — Seq Reset pad_to=8 (MOP-16 re-verify)

Date: 23 November 2026  
Host: DESKTOP-JH92J0W (self-hosted)  
Agent: bc-e8a5b0c4-9a46-51bd-9b97-38e6437c5652  
Source: commit `9d8f37ea5` (pad_to=8 dest lea)

## Package (private, not catalog-listed)

| Field | Value |
| --- | --- |
| Bytes | 606 |
| SHA-256 | `0667c69f7da74346f1bcf9d5e7905b7eddb6778c575e4d679bcc8170f3c271d7` |
| Module id | `98c20779` |
| Sites | dest lea `0x4000d042` **pad_to=8** → rejoin `0x4000d04a`; PMTR count poke `0x400d38a8` → 32 |
| Supersedes | Do **not** use prior package `25d68eb5…` (4-byte rejoin; reboots this unit) |

## Unit

| Field | Value |
| --- | --- |
| OS | 1.40C `164f3122…` |
| Base | `6d23e888…` (not `--dev`) |
| Command | `npm run device -- try …/seq-reset.mwrm --seconds 12 --socket 47811` (no `--accept`) |

## Outcome

- Precondition: temporary accepted removal of FM Synth (lea pad overlap).
- Trial digest `0667c69f…` ran 12 s; DIAG slot running; **Undo/rollback**.
- FM Synth restored with published `0.1.2-experimental.mwrm --accept`. Mute Modes stayed installed.
- Audible RST / FUNC+TRACK+YES / Keep **not observed**. No force-list.
