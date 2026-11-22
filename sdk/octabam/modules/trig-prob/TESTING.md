# Trig Prob testing

## Publish ceiling (2026-11-22)

Honest stop line for this draft. **Do not** force-list into
`sdk/catalog.json`, build public packages, or forge
`sdk/trig-prob-build-approval.json` / `play-start` approvals.

| Gate | Status |
| --- | --- |
| Source draft (`unit.s`, docs, changelog, thumbnail) | In PR #3 |
| `fill_guards.py` against original 1.40C + wired `manifest.py` | Pending (self-hosted unit trial in flight) |
| Native / USB packages | Blocked on guards |
| `modules:check` qualification for `trig-prob` | Will fail until real qualification or owner-approved-update |
| Catalog list / configurator / publish | **Not allowed** without real evidence |
| Unrelated CI: `play-start` on `main` | Blocks Module PR checks until a separate Fix (owner `repeat98` approval or real qualification). Measured for that Fix: version `0.1.9-experimental`, `sourceSha256` `c8a519e7b4a38769e71469b1fdce047297222188a55600b9f253e8087ef40945`, `folderSha256` `f0bf3f1a5732161475e6e32b03cef15fe13474c8bc723bd93ee0accc433cd5ae`. Not forged here. |

Unit trial ownership: self-hosted agent on DESKTOP-JH92J0W
(`bc-f962ad21-b411-58cf-9fd4-e569bd794592`). Cloud agents stand by for its
evidence (fill_guards output, RAM trial + Undo results) and merge it onto
this branch when it lands. No second self-hosted spawn while that turn is
in flight.

## Commands and exact revision

Source draft on branch `cursor/trig-prob-lfo-f056` (head at the commit that
pins `evidenceRevision`). No native image has been built in the cloud
environment (no original OS 1.40C extraction there).

```sh
# When a local 1.40C MAIN OS is available:
python3 sdk/octabam/modules/trig-prob/fill_guards.py --os ~/.cache/modwerk-native/section_3_MAIN_OS.bin
# paste guards into manifest.py, then:
npm run module:doctor -- trig-prob
npm run module:verify -- trig-prob --os <your 1.40C update>
npm run modules:compat -- trig-prob
```

`verify.py` only prints readiness notes; it is not a behavioural gate.

## Hardware and audio quality

Not yet recorded on this PR. Planned (and delegated to the self-hosted
trial) on one MKII (or MKI):

- Eight tracks with different PROB bases; isolation when editing one track.
- LFO → PROB with RND/SQR/HOLD, p-locks on DEP, scene A/B on DEP.
- Trig conditions (A:B, FILL) still respected; probability after them.
- Part save/reload and power-cycle survival of bases (panel bases are
  DRAM-only in 0.1.0 — **expected gap**: bases do not survive reboot until
  a project/PERSONALIZE store is designed).
- Beside Play Modes and without Mute Modes (declared conflict).
- USB: `device_review` → `device_trial` → self-test → **`device_undo`**
  (safe RAM rollback). Keep only if the trial identity allows it and the
  card set is not foreign.

## Stock flows

Not run. Flows to compare with/without the module: TRACK TRIG EDIT, LFO
SETUP PMTR list length, mute/solo, pattern change, SAVE/LOAD project.

Deliberate stock-flow change: LFO SETUP PMTR gains one destination
(PROB). Documented above; opt out by omitting the module.

## Performance

Not run. ColdFire template started at `evidence/performance.json`. Worst
case should be one roll per new trig plus the redirected lea per LFO
frame when PMTR=PROB. Compare against stock under `cfmeter` / `ot_emu` as
Deja Vu and slow-lfo did.

## Resources

Unmeasured. Authored estimate: one DRAM unit (code + 16 halfwords + 8
base bytes + RNG + toast), a few stock pokes/detours, no DSP memory.

## Hardware

Untested on this branch until the self-hosted trial posts results. Do not
treat emulator or cloud-VM absence of USB as a pass.

## OT UI capture evidence

Pending: FUNC+TRACK+LEVEL toast and LFO SETUP with PMTR=PROB.
