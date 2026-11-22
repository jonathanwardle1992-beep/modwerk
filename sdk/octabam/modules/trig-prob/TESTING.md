# Trig Prob testing

## Publish ceiling (2026-11-22)

Honest stop line for this draft. **Do not** force-list into
`sdk/catalog.json`, build public packages, or forge
`sdk/trig-prob-build-approval.json` / `play-start` approvals.

| Gate | Status |
| --- | --- |
| Source draft (`unit.s`, docs, changelog, thumbnail) | In PR #3 |
| `fill_guards.py` against original 1.40C + wired `manifest.py` | Done (self-hosted) |
| Private ABI7 USB package | Done (872 B, sha `934ed0cee55dc6cc…`) — not published |
| USB RAM trial + Undo | Done on base `6d23e888…` (see Hardware) |
| Catalog list / configurator / publish | **Not allowed** without fuller evidence + review |
| Unrelated CI: `play-start` on `main` | Blocks Module PR checks until a separate Fix (owner `repeat98` approval or real qualification). Measured for that Fix: version `0.1.9-experimental`, `sourceSha256` `c8a519e7b4a38769e71469b1fdce047297222188a55600b9f253e8087ef40945`, `folderSha256` `f0bf3f1a5732161475e6e32b03cef15fe13474c8bc723bd93ee0accc433cd5ae`. Not forged here. |

## Commands and exact revision

Branch `cursor/trig-prob-lfo-f056`. Guards filled from local original OS 1.40C
(`sha256 164f31224bf61181e3f50e7dec40df9afcae5b16dbf6e4c0d0cc5e986af0a84e`).

```sh
python3 sdk/octabam/modules/trig-prob/fill_guards.py --os ~/.cache/modwerk-native/section_3_MAIN_OS.bin
# wired into manifest.py (detours + PMTR count poke), then private:
python3 -B sdk/runtime/loader/build.py --octabam trig-prob --name "TRIG PROB" \
  --upstream ~/.cache/modwerk-upstream/elekloader -o trig-prob.mwrm
```

Private package (not catalog-listed): **872 bytes**, module `9f1abc2a`,
sha256 `934ed0cee55dc6cc2f8a0f592bf4730154a37432c1228d7d4e56a2c90ba78cd0`,
ABI 7, 4 stock-code sites, 0 hooks. No `sdk/catalog.json` entry.

## Hardware (DESKTOP-JH92J0W, 22 Nov 2026)

| Field | Value |
| --- | --- |
| Unit | Octatrack MKII over USB (Modwerk vendor interface) |
| OS | 1.40C |
| Base SHA-256 | `6d23e888c47ab959762044c4facaa0b2b55fed85527284f38f3cea4d80beb58a` |
| Package digest | `934ed0cee55dc6cc2f8a0f592bf4730154a37432c1228d7d4e56a2c90ba78cd0` |
| Path | `npm run device -- try …/trig-prob.mwrm --seconds 10` (no `--accept`) |
| Agent | `bc-f962ad21-b411-58cf-9fd4-e569bd794592` (MOP-8) |

### Observed

1. **First try** with Mute Modes + FM Synth live: loader **refusal 3 (CONFLICT)**.
   - Mute Modes claims `0x40006844` (declared).
   - FM Synth (`synth`) claims `0x4000d03e` pad 8, which **overlaps** Trig Prob’s
     destination lea at `0x4000d042` (new finding; in `compatibility.conflicts`).
2. After temporary USB removal of Mute Modes and FM Synth (accepted removals so
   sites were free): **trial ran 10 s**, DIAG `slot running`, ticks advancing,
   then **rolled back** (Undo). Active digest restored to the pre-trial set.
3. **Self-test after Undo:** passed; modules 22/22 intact (Mute Modes still
   absent; FM Synth later re-accepted). Peaks CPU 83.4% T1–4 51.9% T5–8 83.5%.
4. **FM Synth restore:** `try public/.../synth/0.1.2-experimental.mwrm --accept` OK.
5. **Mute Modes restore:** published `0.2.1-experimental.mwrm` → refusal **1 (MALFORMED)**.
   Not restored in this session. Owner should put Mute Modes back from the card
   set / known-good package if needed.

### Not observed

- FUNC+TRACK+LEVEL panel edit (key path still unwired).
- Audible probability / LFO→PROB behaviour (trial only proved load + Undo).
- Frontend MCP `device_review` / `device_trial` (module not in catalog /
  prepared-ports allowlist; used `device.mjs try` instead).
- Keep / card persistence of Trig Prob (Undo only, by design).
- OT UI captures of toast / LFO SETUP PMTR=PROB.

## Stock flows

Not compared in detail. Deliberate change when installed: LFO SETUP PMTR count
30→31 and label PROB for index 30.

## Performance

Unmeasured beyond DIAG during the 10 s trial (slot running, no new refusal
spike attributed to the module). `evidence/performance.json` remains a template.

## Resources

Unmeasured. Authored estimate: one DRAM unit (code + 16 halfwords + 8
base bytes + RNG + toast), a few stock pokes/detours, no DSP memory.
