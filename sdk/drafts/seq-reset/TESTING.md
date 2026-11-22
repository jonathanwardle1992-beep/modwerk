# Seq Reset testing

## Commands and exact revision

Source draft under `sdk/drafts/seq-reset/` on branch `cursor/seq-reset-lfo-e298`
(not scanned by `modules:check` / doctor until promoted back to
`sdk/octabam/modules/`). No native image has been built in this environment
(no original OS 1.40C extraction). USB device socket was not available from
this cloud agent, so no RAM trial ran here.

```sh
# When a local 1.40C MAIN OS is available:
python3 sdk/drafts/seq-reset/fill_guards.py --os ~/.cache/modwerk-native/section_3_MAIN_OS.bin
# paste guards into manifest.py, then promote to sdk/octabam/modules/ and:
npm run module:doctor -- seq-reset
npm run module:verify -- seq-reset --os <your 1.40C update>
npm run modules:compat -- seq-reset
```

`verify.py` only prints readiness notes; it is not a behavioural gate.

## Hardware and audio quality

Not run. Planned on one MKII (safe RAM trial, Keep/Undo rollback, no
unnecessary flash):

- Eight tracks; LFO → RST on one track must not move the others’ playheads.
- SQR / RND / HOLD waves, several MULT values, p-locks and scenes on DEP.
- FUNC+TRACK+YES one-shot while playing and while stopped.
- Beside Play Modes (expected compose). With Trig Prob only after a
  base-owned LFO-destination table (PMTR 30=PROB, 31=RST).
- Part switch / pattern change while an LFO targets RST.
- USB install → self-test → Undo (no Keep unless explicitly requested).

## Stock flows

Not run. Flows to compare with/without the module: LFO SETUP PMTR list
length, PLAY/STOP, pattern change, TRACK TRIG EDIT, SAVE/LOAD project,
mute/solo.

Deliberate stock-flow change: LFO SETUP PMTR gains one destination
(RST). Documented in the README; opt out by omitting the module.

## Performance

Not run. ColdFire template started at `evidence/performance.json`. Worst
case should be the redirected lea per LFO frame when PMTR=RST plus a short
edge compare after those stores. Compare against stock under `cfmeter` /
`ot_emu`.

## Resources

Unmeasured. Authored estimate: one DRAM unit (code + 16 halfwords + 8
prev bytes + toast), a few stock pokes/detours, no DSP memory.

## Hardware

Untested in this environment. Blocker: no `/tmp/modwerk-ot.sock` / USB
bridge from the cloud agent to the connected unit.

## OT UI capture evidence

Pending: FUNC+TRACK+YES toast and LFO SETUP with PMTR=RST.
