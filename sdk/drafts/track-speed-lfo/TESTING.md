# Track Speed LFO testing

### MOP-104 next audible fixture (pointer, tip-only)

Concrete Keep-safe Undo audible protocol for lever **#2 TSPD**: preflight
peeks (`after_store` → `ts_on_store`, `ts_spd_w`, `tr+0x51`, dirty), WAV A/B
compare plan, twin-trap / Screen Off notes. See
[`evidence/next-audible-fixture-mop104-2026-11-24.md`](evidence/next-audible-fixture-mop104-2026-11-24.md).
Links MOP-100 queue + MOP-84 catalog gate. **No twin / Accept / force-list**
in this tip; leaves mop102 remapper and mop98 twin alone.

### MOP-126 queue #2 Undo trial (pointer, tip-only)

Executable Keep-safe Undo sheet for TSPD — **next USB after Jon PC** once
SWING #1 is audibleProven (#97 / mop125). Prefer tip-matched **coexist
MWMS** when dial needs peers (alone dial-max 30 vs dest **34**; same ABI
as SWING MOP-122 / #95/#96), mop104 peeks + WAV plan. Hub:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-2-undo-trial-tspd-after-swing-peeks-mop-126).
After TSPD Undo → PC, queue #3 SLIC tip
[MOP-128](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-3-undo-trial-slic-after-tspd-tip-mop-128).
**No twin / Accept / force-list** in this tip.

### MOP-127 coexist USB Undo (pointer)

Keep-safe Undo after Jon PC / mop126 tip: coexist dial-max **38**, PMTR
**34**, peeks moved (`tr+0x51` `0,1,2,3`), WAV onset Δ **+574** samples
(audibleProven; peaks/ZC near-null) —
`evidence/usb-audible-mop127-2026-11-24.md`. No Accept / catalog force-list.

### MOP-100 audible USB queue (pointer)

Ordered Keep-safe Undo queue after MOP-96: **TSPD is lever #2**. Shared note:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).
No twin / Accept / force-list in this tip pass.

### MOP-92 store-claim hygiene (docs-only, no twin)

Stale “wire `ts_lfo_store` / store deferred” tips corrected (MOP-92/93,
including `fill_guards.py`): base owns the
dest store; MOP-71 `ts_on_store` is the publish path. Audible half later
landed as mop127; catalog pin still **SHUT** (MOP-84 / MOP-137). No Accept /
catalog pin.

### MOP-140 catalog honesty (docs-only, no twin)

Short restatement: TSPD is **USB-audibleProven** under coexist Keep-safe
Undo ([#101](https://github.com/jonathanwardle1992-beep/modwerk/pull/101) /
mop127), but catalog listing remains **SHUT** until publishability criteria
elsewhere are met — do not invent readiness; never force-list
`sdk/catalog.json`. Cross-link mop137 checklist:
[MOP-113](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#catalog-gate-checklist-mop-113).

### MOP-84 catalog gate (docs-only, no twin)

Scale-byte publish (MOP-71) does **not** open `sdk/catalog.json`. Keep-safe
Undo coexist WAV is **audibleProven** (MOP-127 / mop127 — onset Δ +574;
rate colour weak); catalog pin still **SHUT** pending
`tests.qualification` + owner review (MOP-137 / MOP-113 checklist; MOP-140
honesty restatement). Twin without Screen Off softs `UP+NO` (MOP-76). See
`evidence/catalog-gate-mop84-2026-11-24.md`. **Forbidden** to force-list.

### MOP-71 peer after_store publish (docs note on 0.1.0-experimental)

Tip after #43: contribute ABI 2 wires `ts_on_store` as `after_store`. Keep-safe
Undo coexist on RAM `--dev` twin `5dc7059c…`: PMTR **34**, contribution words
moved, pattern track scale byte (`tr+0x51`) samples `0,1,2,3`; Undo → `[]`.
No Accept / catalog pin. Details: Project store
`internal/mop71-peer-after-store.md` / `evidence/usb-publish-mop71-2026-11-24.md`.

### MOP-69 behavioural words (docs note on 0.1.0-experimental)

Tip `44414405e` twin Undo: alone dial 30 ≠ record 34. Coexist hits PMTR
**34** with live `wordsPtr`, but `ts_spd_w` stayed zero; scale byte
unchanged; `ts_lfo_store` still deferred. No Accept / catalog pin. Details:
[evidence/usb-behavioural-mop69-2026-11-24.md](evidence/usb-behavioural-mop69-2026-11-24.md).

### MOP-67 tip-matched USB Undo (docs note on 0.1.0-experimental)

Private lea-free package `d0999f63…` / 696 B on tip `0cc6f0493`. RAM
`--dev` twin `b20f20f1…` (default chunk). Alone → PMTR index **30**
(planned **34**); count `1f`, beq nop, lea base; after+1 stays 30;
Undo → `[]`. No Accept. LCD at 30 matches mop63 peer glyph (not clear
`TSPD`). Details:
[evidence/usb-undo-mop67-2026-11-23.md](evidence/usb-undo-mop67-2026-11-23.md).

### MOP-65 ColdFire assemble (docs note on 0.1.0-experimental)

`ts_lfo_store` dirty mark: `moveq #1,%d1` then `move.b %d1,(%a0,%d0.l)`
(ColdFire rejects `move.b #1,(%a0,%d0.l)`). `m68k-*-as -mcpu=54455` and
`-mcpu=5475` assemble `unit.s` cleanly. Lea-free contribute unchanged. No
twin / catalog pin in this note.

### MOP-48 contribute port (docs note on 0.1.0-experimental)

USB packages declare `runtime.json` → contribute `ot_lfo_pmtr_dest`. Alone-sink
count / formatter / beq are removed from the manifest (base-owned). Dest lea
stays in the package (MOP-40 style). Source-only port; rebuild private package
on a host with Elekloader + OS before another twin trial. No catalog pin.

## Commands and exact revision

Draft on branch `cursor/track-speed-lfo-fc33`. Linked `unit.s` is the
**production TSPD=34** ColdFire unit (`pad_to=8` dest + formatter).
`unit.stub.s` is the MOP-16 USB Undo evidence stub (temporary index 31).

```sh
python3 sdk/drafts/track-speed-lfo/fill_guards.py --os ~/.cache/modwerk-native/section_3_MAIN_OS.bin
# (do not paste a private 0x4000d07a detour — base owns store; MOP-71 after_store)
npm run module:doctor -- track-speed-lfo
npm run module:verify -- track-speed-lfo --os <your 1.40C update>
npm run modules:compat -- track-speed-lfo
```

`verify.py` only prints readiness notes; it is not a behavioural gate.

## Hardware and audio quality

### Reported — MOP-16 stub (22 Nov 2026)

Self-hosted USB RAM trial of the **index-31** pad_to=8 stub on base
`6d23e888…` (not `--dev`). Private package 282 B `3a83ba0a…`. 10 s trial;
**Undo/rollback**. No Keep. Audible / panel not observed. Details:
[evidence/usb-ram-trial-2026-11-22.md](evidence/usb-ram-trial-2026-11-22.md).

### Pending — production TSPD=34

- Tip-matched private package rebuild when the twin host changes (publish
  already via `ts_on_store`; do not private-detour the store).
- Eight tracks with different SCALE bases in PER TRACK mode; isolation when
  modulating one track via PMTR=TSPD.
- LFO → TSPD with TRI/SQR/RND, p-locks on DEP, scene A/B on DEP — audible
  energy compare (null delta allowed).
- NORMAL vs PER TRACK; Part save/reload.
- Beside Euclid (contribute after_store publish, not Euclid’s frame site).

## Stock flows

Pending on store publish. Compare with/without: SCALE page, LFO SETUP PMTR
list (+5 slots alone: holes 30..33, **TSPD** at 34), pattern change,
SAVE/LOAD project.

## Performance

Not run. ColdFire template at `evidence/performance.json`.

## Resources

Unmeasured. Authored estimate: one DRAM unit (code + 16 halfwords + 8 dirty
bytes + 2-byte sink), a few stock pokes/detours, no DSP memory.

## OT UI capture evidence

Pending: SCALE page (PER TRACK) and LFO SETUP with PMTR=TSPD.

## MOP-22 / MOP-23 evidence (23 Nov 2026)

- Twin Undo of package `aa45990bcdda8364…`: **OK** (8 s, no Accept). See `evidence/usb-undo-mop22-2026-11-23.md`.
- Audible / SETUP PMTR label: **still open** (no USB `rec`; twin Accept deferred to protect production Keep).
- Catalog / `sdk/octabam/modules/`: **not yet**.

## MOP-28 USB Undo (23 November 2026)

Host DESKTOP-JH92J0W. Twin `a7227df2…` Undo-only of private package `aa45990bcdda8364…` (282 B). Slot running, rolled back, twin inventory `[]`. No Accept. Audible destination not observed. SETUP extended PMTR label not confirmed. Still draft-only.

## MOP-61 park (lea-free)

Package no longer detours `0x4000d042`; base `mw_lfo_pmtr_dest` owns it after #25. Source-only park — rebuild private `.mwrm` and `--dev` twin Undo on a tip-matched base that includes the lea claim **before** claiming SETUP labels or audible destination. No catalog pin; no Accept from cloud.

### MOP-68 coexist (docs note)

Tip-matched private package in MWMS whole-set with the other eight LFO drafts
on RAM `--dev` twin `b20f20f1…` (default chunk). Planned PMTR index
reachable under Undo (count `0x27`); alone still dial-max 30. No Accept /
catalog pin / elemod flash. See `docs/OCTATRACK_LFO_PMTR_EXTENSION.md`.
