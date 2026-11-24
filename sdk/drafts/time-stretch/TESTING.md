# Time Stretch testing

### MOP-147 USB audible coexist Undo (docs note on 0.1.0-experimental)

Keep tip24 → tip-matched coexist MWMS → SETUP PMTR **38**; peeks moved
(live SRC TSTR `0,1,2`); WAV A/B onset Δ **+1903** samples →
**audibleProven** (peaks/ZC near-null; stretch grain not separately
verified). Undo → `[]`. **No Accept.** Evidence:
[`evidence/usb-audible-mop147-2026-11-24.md`](evidence/usb-audible-mop147-2026-11-24.md).
Next: queue #6 RST after Jon PC / Keep restore.

### MOP-107 next audible fixture (pointer, tip-only)

Concrete Keep-safe Undo audible protocol for lever **#5 TSTR**: preflight
peeks (`after_store`, `xs_tstr_w`, live SRC SETUP TSTR / `0x80000834`, dirty),
WAV A/B compare plan, twin-trap / Screen Off notes. See
[`evidence/next-audible-fixture-mop107-2026-11-24.md`](evidence/next-audible-fixture-mop107-2026-11-24.md).
Links MOP-100 queue + MOP-84 catalog gate. **No twin / Accept / force-list**
in this tip; leaves mop104 TSPD, mop106 TLEN, and mop98 twin alone.

### MOP-146 post-TLEN handoff (pointer, tip-only)

After TLEN Undo peeks/WAV + Undo `[]` + Jon PC, **next USB = #5 TSTR**
(this tip; coexist dest **38**). Hub handoff:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-tlen-handoff-to-queue-5-tstr-mop-146).
Executable trial remains MOP-130. **No twin / Accept / force-list**; no
invented audible claims.

### MOP-149 post-TSTR handoff (pointer, tip-only)

**After** this TSTR session (peeks/WAV + Undo `[]` + Jon PC): next USB is
#6 RST —
[MOP-149 handoff](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-tstr-handoff-to-queue-6-rst-mop-149)
→ MOP-131 (coexist dest **31**). **No twin / Accept / force-list**; no
invented audible claims.

### MOP-130 queue #5 Undo trial (pointer, tip-only)

Executable Keep-safe Undo sheet for TSTR — after TLEN tip (#100 / MOP-129 /
mop106) once Keep is restored and prior queue levers through #4 are done.
Prefer tip-matched **coexist MWMS** when dial needs peers (alone dial-max
30 vs dest **38**; same ABI as SWING MOP-122 / TSPD MOP-126 / SLIC /
TLEN), mop107 peeks + WAV plan. Handoff
[MOP-146](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-tlen-handoff-to-queue-5-tstr-mop-146);
trial hub:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-5-undo-trial-tstr-after-tlen-tip-mop-130).
**After** this TSTR session: next USB is #6 RST —
[MOP-149](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-tstr-handoff-to-queue-6-rst-mop-149).
**No twin / Accept / force-list** in this tip.

### MOP-100 audible USB queue (pointer)

Ordered Keep-safe Undo queue after MOP-96: **TSTR is lever #5**. Shared note:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).
No twin / Accept / force-list in this tip pass.

### MOP-96 store-claim hygiene (docs-only, no twin)

Stale “fill/plan `0x4000d07a` → xs_after_store” / “until store sites guarded”
tips corrected: base owns the dest store; MOP-72 `xs_on_store` is the publish
path. Next gate remains audible TSTR (MOP-84). No Accept / catalog pin.

### MOP-82 archive ColdFire assemble (docs note on 0.1.0-experimental)

Archive `unit.full.s` now assembles with `m68k-*-as -mcpu=54455`/`5475`
(dbra→subq/bpl, movem lea-frame, lsr.l, immediate-to-indexed via moveq).
Linked `unit.s` unchanged. Cloud only — no USB twin. No catalog pin.

### MOP-84 catalog gate (docs-only, no twin)

TSTR mode-byte publish (MOP-72) does **not** open `sdk/catalog.json`. Keep-safe
Undo coexist WAV is **audibleProven** (MOP-147 / mop147 — onset Δ +1903;
peaks/ZC near-null); catalog pin still **SHUT** (MOP-162 / MOP-113). Twin
without Screen Off softs UP+NO (MOP-76). See
`evidence/catalog-gate-mop84-2026-11-24.md`. **Forbidden** to force-list.

### MOP-72 peer after_store publish (docs note on 0.1.0-experimental)

Tip after #44: contribute ABI 2 wires `xs_on_store` as `after_store`. Keep-safe
Undo twin evidence in Project store `mop72-remaining-after-store`. Live TSTR
mode byte publish proven; audible timestretch still open. No Accept / catalog
pin / elemod flash.

### MOP-48 contribute port (docs note on 0.1.0-experimental)

USB packages declare `runtime.json` → contribute `ot_lfo_pmtr_dest`. Alone-sink
count / formatter / beq are removed from the manifest (base-owned). Dest lea
stays in the package (MOP-40 style). Source-only port; rebuild private package
on a host with Elekloader + OS before another twin trial. No catalog pin.

## Commands and exact revision

Source draft on branch `cursor/time-stretch-lfo-b547`. No native image has been
built in this environment (no original OS 1.40C extraction). USB device
socket was not available from this cloud agent, so no RAM trial ran here.

```sh
# When a local 1.40C MAIN OS is available:
python3 sdk/drafts/time-stretch/fill_guards.py --os ~/.cache/modwerk-native/section_3_MAIN_OS.bin
# paste guards into manifest.py, then promote out of sdk/drafts/ with
# stock_guard hashes, packages and evidence before catalog listing:
# npm run module:doctor -- time-stretch
# npm run module:verify -- time-stretch --os <your 1.40C update>
```

`verify.py` only prints readiness notes; it is not a behavioural gate.

## Hardware and audio quality

Not run. Planned on one MKII when the unit lock is free (safe RAM trial,
Keep/Undo rollback, no unnecessary flash):

- Flex/Static sample; LFO → TSTR on one track must not move others.
- RND / SQR / HOLD waves, several MULT values, p-locks and scenes on DEP.
- SRC SETUP TSTR base edit while PMTR≠TSTR (sync) and while driven (overwrite).
- Modes OFF / AUTO / NORM / BEAT; confirm RPCH is not selected by the LFO map.
- Beside Beat Slicer / SNAP / Repitch if present (expected compose; verify).
- Part switch / pattern change while an LFO targets TSTR.
- USB install → self-test → Undo (no Keep unless explicitly requested).

## Stock flows

Not run. Flows to compare with/without the module: LFO SETUP PMTR list
length (expect +9 count when alone, indices 30–37 reserved), SRC SETUP
TSTR, PLAY/STOP, pattern change, SAVE/LOAD project, mute/solo.

Deliberate stock-flow change: LFO SETUP PMTR gains destination TSTR at
index 38 (and grows the count to 39 when this module owns the poke).
Documented in the README; opt out by omitting the module.

## Performance

Not run. Honest unmeasured ColdFire template is at `evidence/performance.json`.
Before listing: `npm run perf:audit -- template coldfire`, measure the PMTR=TSTR
lea redirect and live-byte publish under ot_emu / cfmeter, then
`npm run perf:audit -- check`.

## Resources

Unmeasured. Authored estimate: one DRAM unit (code + 16 halfwords + 8
dirty bytes + sink word), a few stock pokes/detours, no DSP memory.

## Hardware

Cloud runner has no OS/USB. MOP-16 self-hosted (22 Nov 2026): pad_to=8 stub
package `e9181201…` RAM-tried 10 s with **Undo** on base `6d23e888…` (not
`--dev`). Audible / panel / Keep not observed; no force-list. See
`evidence/usb-ram-trial-2026-11-22.md`.

## OT UI capture evidence

Pending: SRC SETUP → TSTR and LFO SETUP with PMTR=TSTR.

## MOP-16 (22 Nov 2026)
- fill_guards OK; private USB package; RAM Undo 10 s on base `6d23e888…` (pad_to=8 dest stub).

## MOP-22 / MOP-23 evidence (23 Nov 2026)

- Twin Undo of package `e8d00ee0479fd276…`: **OK** (8 s, no Accept). See `evidence/usb-undo-mop22-2026-11-23.md`.
- Audible / SETUP PMTR label: **still open** (no USB `rec`; twin Accept deferred to protect production Keep).
- Catalog / `sdk/octabam/modules/`: **not yet**.

## Production-index restore (MOP-23 code)

Linked `unit.s` / `manifest.py` now use the coordinator production PMTR index
(pad_to=8 dest stub). The temporary index-31 stub is `unit.evidence-stub.s`.
Full behaviour remains in `unit.full.s`.

Private package rebuild (self-hosted, with local 1.40C OS) is required before
claiming a new package digest matches this tip; twin Undo evidence for the
production-index digests is already recorded under `evidence/` (MOP-16/18/22).
Do not force-list.

## MOP-28 USB Undo (23 November 2026)

Host DESKTOP-JH92J0W. Twin `a7227df2…` Undo-only of private package `e8d00ee0479fd276…` (282 B). Slot running, rolled back, twin inventory `[]`. No Accept. Audible destination not observed. SETUP extended PMTR label not confirmed. Still draft-only.

## MOP-61 park (lea-free)

Package no longer detours `0x4000d042`; base `mw_lfo_pmtr_dest` owns it after #25. Source-only park — rebuild private `.mwrm` and `--dev` twin Undo on a tip-matched base that includes the lea claim **before** claiming SETUP labels or audible destination. No catalog pin; no Accept from cloud.

### MOP-68 coexist (docs note)

Tip-matched private package in MWMS whole-set with the other eight LFO drafts
on RAM `--dev` twin `b20f20f1…` (default chunk). Planned PMTR index
reachable under Undo (count `0x27`); alone still dial-max 30. No Accept /
catalog pin / elemod flash. See `docs/OCTATRACK_LFO_PMTR_EXTENSION.md`.
