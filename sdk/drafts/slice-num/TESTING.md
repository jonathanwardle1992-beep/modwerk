# Slice Num testing

### MOP-105 next audible fixture (pointer, tip-only)

Concrete Keep-safe Undo audible protocol for lever **#3 SLIC**: preflight
peeks (`after_store`, `sn_slic_w`, live SRC SETUP SLIC / `0x80000831`, dirty),
WAV A/B compare plan, twin-trap / Screen Off notes. See
[`evidence/next-audible-fixture-mop105-2026-11-24.md`](evidence/next-audible-fixture-mop105-2026-11-24.md).
Links MOP-100 queue + MOP-84 catalog gate. **No twin / Accept / force-list**
in this tip; leaves mop102 remapper, mop98 twin, and mop104 TSPD alone.

### MOP-141 SLIC coexist peeks cheat (pointer, tip-only)

One-page Keep-safe Undo **peeks** cheat for queue #3 SLIC under coexist
MWMS (dest **32**) — mop117-style; USB operator path after Jon PC
unmistakable. Hub:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-3-slic-coexist-peeks-cheat-mop-141).
Points at mop105 peeks + MOP-117 #3; continues to MOP-128 for WAV. **No
twin / Accept / force-list** in this tip; leave siblings alone.

### MOP-135 coexist USB Undo (pointer)

Keep-safe Undo after Jon PC / mop141+mop128: coexist dial-max **38**,
PMTR **32**, peeks moved (live `0x80000831` samples in 0..63), WAV onset
Δ **+860** samples (audibleProven; peaks near-null) —
`evidence/usb-audible-mop135-2026-11-24.md`. Use mop72 tip-matched
`slice-num` **452 B** (268 B stub misses dest). No Accept / catalog
force-list.

### MOP-128 queue #3 Undo trial (pointer, tip-only)

Executable Keep-safe Undo sheet for SLIC — **next USB after the TSPD
session** once SWING #1 is audibleProven (#97) and the TSPD tip landed
(#98 / MOP-126). Prefer tip-matched **coexist MWMS** when dial needs peers
(alone dial-max 30 vs dest **32**; same ABI as SWING MOP-122 / #95/#96),
mop105 peeks + WAV plan. Start peeks from MOP-141; full trial hub:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-3-undo-trial-slic-after-tspd-tip-mop-128).
**After** this SLIC session (peeks/WAV + Undo `[]` + Jon PC): next USB is
#4 TLEN —
[MOP-142 handoff](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-slic-handoff-to-queue-4-tlen-mop-142)
→ MOP-129 (coexist dest **35**). **No twin / Accept / force-list** in this
tip.

### MOP-100 audible USB queue (pointer)

Ordered Keep-safe Undo queue after MOP-96: **SLIC is lever #3**. Shared note:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).
No twin / Accept / force-list in this tip pass.

### MOP-96 store-claim hygiene (docs-only, no twin)

Stale “fill/plan `0x4000d07a` → sn_after_store” / “until store sites guarded”
tips corrected: base owns the dest store; MOP-72 `sn_on_store` is the publish
path. Next gate remains audible SLIC (MOP-84). No Accept / catalog pin.

### MOP-82 archive ColdFire assemble (docs note on 0.1.0-experimental)

Archive `unit.full.s` now assembles with `m68k-*-as -mcpu=54455`/`5475`
(dbra→subq/bpl, movem lea-frame, lsr.l, immediate-to-indexed via moveq).
Linked `unit.s` unchanged. Cloud only — no USB twin. No catalog pin.

### MOP-84 catalog gate (docs-only, no twin)

Live SLIC publish (MOP-72) does **not** open `sdk/catalog.json`. Keep-safe
Undo coexist WAV is **audibleProven** (MOP-135 / mop135 — onset Δ +860;
peaks near-null); catalog pin still **SHUT** (MOP-162 / MOP-113). Twin
without Screen Off softs UP+NO (MOP-76). See
`evidence/catalog-gate-mop84-2026-11-24.md`. **Forbidden** to force-list.

### MOP-72 peer after_store publish (docs note on 0.1.0-experimental)

Tip after #44: contribute ABI 2 wires `sn_on_store` as `after_store`. Keep-safe
Undo twin evidence in Project store `mop72-remaining-after-store`. Live SLIC
byte publish proven; audible slice addressing still open. No Accept / catalog
pin / elemod flash.

### MOP-48 contribute port (docs note on 0.1.0-experimental)

USB packages declare `runtime.json` → contribute `ot_lfo_pmtr_dest`. Alone-sink
count / formatter / beq are removed from the manifest (base-owned). Dest lea
stays in the package (MOP-40 style). Source-only port; rebuild private package
on a host with Elekloader + OS before another twin trial. No catalog pin.

## Commands and exact revision

Source draft on branch `cursor/slice-num-lfo-7721`, parked under
`sdk/drafts/slice-num/`. Linked `unit.s` is the production SLIC=32 pad_to=8 dest stub; full
publish logic remains in `unit.full.s` (index-31 stub archived as
`unit.evidence-stub.s`). Evidence tip: `3a0efa8ba` (USB RAM trial note below).

```sh
# When a local 1.40C MAIN OS is available (already run on MOP-16 host):
python3 sdk/drafts/slice-num/fill_guards.py --os ~/.cache/modwerk-native/section_3_MAIN_OS.bin
# Guards are wired in manifest.py for the pad_to=8 stub.
# Do not promote to sdk/octabam/modules/ or catalog-list until audible SLIC is proven.
```

`verify.py` only prints readiness notes; it is not a behavioural gate.

## Hardware and audio quality

### Done (MOP-16, 22 Nov 2026)

- Host: DESKTOP-JH92J0W · OS 1.40C `164f3122…` · base `6d23e888…` (not `--dev`)
- Private package 282 B SHA-256 `826d3e57e1866a5cc4f776c20002bea359e71f9cc97a922f9938852297279a96`
- `npm run device -- try …/slice-num.mwrm --seconds 10` → DIAG running → **Undo/rollback** OK
- See `evidence/usb-ram-trial-2026-11-22.md`

### Not observed / still required before publication

- Catalog pin / `tests.qualification` (audible half landed: mop135; pin still SHUT)
- Panel labels / `--dev` keys/screen (base without `--dev` for this pass)
- Keep
- ot_emu behavioural pass
- Full `unit.full.s` (index 32 + publish) on hardware after base PMTR table

Planned when the unit lock is free (safe RAM trial, Keep/Undo, no unnecessary flash):

- Sliced Flex/Static sample; LFO → SLIC on one track must not move others.
- RND / SQR / HOLD waves, several MULT values, p-locks and scenes on DEP.
- SRC SETUP SLIC base edit while PMTR≠SLIC (sync) and while driven (overwrite).
- Beside Beat Slicer / SNAP if present (expected compose; verify).
- Part switch / pattern change while an LFO targets SLIC.

## Stock flows

Not run for the full draft. Stub trial only exercised USB load + Undo.

Deliberate stock-flow change (production draft): LFO SETUP PMTR gains
destination SLIC at index 32 (and grows the count to 33 when this module
owns the poke). The archived evidence stub used count → 32 / own index 31 with 30 sunk.
Documented in the README; opt out by omitting the module.

## Performance

Not run. ColdFire template started at `evidence/performance.json`. Worst
case should be the redirected lea per LFO frame when PMTR=SLIC plus a short
publish after those stores. Compare against stock under `cfmeter` /
`ot_emu`.

## Resources

Unmeasured. Authored estimate: one DRAM unit (code + per-track halfwords /
dirty bytes), a few stock pokes/detours, no DSP memory. Stub package size
282 B (private).

## OT UI capture evidence

Pending: SRC SETUP → SLIC and LFO SETUP with PMTR=SLIC.

## MOP-22 / MOP-23 evidence (23 Nov 2026)

- Twin Undo of package `4aba505cdf7a47f8…`: **OK** (8 s, no Accept). See `evidence/usb-undo-mop22-2026-11-23.md`.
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

Host DESKTOP-JH92J0W. Twin `a7227df2…` Undo-only of private package `4aba505cdf7a47f8…` (282 B). Slot running, rolled back, twin inventory `[]`. No Accept. Audible destination not observed. SETUP extended PMTR label not confirmed. Still draft-only.

## MOP-61 park (lea-free)

Package no longer detours `0x4000d042`; base `mw_lfo_pmtr_dest` owns it after #25. Source-only park — rebuild private `.mwrm` and `--dev` twin Undo on a tip-matched base that includes the lea claim **before** claiming SETUP labels or audible destination. No catalog pin; no Accept from cloud.

### MOP-68 coexist (docs note)

Tip-matched private package in MWMS whole-set with the other eight LFO drafts
on RAM `--dev` twin `b20f20f1…` (default chunk). Planned PMTR index
reachable under Undo (count `0x27`); alone still dial-max 30. No Accept /
catalog pin / elemod flash. See `docs/OCTATRACK_LFO_PMTR_EXTENSION.md`.
