# Seq Reset testing

### MOP-153 USB audible coexist Undo (docs note on 0.1.0-experimental)

Keep tip24 → tip-matched coexist MWMS → SETUP PMTR **31**; peeks moved
(high byte through THRESH; step saw 0); WAV A/B onset Δ **+571** samples →
**audibleProven** (peaks/edges near-null). Undo → `[]`. **No Accept.**
Evidence:
[`evidence/usb-audible-mop153-2026-11-24.md`](evidence/usb-audible-mop153-2026-11-24.md).
Next: queue #7 PHAS after Jon PC / Keep restore.

### MOP-108 next audible fixture (pointer, tip-only)

Concrete Keep-safe Undo audible protocol for lever **#6 RST**: preflight
peeks (`after_store` → `sr_on_store`, rising-edge / `sr_prev`, step clear
sites), WAV A/B compare plan, twin-trap / Screen Off notes. See
[`evidence/next-audible-fixture-mop108-2026-11-24.md`](evidence/next-audible-fixture-mop108-2026-11-24.md).
Links MOP-100 queue + MOP-84 catalog gate. **No twin / Accept / force-list**
in this tip; leaves TSPD / TLEN / TSTR siblings alone.

### MOP-149 post-TSTR handoff (pointer, tip-only)

After TSTR Undo peeks/WAV + Undo `[]` + Jon PC, **next USB = #6 RST**
(this tip; coexist dest **31**). Hub handoff:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-tstr-handoff-to-queue-6-rst-mop-149).
Executable trial remains MOP-131. **No twin / Accept / force-list**; no
invented audible claims.

### MOP-131 queue #6 Undo trial (pointer, tip-only)

Executable Keep-safe Undo sheet for RST — after TSTR in MOP-100 order.
Prefer tip-matched **coexist MWMS** when dial needs peers (alone dial-max
30 vs dest **31**; same ABI as SWING MOP-122 / #95/#96), mop108 peeks + WAV
plan. Handoff
[MOP-149](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-tstr-handoff-to-queue-6-rst-mop-149);
trial hub:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-6-undo-trial-rst-after-tstr-peeks-mop-131).
**After** this RST session (peeks/WAV + Undo `[]` + Jon PC): next USB is
#7 PHAS —
[MOP-144 handoff](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-rst-handoff-to-queue-7-phas-mop-144)
→ MOP-132 (coexist dest **36**). **No twin / Accept / force-list** in this
tip; leaves TSPD / SLIC / TLEN / TSTR / PHAS siblings alone.

### MOP-100 audible USB queue (pointer)

Ordered Keep-safe Undo queue after MOP-96: **RST is lever #6**. Shared note:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).
No twin / Accept / force-list in this tip pass.

### MOP-96 store-claim hygiene (docs-only, no twin)

Manifest docstring leftover “Deferred store… not wired” corrected to match
MOP-72 `sr_on_store` / base-owned `0x4000d07a`. Next gate remains audible RST
(MOP-84). No Accept / catalog pin.

### MOP-84 catalog gate (docs-only, no twin)

Rising-edge after_store (MOP-72) does **not** open `sdk/catalog.json`. Keep-safe
Undo coexist WAV is **audibleProven** (MOP-153 / mop153 — onset Δ +571;
peaks/edges near-null); catalog pin still **SHUT** (MOP-162 / MOP-113). Twin
without Screen Off softs UP+NO (MOP-76). See
`evidence/catalog-gate-mop84-2026-11-24.md`. **Forbidden** to force-list.

### MOP-72 after_store rising-edge (docs note on 0.1.0-experimental)

Tip after #44: contribute ABI 2 wires `sr_on_store` as `after_store`. Rising
edge on the high byte across THRESH clears that track's step/sub-step. Keep-safe
Undo twin evidence in Project store `mop72-remaining-after-store`. No Accept /
catalog pin / elemod flash. Audible RST still unverified.

### MOP-48 contribute port (docs note on 0.1.0-experimental)

USB packages declare `runtime.json` → contribute `ot_lfo_pmtr_dest`. Alone-sink
count / formatter / beq are removed from the manifest (base-owned). Dest lea
stays in the package (MOP-40 style). Source-only port; rebuild private package
on a host with Elekloader + OS before another twin trial. No catalog pin.

## Publish ceiling (2026-11-23)

Honest stop. **Do not** force-list into `sdk/catalog.json`, build public
packages, forge audible RST, or Keep without behavioural evidence.

| Gate | Status |
| --- | --- |
| Source draft (`unit.s`, docs) in `sdk/drafts/` | Done — PR #4 |
| Dest lea `pad_to=8` → `0x4000d04a` | Done (`9d8f37ea5`) |
| Private package + USB Undo (load-safe) | Done — `0667c69f…` 606 B Undo OK (`973b8734e`) |
| Retired package `25d68eb5…` (4-byte lea) | **Do not load** (reboots) |
| Store publish | **MOP-72** `after_store` → `sr_on_store` (do **not** private-detour `0x4000d07a` / `sr_lfo_store`) |
| Audible rising-edge RST / panel one-shot | **Not observed** |
| Catalog list / public packages / Keep | **Blocked** until audible RST (MOP-84) |

Cloud cannot advance past this line: no local 1.40C OS, no USB sock.

## Hardware

- First Undo (unsafe): `evidence/usb-ram-trial-2026-11-22.md`
- pad_to=8 re-verify: `evidence/usb-ram-trial-pad8-2026-11-23.md`

## Next (self-hosted)

1. Observe audible RST under Undo (rising-edge LFO → playhead restart); panel if `--dev` base available. Do **not** wire a private `sr_lfo_store` detour — contribute `sr_on_store` is the publish path (MOP-72/94).
2. Only then: promote to `sdk/octabam/modules/`, restore changelog, catalog list.

## MOP-22 / MOP-23 evidence (23 Nov 2026)

- Twin Undo of package `0667c69f7da74346…`: **OK** (8 s, no Accept). See `evidence/usb-undo-mop22-2026-11-23.md`.
- Audible / SETUP PMTR label: **still open** (no USB `rec`; twin Accept deferred to protect production Keep).
- Catalog / `sdk/octabam/modules/`: **not yet**.

## MOP-28 USB Undo (23 November 2026)

Host DESKTOP-JH92J0W. Twin `a7227df2…` Undo-only of private package `0667c69f7da74346…` (606 B). Slot running, rolled back, twin inventory `[]`. No Accept. Audible destination not observed. SETUP extended PMTR label not confirmed. Still draft-only.

## MOP-61 park (lea-free)

Package no longer detours `0x4000d042`; base `mw_lfo_pmtr_dest` owns it after #25. Source-only park — rebuild private `.mwrm` and `--dev` twin Undo on a tip-matched base that includes the lea claim **before** claiming SETUP labels or audible destination. No catalog pin; no Accept from cloud.

### MOP-68 coexist (docs note)

Tip-matched private package in MWMS whole-set with the other eight LFO drafts
on RAM `--dev` twin `b20f20f1…` (default chunk). Planned PMTR index
reachable under Undo (count `0x27`); alone still dial-max 30. No Accept /
catalog pin / elemod flash. See `docs/OCTATRACK_LFO_PMTR_EXTENSION.md`.
