# Track Len testing

### MOP-106 next audible fixture (pointer, tip-only)

Concrete Keep-safe Undo audible protocol for lever **#4 TLEN**: preflight
peeks (`after_store`, `tl_len_w`, `tr+0x50`, dirty), WAV A/B compare plan,
twin-trap / Screen Off notes. See
[`evidence/next-audible-fixture-mop106-2026-11-24.md`](evidence/next-audible-fixture-mop106-2026-11-24.md).
Links MOP-100 queue + MOP-84 catalog gate. **No twin / Accept / force-list**
in this tip; leaves mop104 TSPD and mop98 twin alone.

### MOP-142 post-SLIC handoff (pointer, tip-only)

After SLIC Undo peeks/WAV + Undo `[]` + Jon PC, **next USB = #4 TLEN**
(this tip; coexist dest **35**). Hub handoff:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-slic-handoff-to-queue-4-tlen-mop-142).
Executable trial remains MOP-129. **No twin / Accept / force-list**; no
invented audible claims.

### MOP-146 post-TLEN handoff (pointer, tip-only)

**After** this TLEN session (peeks/WAV + Undo `[]` + Jon PC): next USB is
#5 TSTR —
[MOP-146 handoff](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-tlen-handoff-to-queue-5-tstr-mop-146)
→ MOP-130 (coexist dest **38**). **No twin / Accept / force-list**; no
invented audible claims.

### MOP-129 queue #4 Undo trial (pointer, tip-only)

Executable Keep-safe Undo sheet for TLEN — **next USB after SLIC #3**
peeks (mop105; leave SLIC sibling tip alone). Prefer tip-matched
**coexist MWMS** when dial needs peers (alone dial-max 30 vs dest **35**;
same ABI as SWING MOP-122 / TSPD MOP-126 / #95/#96), mop106 peeks + WAV
plan. Handoff [MOP-142](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-slic-handoff-to-queue-4-tlen-mop-142);
trial hub:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-4-undo-trial-tlen-after-slic-peeks-mop-129).
**After** this TLEN session: next USB is #5 TSTR —
[MOP-146](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-tlen-handoff-to-queue-5-tstr-mop-146).
**No twin / Accept / force-list** in this tip.

### MOP-145 coexist USB Undo (pointer)

Keep-safe Undo after Jon PC / mop129: coexist dial-max **38**, PMTR **35**,
peeks moved (`tr+0x50` `1,3,10,16,23,30,33`), WAV onset Δ **+526** samples
(audibleProven; peaks near-null) —
`evidence/usb-audible-mop145-2026-11-24.md`. No Accept / catalog force-list.

### MOP-100 audible USB queue (pointer)

Ordered Keep-safe Undo queue after MOP-96: **TLEN is lever #4**. Shared note:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).
No twin / Accept / force-list in this tip pass.

### MOP-96 store-claim hygiene (docs-only, no twin)

Stale “provisional → tl_lfo_store fill” / “until store sites guarded” tips
corrected: base owns the dest store; MOP-72 `tl_on_store` is the publish path.
Next gate remains audible TLEN (MOP-84). No Accept / catalog pin.

### MOP-82 archive ColdFire assemble (docs note on 0.1.0-experimental)

Archive `unit.full.s` now assembles with `m68k-*-as -mcpu=54455`/`5475`
(dbra→subq/bpl, movem lea-frame, lsr.l, addi.l, immediate-to-indexed via
moveq, `PAT_LENGTH`/`PAT_SCALE_MODE` via `adda.l` for >±32K An
displacement). Linked `unit.s` unchanged. Cloud only — no USB twin. No
catalog pin.

### MOP-84 catalog gate (docs-only, no twin)

Length-byte publish (MOP-72) does **not** open `sdk/catalog.json`. Keep-safe
Undo coexist WAV is **audibleProven** (MOP-145 / mop145 — onset Δ +526;
peaks near-null); catalog pin still **SHUT** (MOP-152 / MOP-113). Twin
without Screen Off softs UP+NO (MOP-76). See
`evidence/catalog-gate-mop84-2026-11-24.md`. **Forbidden** to force-list.

### MOP-72 peer after_store publish (docs note on 0.1.0-experimental)

Tip after #44: contribute ABI 2 wires `tl_on_store` as `after_store`. Keep-safe
Undo twin evidence in Project store `mop72-remaining-after-store`. Live track
length byte (`tr+0x50`) publish proven; NORMAL scale-mode shared length and
panel enable/restore still in `unit.full.s`. No Accept / catalog pin / elemod
flash.

### MOP-48 contribute port (docs note on 0.1.0-experimental)

USB packages declare `runtime.json` → contribute `ot_lfo_pmtr_dest`. Alone-sink
count / formatter / beq are removed from the manifest (base-owned). Dest lea
stays in the package (MOP-40 style). Source-only port; rebuild private package
on a host with Elekloader + OS before another twin trial. No catalog pin.

## Commands and exact revision

Source draft on branch `cursor/track-len-lfo-b547`. No native image has been
built in this environment (no original OS 1.40C extraction).

```sh
# When a local 1.40C MAIN OS is available:
python3 sdk/drafts/track-len/fill_guards.py --os ~/.cache/modwerk-native/section_3_MAIN_OS.bin
# paste guards into manifest.py, then promote out of sdk/drafts/ with
# stock_guard hashes, packages and evidence before catalog listing:
# npm run module:doctor -- track-len
# npm run module:verify -- track-len --os <your 1.40C update>
```

`verify.py` only prints readiness notes; it is not a behavioural gate.

## Hardware and audio quality

Not run. Planned on one MKII (or MKI), only when the unit lock is free and a
USB/RAM-trial path is available:

- PER TRACK: eight tracks with different TLEN bases; isolation when editing one.
- NORMAL: confirm TLEN writes shared pattern length.
- LFO → TLEN with RND/SQR/HOLD, p-locks on DEP, scene A/B on DEP.
- FUNC+TRACK+NO restores the saved length.
- Part save/reload and power-cycle (DRAM-only enable/words in 0.1.0 —
  **expected gap**: do not survive reboot until a project store is designed).
- Undo after USB trial; no Keep unless requested.

## Stock flows

Not run. Flows to compare with/without the module: SCALE edit, LFO SETUP
PMTR list length, pattern change, SAVE/LOAD project.

Deliberate stock-flow change: LFO SETUP PMTR gains one destination (TLEN
at index 35) and the count is poked 30 → 36 when this module alone is
installed. Documented; opt out by omitting the module.

## Performance

Not run. Honest unmeasured ColdFire template is at `evidence/performance.json`.
Before listing: `npm run perf:audit -- template coldfire`, measure the PMTR=TLEN
lea redirect and pattern write under ot_emu / cfmeter, then
`npm run perf:audit -- check`.

## Resources

Unmeasured. Authored estimate: one DRAM unit (code + 16 halfwords + 8 enable
bytes + 8 saved lengths + toast), a few stock pokes/detours, no DSP memory.

## Hardware

Cloud runner has no OS/USB. MOP-16 self-hosted (22 Nov 2026): pad_to=8 stub
package `5bb5352f…` RAM-tried 10 s with **Undo** on base `6d23e888…` (not
`--dev`). Audible / panel / Keep not observed; no force-list. See
`evidence/usb-ram-trial-2026-11-22.md`.

## OT UI capture evidence

Pending: FUNC+TRACK+LEVEL toast and LFO SETUP with PMTR=TLEN.

## MOP-16 (22 Nov 2026)
- fill_guards OK; private USB package; RAM Undo 10 s on base `6d23e888…` (pad_to=8 dest stub).

## MOP-22 / MOP-23 evidence (23 Nov 2026)

- Twin Undo of package `0b625b535ec50884…`: **OK** (8 s, no Accept). See `evidence/usb-undo-mop22-2026-11-23.md`.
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

Host DESKTOP-JH92J0W. Twin `a7227df2…` Undo-only of private package `0b625b535ec50884…` (282 B). Slot running, rolled back, twin inventory `[]`. No Accept. Audible destination not observed. SETUP extended PMTR label not confirmed. Still draft-only.

## MOP-61 park (lea-free)

Package no longer detours `0x4000d042`; base `mw_lfo_pmtr_dest` owns it after #25. Source-only park — rebuild private `.mwrm` and `--dev` twin Undo on a tip-matched base that includes the lea claim **before** claiming SETUP labels or audible destination. No catalog pin; no Accept from cloud.

### MOP-68 coexist (docs note)

Tip-matched private package in MWMS whole-set with the other eight LFO drafts
on RAM `--dev` twin `b20f20f1…` (default chunk). Planned PMTR index
reachable under Undo (count `0x27`); alone still dial-max 30. No Accept /
catalog pin / elemod flash. See `docs/OCTATRACK_LFO_PMTR_EXTENSION.md`.
