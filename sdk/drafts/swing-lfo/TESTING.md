# Swing LFO testing

### MOP-103 next audible fixture (pointer, tip-only)

Concrete Keep-safe Undo audible protocol for lever **#1 SWING**: preflight
peeks (`after_store`, `sw_swing_w`, `tr+0x52`, dirty), WAV A/B compare plan,
twin-trap / Screen Off notes. See
[`evidence/next-audible-fixture-mop103-2026-11-24.md`](evidence/next-audible-fixture-mop103-2026-11-24.md).
Links MOP-100 queue + MOP-84 catalog gate. **MOP-121** first Undo run:
alone package dial-maxed PMTR at **30** (not 33); words/track unmoved; WAV
captured but **not** claimable — `evidence/usb-audible-mop121-2026-11-24.md`.
**MOP-122** Undo probe (#94): alone dial-max **30** / count `0x1f`; coexist
MWMS dial-max **38**, PMTR **33** hit, peeks moved —
`evidence/usb-dial-mop122-2026-11-24.md`. Tip ABI/UI diagnosis (count 30+N;
resolve miss): `evidence/dial-max-diagnosis-mop122-2026-11-24.md`.
**MOP-124** Keep-safe Undo on coexist after Jon PC: dial-max **38**, PMTR
**33**, peeks moved (`tr+0x52` `0,3,16,29,30`) —
`evidence/usb-coexist-mop124-2026-11-24.md`. **MOP-125** coexist WAV A/B:
peeks pass + onset Δ **+2113** samples (audibleProven); peaks near-null —
`evidence/usb-audible-mop125-2026-11-24.md`. Next USB after Jon PC: queue
#2 TSPD tip [MOP-126](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-2-undo-trial-tspd-after-swing-peeks-mop-126).
No Accept / catalog force-list.

### MOP-100 audible USB queue (pointer)

Ordered Keep-safe Undo queue after MOP-96 store-wire tip: **SWING is lever
#1**. Shared note (twin trap + catalog gates):
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).
No twin / Accept / force-list in this tip pass.

### MOP-92 store-claim hygiene (docs-only, no twin)

Stale “wire private `0x4000d07a` / store deferred” tips corrected: base owns
the dest store; MOP-71 `sw_on_store` is the publish path. Audible half later
landed as mop125; catalog pin still **SHUT** (MOP-84 / MOP-137). No Accept /
catalog pin.

### MOP-140 catalog honesty (docs-only, no twin)

Short restatement: SWING is **USB-audibleProven** under coexist Keep-safe
Undo ([#97](https://github.com/jonathanwardle1992-beep/modwerk/pull/97) /
mop125), but catalog listing remains **SHUT** until publishability criteria
elsewhere are met — do not invent readiness; never force-list
`sdk/catalog.json`. Cross-link mop137 checklist:
[MOP-113](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#catalog-gate-checklist-mop-113).

### MOP-84 catalog gate (docs-only, no twin)

Byte publish (MOP-71) does **not** open `sdk/catalog.json`. Keep-safe Undo
coexist WAV is **audibleProven** (MOP-125 / mop125 — onset Δ +2113; peaks
near-null); catalog pin still **SHUT** pending `tests.qualification` +
owner review (MOP-137 / MOP-113 checklist; MOP-140 honesty restatement).
Twin without Screen Off softs `UP+NO` (MOP-76). See
`evidence/catalog-gate-mop84-2026-11-24.md`. **Forbidden** to force-list.

### MOP-71 peer after_store publish (docs note on 0.1.0-experimental)

Tip after #43: contribute ABI 2 wires `sw_on_store` as `after_store`. Keep-safe
Undo coexist on RAM `--dev` twin `5dc7059c…`: PMTR **33**, contribution words
moved, pattern track swing byte (`tr+0x52`) samples `0,2,6,16,20,30`; Undo →
`[]`. No Accept / catalog pin. Details: Project store
`internal/mop71-peer-after-store.md` / `evidence/usb-publish-mop71-2026-11-24.md`.

### MOP-69 behavioural words (docs note on 0.1.0-experimental)

Tip `44414405e` twin Undo: alone dial 30 ≠ record 33 (resolve miss). Coexist
hits PMTR **33** with live `wordsPtr` and moving LFO window, but
`sw_swing_w` stayed zero; track swing byte unchanged; store `@0x4000d07a`
still stock. No Accept / catalog pin. Details:
[evidence/usb-behavioural-mop69-2026-11-24.md](evidence/usb-behavioural-mop69-2026-11-24.md).

### MOP-67 tip-matched USB Undo (docs note on 0.1.0-experimental)

Private lea-free package `daf3bfbd…` / 696 B on tip `0cc6f0493`. RAM
`--dev` twin `b20f20f1…` (default chunk). Alone → PMTR index **30**
(planned **33**); count `1f`, beq nop, lea base; after+1 stays 30;
Undo → `[]`. No Accept. LCD at 30 matches mop63 peer glyph (not clear
`SWING`). Details:
[evidence/usb-undo-mop67-2026-11-23.md](evidence/usb-undo-mop67-2026-11-23.md).

### MOP-66 unit.full.s assemble (docs note on 0.1.0-experimental)

Archive `unit.full.s` (private dest-lea path) had the same illegal
immediate-to-indexed dirty marks; now `moveq` + Dn (with d1 save in
`.swing_lea`). Assembles `-mcpu=54455`/`5475`. Linked production unit
remains `unit.s`. No twin / catalog pin.

### MOP-65 ColdFire assemble (docs note on 0.1.0-experimental)

`sw_after_store` dirty mark: `moveq #1,%d1` then `move.b %d1,(%a0,%d0.l)`
(ColdFire rejects `move.b #1,(%a0,%d0.l)`). `m68k-*-as -mcpu=54455` and
`-mcpu=5475` assemble `unit.s` cleanly. Lea-free contribute unchanged. No
twin / catalog pin in this note.

### MOP-48 contribute port (docs note on 0.1.0-experimental)

USB packages declare `runtime.json` → contribute `ot_lfo_pmtr_dest`. Alone-sink
count / formatter / beq are removed from the manifest (base-owned). Dest lea
stays in the package (MOP-40 style). Source-only port; rebuild private package
on a host with Elekloader + OS before another twin trial. No catalog pin.

## Commands and exact revision

Draft source on branch `cursor/swing-lfo-module-9185`. No native OS file in
this environment, so stock guards, Docker compile, `ot_emu` and USB packages
have **not** been run.

```sh
# once a local 1.40C MAIN OS extraction exists:
python3 sdk/drafts/swing-lfo/fill_guards.py --os ~/.cache/modwerk-native/section_3_MAIN_OS.bin
# paste guards into manifest.py, then:
npm run module:doctor -- swing-lfo
npm run module:verify -- swing-lfo --os <your 1.40C update>
npm run modules:compat -- swing-lfo
```

`verify.py` only prints readiness notes; it is not a behavioural gate.

## Hardware and audio quality

Not run. Planned on one MKII (or MKI), **RAM trial with Undo**, no Keep
unless separately authorized:

- Eight tracks with different swing bases; LFO → SWING on one track at a
  time; isolation when editing another track’s SWING menu.
- LFO → SWING with TRI/SQR/RND, p-locks on DEP, scene A/B on DEP.
- Confirm Euclid (if installed) still follows the published track swing
  amount and masks; Play Modes remapped steps **not tested**.
- Part save/reload of PMTR=SWING assignments; power-cycle survival of swing
  amounts (stock pattern data) vs module dirty flags (DRAM-only).
- USB: `device_review` → `device_trial` → observe → `device_undo` (never Keep
  for this draft).

Cloud agent blocker: no original OS 1.40C in the checkout, so no guarded
detours, no browser/runtime package, no safe module trial image to load.
Device connectivity was probed separately; see evidence notes in the PR.

## Stock flows

Not run. Flows to compare with/without the module: TRACK TRIG EDIT → SWING /
SWING ALL, LFO SETUP PMTR list length, pattern change, SAVE/LOAD project,
Euclid pulse timing with swing.

Deliberate stock-flow change: LFO SETUP PMTR gains one destination (SWING).
Documented in the README; opt out by omitting the module.

## Performance

Not run. ColdFire template started at `evidence/performance.json`. Worst
case should be the redirected lea when PMTR=SWING plus a short publish of
one track after the dest store. Compare against stock under `cfmeter` /
`ot_emu`.

## Resources

Unmeasured. Authored estimate: one DRAM unit (code + 16 halfwords + 8 dirty
bytes), a few stock pokes/detours, no DSP memory.

## Hardware

Production SWING=33 path: **not re-trialed**. See
`evidence/usb-ram-trial-2026-11-22.md` for the temporary stub only.

## OT UI capture evidence

Pending: TRACK TRIG EDIT → SWING and LFO SETUP with PMTR=SWING.

## MOP-16 (22 Nov 2026)

- fill_guards OK; private USB package; RAM Undo ~10 s on base `6d23e888…`
  for a temporary pad_to=8 dest stub (count 32 / index 31).
- Production unit now uses SWING=33 / count ≥ 34; that tip needs a fresh
  USB trial before claiming production-index hardware evidence.


## MOP-22 / MOP-23 evidence (23 Nov 2026)

- Twin Undo of package `112c38adc752ae98…`: **OK** (8 s, no Accept). See `evidence/usb-undo-mop22-2026-11-23.md`.
- Audible / SETUP PMTR label: **still open** (no USB `rec`; twin Accept deferred to protect production Keep).
- Catalog / `sdk/octabam/modules/`: **not yet**.

## MOP-28 USB Undo (23 November 2026)

Host DESKTOP-JH92J0W. Twin `a7227df2…` Undo-only of private package `112c38adc752ae98…` (282 B). Slot running, rolled back, twin inventory `[]`. No Accept. Audible destination not observed. SETUP extended PMTR label not confirmed. Still draft-only.

## MOP-61 park (lea-free)

Package no longer detours `0x4000d042`; base `mw_lfo_pmtr_dest` owns it after #25. Source-only park — rebuild private `.mwrm` and `--dev` twin Undo on a tip-matched base that includes the lea claim **before** claiming SETUP labels or audible destination. No catalog pin; no Accept from cloud.

### MOP-68 coexist (docs note)

Tip-matched private package in MWMS whole-set with the other eight LFO drafts
on RAM `--dev` twin `b20f20f1…` (default chunk). Planned PMTR index
reachable under Undo (count `0x27`); alone still dial-max 30. No Accept /
catalog pin / elemod flash. See `docs/OCTATRACK_LFO_PMTR_EXTENSION.md`.
