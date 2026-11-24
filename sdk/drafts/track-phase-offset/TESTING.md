# Track Phase Offset testing

### MOP-154 USB audible coexist Undo (docs note on 0.1.0-experimental)

Keep tip24 → tip-matched coexist MWMS (mop74 PHAS **564 B**) → SETUP PMTR
**36**; peeks moved (fire Δ +119; biases −64..0; broadcastOk); WAV A/B
onset Δ **+707** samples → **audibleProven** (peaks near-null). Undo →
`[]`. **No Accept.** Evidence:
[`evidence/usb-audible-mop154-2026-11-24.md`](evidence/usb-audible-mop154-2026-11-24.md).
Next: queue #8 SPOS after Jon PC / Keep restore.

### MOP-109 next audible fixture (pointer, tip-only)

Concrete Keep-safe Undo audible protocol for lever **#7 PHAS**: preflight
peeks (`po_fire` / fire-time Detour `0x400a2e12`, `after_store` →
`po_on_store`, bias probes), WAV A/B compare plan, twin-trap / Screen Off
notes. See
[`evidence/next-audible-fixture-mop109-2026-11-24.md`](evidence/next-audible-fixture-mop109-2026-11-24.md).
Links MOP-100 queue + MOP-89 fixture + MOP-99 remapper relation + MOP-83
catalog gate. **No twin / Accept / force-list** in this tip; leaves other
audible-prep siblings alone.

### MOP-144 post-RST handoff (pointer, tip-only)

After RST Undo peeks/WAV + Undo `[]` + Jon PC, **next USB = #7 PHAS**
(this tip; coexist dest **36**). Hub handoff:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-rst-handoff-to-queue-7-phas-mop-144).
Executable trial remains MOP-132. **No twin / Accept / force-list**; no
invented audible claims.

### MOP-150 post-PHAS handoff (pointer, tip-only)

After PHAS Undo peeks/WAV + Undo `[]` + Jon PC, **next USB = #8 SPOS**
(MOP-133 tip; coexist dest **37**). Hub handoff:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-phas-handoff-to-queue-8-spos-mop-150).
**No twin / Accept / force-list**; no invented audible claims.

### MOP-132 queue #7 Undo trial (pointer, tip-only)

Executable Keep-safe Undo sheet for PHAS — after RST tip (#77 / mop108;
not an RST audibleProven claim). Prefer tip-matched **coexist MWMS** when
dial needs peers (alone dial-max 30 vs dest **36**; same ABI as SWING /
TSPD dial-max), mop109 peeks + fire-time Detour + two-track WAV plan.
Handoff [MOP-144](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-rst-handoff-to-queue-7-phas-mop-144);
trial hub:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-7-undo-trial-phas-after-rst-tip-mop-132).
**No twin / Accept / force-list** in this tip; leaves siblings alone.

### MOP-100 audible USB queue (pointer)

Ordered Keep-safe Undo queue after MOP-96: **PHAS is lever #7** (after field
after_store peers). Keep-safe protocol tip:
[MOP-109 fixture](evidence/next-audible-fixture-mop109-2026-11-24.md)
(elevates [MOP-89](evidence/next-audible-fixture-mop89-2026-11-24.md));
do **not** duplicate MOP-99 remapper tip (PHAS stays off `ev_audio_step`).
Shared note:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).
No twin / Accept / force-list in this tip pass.

### MOP-82 archive ColdFire assemble (docs note on 0.1.0-experimental)

Archive `unit.full.s` now assembles with `m68k-*-as -mcpu=54455`/`5475`
(dbra→subq/bpl, movem lea-frame, lsr.l, addi.l). Linked `unit.s` unchanged.
Cloud only — no USB twin. No catalog pin.

### MOP-99 vs `ev_audio_step` remapper path (docs-only, no twin)

After #68 / MOP-92 SPOS Play Modes design: PHAS does **not** register on the
base `ev_audio_step` remapper list. Remappers own `0x400a2d6a` (step choose);
PHAS keeps fire-time Detour `0x400a2e12` → `po_fire` and biases after the
chosen step is scheduled. Design note:
`evidence/audio-step-remapper-relation-mop99-2026-11-24.md`. Cross-links
MOP-92 evidence + MOP-89 after_store hygiene. Audible bias energy still
open (MOP-89 fixture). Tip-only — no USB twin / Accept / force-list.

### MOP-89 tip hygiene + next-audible plan (docs-only, no twin)

Stale `after_store NULL` claims in `manifest.py` / `verify.py` /
`octamod.module.json` corrected to match MOP-74 `po_on_store` broadcast.
Honest next USB fixture plan (preflight counters → two-track bias energy
compare; null delta allowed): `evidence/next-audible-fixture-mop89-2026-11-24.md`.
No twin / Accept / catalog pin. MOP-99 reaffirms that hygiene still holds.

### MOP-83 catalog gate (docs-only, no twin)

Bias/counter proof (MOP-74) does **not** open `sdk/catalog.json`. Audible PHAS
micro-timing still open. Next publish gate: Undo fixture where USB/MAIN energy
moves with bias — do not invent that delta (see MOP-109 Keep-safe protocol;
MOP-89 sketch). Twin without Screen Off softs UP+NO until Keep returns
(MOP-76). See `evidence/catalog-gate-mop83-2026-11-24.md`. **Forbidden** to
force-list.

### MOP-74 bias magnitude (docs note on 0.1.0-experimental)

Tip after #46: `po_on_store` broadcasts the LFO halfword across all eight
tracks; probe fields isolate bias magnitude under PLAY (unique −64..0,
`delta === bias_last`, broadcastOk). Keep-safe Undo twin: Project store
`internal/mop74-prob-or-phas.md`. No catalog pin.

### MOP-73 fire-time bias (docs note on 0.1.0-experimental)

Tip after #45: Detour `0x400a2e12` pad_to=10 → `po_fire` biases
`0x80001904[t]` after stock schedules fire time. Keep-safe Undo twin: see
Project store `internal/mop73-spos-phas.md`. No catalog pin.

### MOP-48 contribute port (docs note on 0.1.0-experimental)

USB packages declare `runtime.json` → contribute `ot_lfo_pmtr_dest`. Alone-sink
count / formatter / beq are removed from the manifest (base-owned). Dest lea
stays in the package (MOP-40 style). Source-only port; rebuild private package
on a host with Elekloader + OS before another twin trial. No catalog pin.

## Commands and exact revision

Source draft on branch `cursor/track-phase-offset-lfo-720d`. No native
image has been built in this environment (no original OS 1.40C
extraction). This cloud agent also saw **no USB Octatrack** (`lsusb`
empty), so RAM trial / Undo evidence could not be collected here despite
the unit being reported on elsewhere.

```sh
# When a local 1.40C MAIN OS is available:
python3 sdk/drafts/track-phase-offset/fill_guards.py --os ~/.cache/modwerk-native/section_3_MAIN_OS.bin
# paste guards into manifest.py, then:
npm run module:doctor -- track-phase-offset
npm run module:verify -- track-phase-offset --os <your 1.40C update>
npm run modules:compat -- track-phase-offset
```

`verify.py` only prints readiness notes; it is not a behavioural gate.

## Hardware and audio quality

Not run. Planned on one MKII (or MKI), RAM trial with Undo (no Keep
unless separately authorized):

- Eight tracks with different PHAS bases; isolation when editing one track.
- LFO → PHAS with TRI/SQR/HOLD, p-locks on DEP, scene A/B on DEP.
- Positive offset delays vs a reference track; negative advances.
- Interaction with swing, per-step micro-timing and Play Modes (without
  Trig Prob — declared conflict).
- Part save/reload and power-cycle survival of bases (panel bases are
  DRAM-only in 0.1.0 — **expected gap**).
- Confirm tick scale: ±1 audible step vs ±23 micro-timing-like units.

## Stock flows

Not run. Flows to compare with/without the module: LFO SETUP PMTR list
length, TRACK TRIG EDIT (micro-timing / swing), mute/solo, pattern
change, SAVE/LOAD project, PLAY/STOP restart alignment.

Deliberate stock-flow change: LFO SETUP PMTR gains one destination
(PHAS); FUNC+TRACK+A edits the base. Documented in the README; opt out by
omitting the module.

## Performance

Not run. ColdFire template started at `evidence/performance.json`. Worst
case should be one signed add per scheduled fire plus the redirected lea
per LFO frame when PMTR=PHAS. Compare against stock under `cfmeter` /
`ot_emu`.

## Resources

Unmeasured. Authored estimate: one DRAM unit (code + 16 halfwords + 8
base bytes + toast), a few stock pokes/detours, no DSP memory.

## Hardware

Untested in this environment (no device visible to the agent; no OS file
for a private package build).

## OT UI capture evidence

Pending: FUNC+TRACK+A toast and LFO SETUP with PMTR=PHAS.

## MOP-16 (22 Nov 2026)

- fill_guards OK; private USB package; RAM Undo 10 s on base `6d23e888…` (pad_to=8 dest stub at **index 31 / count 32**).
- **Production PHAS=36 / count 37** is now wired in source with the same pad_to=8 pattern; **not** re-trialled on USB in this environment (no device / no OS file here). Do not forge index-36 hardware evidence from the stub trial.


## MOP-22 / MOP-23 evidence (23 Nov 2026)

- Twin Undo of package `694f53e10902142a…`: **OK** (8 s, no Accept). See `evidence/usb-undo-mop22-2026-11-23.md`.
- Audible / SETUP PMTR label: **still open** (no USB `rec`; twin Accept deferred to protect production Keep).
- Catalog / `sdk/octabam/modules/`: **not yet**.

## MOP-28 USB Undo (23 November 2026)

Host DESKTOP-JH92J0W. Twin `a7227df2…` Undo-only of private package `694f53e10902142a…` (282 B). Slot running, rolled back, twin inventory `[]`. No Accept. Audible destination not observed. SETUP extended PMTR label not confirmed. Still draft-only.

## MOP-61 park (lea-free)

Package no longer detours `0x4000d042`; base `mw_lfo_pmtr_dest` owns it after #25. Source-only park — rebuild private `.mwrm` and `--dev` twin Undo on a tip-matched base that includes the lea claim **before** claiming SETUP labels or audible destination. No catalog pin; no Accept from cloud.

### MOP-68 coexist (docs note)

Tip-matched private package in MWMS whole-set with the other eight LFO drafts
on RAM `--dev` twin `b20f20f1…` (default chunk). Planned PMTR index
reachable under Undo (count `0x27`); alone still dial-max 30. No Accept /
catalog pin / elemod flash. See `docs/OCTATRACK_LFO_PMTR_EXTENSION.md`.
