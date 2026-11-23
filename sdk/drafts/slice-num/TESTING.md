# Slice Num testing

## Commands and exact revision

Source draft on branch `cursor/slice-num-lfo-7721`, parked under
`sdk/drafts/slice-num/`. No native image has been built in this environment
(no original OS 1.40C extraction). USB device socket was not available from
this cloud agent, so no RAM trial ran here.

```sh
# When a local 1.40C MAIN OS is available:
python3 sdk/drafts/slice-num/fill_guards.py --os ~/.cache/modwerk-native/section_3_MAIN_OS.bin
# paste guards into manifest.py, then promote to sdk/octabam/modules/ and:
npm run module:doctor -- slice-num
npm run module:verify -- slice-num --os <your 1.40C update>
npm run modules:compat -- slice-num
```

`verify.py` only prints readiness notes; it is not a behavioural gate.

## Hardware and audio quality

Not run. Planned on one MKII when the unit lock is free (safe RAM trial,
Keep/Undo rollback, no unnecessary flash):

- Sliced Flex/Static sample; LFO → SLIC on one track must not move others.
- RND / SQR / HOLD waves, several MULT values, p-locks and scenes on DEP.
- SRC SETUP SLIC base edit while PMTR≠SLIC (sync) and while driven (overwrite).
- Beside Beat Slicer / SNAP if present (expected compose; verify).
- Part switch / pattern change while an LFO targets SLIC.
- USB install → self-test → Undo (no Keep unless explicitly requested).

## Stock flows

Not run. Flows to compare with/without the module: LFO SETUP PMTR list
length (expect +3 count when alone, indices 30–31 reserved), SRC SETUP
SLIC, PLAY/STOP, pattern change, SAVE/LOAD project, mute/solo.

Deliberate stock-flow change: LFO SETUP PMTR gains destination SLIC at
index 32 (and grows the count to 33 when this module owns the poke).
Documented in the README; opt out by omitting the module.

## Performance

Not run. ColdFire template started at `evidence/performance.json`. Worst
case should be the redirected lea per LFO frame when PMTR=SLIC plus a short
publish after those stores. Compare against stock under `cfmeter` /
`ot_emu`.

## Resources

Unmeasured. Authored estimate: one DRAM unit (code + 16 halfwords + 8
dirty bytes), a few stock pokes/detours, no DSP memory.

## Hardware

Untested in this environment. Blocker: no `/tmp/modwerk-ot.sock` / USB
bridge from the cloud agent to the connected unit. Unit evidence only when
the desk lock is free and a safe RAM trial is authorized.

## OT UI capture evidence

Pending: SRC SETUP → SLIC and LFO SETUP with PMTR=SLIC.

## MOP-16 (22 Nov 2026)
- fill_guards OK; private USB package; RAM Undo 10 s on base `6d23e888�` (pad_to=8 dest stub).

