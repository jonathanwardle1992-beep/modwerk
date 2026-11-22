# Trig Prob testing

## Commands and exact revision

Source draft on branch `cursor/trig-prob-lfo-f056`. No native image has been
built in this environment (no original OS 1.40C extraction).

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

Not run. Planned on one MKII (or MKI):

- Eight tracks with different PROB bases; isolation when editing one track.
- LFO → PROB with RND/SQR/HOLD, p-locks on DEP, scene A/B on DEP.
- Trig conditions (A:B, FILL) still respected; probability after them.
- Part save/reload and power-cycle survival of bases (panel bases are
  DRAM-only in 0.1.0 — **expected gap**: bases do not survive reboot until
  a project/PERSONALIZE store is designed).
- Beside Play Modes and without Mute Modes (declared conflict).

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

Untested.

## OT UI capture evidence

Pending: FUNC+TRACK+LEVEL toast and LFO SETUP with PMTR=PROB.
