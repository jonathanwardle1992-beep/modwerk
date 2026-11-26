# SPOS peer LFO ratchet tip gates (MOP-275)

Tip-docs. Europe/London · 26 November 2026 (updated after mop271 dens USB).
Catalog already **PINNED**. **No** dens Proven invent; **no** ratchet
Proven invent; **no** Accept this tip.

Honest gate matrix after [mop268](usb-ui-shown-peeks-pass-mop268-2026-11-26.md)
latch **PASS**, [mop269](usb-dens-ab-reopen-open-mop269-2026-11-26.md) dens
Open (old fixture), [mop270](dens-ab-fixture-tip-mop270-2026-11-26.md)
asymmetric dens recipe tip, and
[mop271](usb-dens-asymmetric-open-mop271-2026-11-26.md) dens USB **Open →
latch-only** (verified empty ends; densA=B=C=0).

## Verdict

| Gate | Status |
| --- | --- |
| `sp_ui_shown` latch (mop268) | **PASS** (done) |
| Dens reopen mop269 (TRIG1+TRIG16 class) | **Open / null** (old fixture) |
| Dens fixture tip mop270 | **Landed** (asymmetric silent-end recipe) |
| Dens USB mop271 (mop270 recipe) | **Open → dens cannot isolate** (densNull A=B=C=0) |
| Latch-only ratchet fallback | **Stamped** (mop271) |
| Peer LFO ratchet / reverse / stage tip dig | **Landed** (mop278) under latch-only (not dens Proven) |
| Stock PLAYHEAD / `0x800065b5` | Still **marches** by design — not a PASS metric |
| dens Proven / ratchet Proven / Accept | **No** / **no** / **none** |

## Intended SPOS role (not claimed Proven)

SPOS is step-addressable (1–16 / path to 64) so peer LFOs can drive
**ratchet / reverse / stage** through the pattern under address mode.
TEMPO owns project BPM; TSPD owns track speed — SPOS tip does **not** own
tempo vs global. Peer TEMPO/TSPD → SPOS ratchet tip dig may proceed under
the latch-only gate below. This tip does **not** claim that ratchet
behaviour is proven.

## Gate matrix (honest)

| Prerequisite | Evidence | State | Unblocks? |
| --- | --- | --- | --- |
| UI remapper latch | mop267 tip + mop268 USB | **PASS** — STOPPED `sp_ui_shown[0]` 0 then 15 | Necessary |
| Toast / step-map | mop268 / mop269 / mop271 | **PASS** / reconfirmed | Same |
| Audible dens (old fixture) | mop258 / mop259 / mop269 | **Open / null** (5.5/s A=B=C) | **Does not** unblock — fixture class |
| Separable dens recipe | mop270 tip | **Landed** | Enabled dens USB |
| Dens USB (asymmetric) | mop271 | **Open / null** (0/0/0) + empty-end ok | dens gate **failed**; latch-only stamped |
| Latch-only fallback | mop271 stamp | **Stamped** | **Unblocks** tip dig (not dens Proven) |
| Peer LFO plan (TEMPO/TSPD → SPOS) | mop278 tip | Tip dig **landed** under latch-only | Do not invent ratchet Proven |

### What unblocks peer TEMPO/TSPD → SPOS ratchet tip dig

1. **Preferred (not met):** dens USB **PASS** on mop270 fixture — densB ≥
   3× densA and densB ≥ 3× densC after empty-end preflight. **Not
   claimed** — mop271 densNull.
2. **Fallback (met, mop271):** verified empty ends + dens still null →
   latch-only stamp (remapper Proven on latch/toast + arm/words; ratchet
   gates on latch/toast + peer LFO plan, not dens A/B). Peer tip dig may
   open under that stamp. Do **not** invent dens PASS. Do **not** claim
   ratchet proven from latch alone.

### Stock PLAYHEAD march (expected)

Stock `PLAYHEAD` / `0x800065b5` still advance under address mode by design.
Judge remapped UI via `sp_ui_shown` / toast (STOPPED stick). Judge audible
playhead via onset dens on `ev_audio_step` → `sp_map`, not LED/PLAYHEAD
peeks. Marching PLAYHEAD is **expected** and is **not** a dens or latch
fail.

## Tip leave

- mop271 dens USB done — Open / latch-only; Undo `[]`; ASK JON PC.
- dens may reopen only with a new separable audible fixture (not a dens
  PASS invent of mop271).
- No Accept. No catalog invent. No dens Proven invent. No ratchet Proven.

## Next

| When | Do |
| --- | --- |
| Peer LFO tip dig | **Landed** under latch-only — [`peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md`](peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md) |
| dens reopen | Only with a new separable audible fixture; do not invent PASS |
| Accept / catalog | Still separate owner auth |

## Cross links

- mop278 peer tip dig: [`peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md`](peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md)
- mop271 dens Open + latch-only: [`usb-dens-asymmetric-open-mop271-2026-11-26.md`](usb-dens-asymmetric-open-mop271-2026-11-26.md)
- mop270 fixture tip: [`dens-ab-fixture-tip-mop270-2026-11-26.md`](dens-ab-fixture-tip-mop270-2026-11-26.md)
- mop269 dens Open: [`usb-dens-ab-reopen-open-mop269-2026-11-26.md`](usb-dens-ab-reopen-open-mop269-2026-11-26.md)
- mop268 latch PASS: [`usb-ui-shown-peeks-pass-mop268-2026-11-26.md`](usb-ui-shown-peeks-pass-mop268-2026-11-26.md)
- Hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#spos-peer-lfo-ratchet-tip-gates-mop-275)
- Publishability hub after latch-only: [`publishability-gates-hub-mop284-2026-11-26.md`](publishability-gates-hub-mop284-2026-11-26.md)
