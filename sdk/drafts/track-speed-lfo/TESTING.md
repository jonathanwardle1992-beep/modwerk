# Track Speed LFO testing

## Commands and exact revision

Draft on branch `cursor/track-speed-lfo-fc33`. Linked `unit.s` is the
USB-load evidence stub (`pad_to=8`, temporary PMTR 31). Full production
draft (TSPD 34) is `unit.full.s`.

```sh
# When a local 1.40C MAIN OS is available:
python3 sdk/drafts/track-speed-lfo/fill_guards.py --os ~/.cache/modwerk-native/section_3_MAIN_OS.bin
# paste guards into manifest.py, then (after promoting unit.full.s):
npm run module:doctor -- track-speed-lfo
npm run module:verify -- track-speed-lfo --os <your 1.40C update>
npm run modules:compat -- track-speed-lfo
```

`verify.py` only prints readiness notes; it is not a behavioural gate.

## Hardware and audio quality

### Reported — MOP-16 (22 Nov 2026)

Self-hosted USB RAM trial of the pad_to=8 dest stub on base `6d23e888…`
(not `--dev`). Private package 282 B `3a83ba0a…`. 10 s trial; DIAG running;
**Undo/rollback**. No Keep. Audible / panel / Keep not observed. Details:
[evidence/usb-ram-trial-2026-11-22.md](evidence/usb-ram-trial-2026-11-22.md).

### Still pending (production TSPD=34)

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

Pending on the production index. Flows to compare with/without the module:
SCALE page, LFO SETUP PMTR list length (expects +5 slots when alone: holes
30..33, TSPD at 34), pattern change, SAVE/LOAD project.

Deliberate stock-flow change: LFO SETUP PMTR gains destinations through
count growth. Documented above; opt out by omitting the module.

## Performance

Not run. ColdFire template started at `evidence/performance.json`. Worst
case should be the redirected lea per LFO frame when PMTR=TSPD plus a short
map/publish. Compare against stock under `cfmeter` / `ot_emu`.

## Resources

Unmeasured. Authored estimate: one DRAM unit (code + 16 halfwords + 8 dirty
bytes + 2-byte sink), a few stock pokes/detours, no DSP memory.

## OT UI capture evidence

Pending: SCALE page (PER TRACK) and LFO SETUP with PMTR=TSPD.
