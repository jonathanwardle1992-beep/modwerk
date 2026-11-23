# Track Speed LFO testing

## Commands and exact revision

Source draft on branch `cursor/track-speed-lfo-fc33`. No native image has been
built in this environment (no original OS 1.40C extraction).

```sh
# When a local 1.40C MAIN OS is available:
python3 sdk/drafts/track-speed-lfo/fill_guards.py --os ~/.cache/modwerk-native/section_3_MAIN_OS.bin
# paste guards into manifest.py, then:
npm run module:doctor -- track-speed-lfo
npm run module:verify -- track-speed-lfo --os <your 1.40C update>
npm run modules:compat -- track-speed-lfo
```

`verify.py` only prints readiness notes; it is not a behavioural gate.

## Hardware and audio quality

Not run. Planned on one MKII (or MKI), only when the Octatrack unit lock is
free and a RAM trial is safe (self-test / Undo; no Keep unless requested):

- Eight tracks with different SCALE bases in PER TRACK mode; isolation when
  modulating one track.
- LFO → TSPD with TRI/SQR/RND, p-locks on DEP, scene A/B on DEP.
- NORMAL vs PER TRACK: confirm NORMAL still follows pattern scale until
  switched (documented 0.1.0 limit).
- Part save/reload: published scale bytes are pattern bytes (stock
  persistence); shadow words are DRAM-only.
- Beside Euclid (shared post-LFO site preference: dest-store hook, not
  Euclid’s frame site).

## Stock flows

Not run. Flows to compare with/without the module: SCALE page, LFO SETUP
PMTR list length (expects +5 slots when alone: holes 30..33, TSPD at 34),
pattern change, SAVE/LOAD project.

Deliberate stock-flow change: LFO SETUP PMTR gains destinations through
count growth. Documented above; opt out by omitting the module.

## Performance

Not run. ColdFire template started at `evidence/performance.json`. Worst
case should be the redirected lea per LFO frame when PMTR=TSPD plus a short
map/publish. Compare against stock under `cfmeter` / `ot_emu`.

## Resources

Unmeasured. Authored estimate: one DRAM unit (code + 16 halfwords + 8 dirty
bytes + 2-byte sink), a few stock pokes/detours, no DSP memory.

## Hardware

Untested. Unit lock held by Trig Prob self-hosted trial at draft time
(`/opt/cursor/artifacts/octatrack-unit-lock.json`); this cloud worker has no
USB path (`/tmp/modwerk-ot.sock` absent).

## OT UI capture evidence

Pending: SCALE page (PER TRACK) and LFO SETUP with PMTR=TSPD.

## MOP-16 (22 Nov 2026)
- fill_guards OK; private USB package; RAM Undo 10 s on base `6d23e888�` (pad_to=8 dest stub).

