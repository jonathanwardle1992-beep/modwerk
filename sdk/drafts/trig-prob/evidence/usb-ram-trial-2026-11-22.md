# USB RAM trial — Trig Prob 0.1.0-experimental

Date: 22 November 2026  
Host: DESKTOP-JH92J0W (self-hosted worker)  
Agent: bc-f962ad21-b411-58cf-9fd4-e569bd794592 (MOP-8)

## Package

| Field | Value |
| --- | --- |
| Path | private `trig-prob.mwrm` (not published / not catalog-listed) |
| Bytes | 872 |
| SHA-256 | `934ed0cee55dc6cc2f8a0f592bf4730154a37432c1228d7d4e56a2c90ba78cd0` |
| Module id | `9f1abc2a` |
| ABI | 7 |
| Sites | 4 (dest lea, trig starter, PMTR formatter, PMTR count poke) |

## Unit

| Field | Value |
| --- | --- |
| Model | OCTATRACK 1.40C |
| Base | `6d23e888c47ab959762044c4facaa0b2b55fed85527284f38f3cea4d80beb58a` |
| Command | `npm run device -- try <mwrm> --seconds 10 --socket 47811` (no `--accept`) |

## Outcome

- Trial token / digest running: `934ed0cee55dc6cc…` for 10 s; DIAG slot running; then **rolled back (Undo)**.
- Precondition: temporarily removed Mute Modes and FM Synth (accepted removals) so sites were free.
- First attempts with those modules live: loader refusal **3 CONFLICT** (expected for Mute Modes; new overlap with synth at `0x4000d03e`/`0x4000d042`).
- Self-test after Undo: **passed** (22/22 intact at that moment).
- FM Synth restored with published `0.1.2-experimental.mwrm`. Mute Modes published package refused **MALFORMED** on reinstall; not restored here.

No Keep. No forged approvals. Not force-listed in `sdk/catalog.json`.
