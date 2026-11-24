# Track Phase Offset changelog

Draft notes only. Community `src/community/module-changelogs/` entries are
added when the module is catalog-listed.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-162)

- Tip-docs honesty: USB-audibleProven under coexist Keep-safe Undo (#126 /
  mop154), but catalog listing remains **SHUT** until publishability
  criteria elsewhere are met — do not invent readiness; never force-list
  `sdk/catalog.json`. Cross-link MOP-162 / MOP-113 checklist; README /
  TESTING / INVESTIGATION / catalog-gate pointers restated.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-154)

- USB Keep-safe Undo audible claim for queue #7 PHAS: tip-matched coexist
  MWMS (mop74 **564 B**) hit PMTR **36**; peeks moved (fire +119; biases
  −64..0; broadcastOk); WAV onset Δ **+707** samples → audibleProven
  (peaks near-null disclosed). Undo → `[]`. No Accept / lifecycle /
  catalog pin. Evidence `evidence/usb-audible-mop154-2026-11-24.md`.
  Next: #8 SPOS after Jon PC.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-150)

- Tip-only post-PHAS handoff: after PHAS Undo peeks/WAV + Undo `[]` + Jon
  PC, next USB is queue #8 SPOS (MOP-133 tip; coexist dest **37**). Hub
  `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-150). No USB twin / Accept /
  catalog pin; no invented audible claims.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-144)

- Tip-only post-RST handoff: after RST Undo peeks/WAV + Undo `[]` + Jon
  PC, next USB is queue #7 PHAS (MOP-132 tip; coexist dest **36**). Hub
  `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-144). No USB twin / Accept /
  catalog pin; no invented audible claims.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-132)

- Tip-only executable Keep-safe Undo trial sheet for queue #7 PHAS — after
  RST tip (#77 / mop108; not an RST audibleProven claim). Prefer
  tip-matched coexist MWMS when dial needs peers (alone dial-max 30 vs
  dest **36**), mop109 peeks (`po_fire` / fire-time Detour, bias probes) +
  two-track WAV plan. Hub `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-132).
  Fixture envelope updated to prefer coexist. No USB twin / Accept /
  catalog pin; leaves siblings alone.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-109)

- Tip-only Keep-safe Undo audible protocol for lever #7 PHAS:
  `evidence/next-audible-fixture-mop109-2026-11-24.md` (preflight peeks on
  `po_fire` / fire-time Detour, `after_store` → `po_on_store`, bias probes;
  WAV A/B compare plan; MOP-76 twin trap). Links MOP-100 queue + MOP-89
  fixture + MOP-99 remapper relation + MOP-83 catalog gate. No USB twin /
  Accept / catalog pin; leaves other audible-prep siblings alone.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-99)

- Parallel to #68 / MOP-92 `ev_audio_step` remapper design: PHAS stays off the
  remapper list (fire-time site `0x400a2e12`, not tick remap `0x400a2d6a`).
  Design note: `evidence/audio-step-remapper-relation-mop99-2026-11-24.md`.
  Cross-links MOP-92 SPOS evidence + MOP-89 after_store hygiene. Tip docs
  only — no USB twin / Accept / catalog pin. No audible claim.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-89)

- Hygiene: `manifest.py` / `verify.py` / `octamod.module.json` no longer claim
  `after_store NULL` — they match MOP-74 `po_on_store` broadcast + bias probes.
- Next-audible fixture plan (honest, no invented peaks):
  `evidence/next-audible-fixture-mop89-2026-11-24.md`. Linked `unit.s`
  unchanged. Tip docs only — no USB twin / Accept / catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-82)

- Archive `unit.full.s` ColdFire assemble: dbra→subq/bpl, movem lea-frame,
  lsr.l / addi.l, immediate-to-indexed via moveq (scratch preserved), and
  (track-len) `PAT_*` via `adda.l` for >±32K An displacement. Linked `unit.s`
  unchanged. Cloud assemble only — no USB twin / Accept / catalog pin.

## 0.1.0-experimental — 2026-11-24 (MOP-74 bias magnitude)

- `po_on_store` after_store broadcasts the written halfword across all eight
  `poff_w` tracks so an LFO store to one track still biases whichever track
  the fire-time site schedules.
- Probe fields after words (`po_fire_hits` / `po_bias_last` / `po_pre` /
  `po_post`) isolate bias magnitude under PLAY: unique biases from −64..0
  observed with `delta === bias_last` and broadcast words equal (Undo twin
  `5dc7059c…`). Audible micro-timing / Keep still open.

## 0.1.0-experimental — 2026-11-24 (MOP-73 fire-time bias)

- Detour `0x400a2e12` pad_to=10 → `po_fire`: after stock's `lea 0x80001904` +
  `move.l d0,(a0,a1.l*4)` on the audio tick, add signed offset
  `(high byte of poff_w[t]) - 64` (−64..+63) onto that fire-time long.
- Keep-safe Undo twin prove records the installed jmp and fire-time movement
  under PLAY when PMTR=PHAS. Audible micro-timing / Keep still open. Still
  under `sdk/drafts/`; **not** catalog-listed.

## 0.1.0-experimental — 2026-11-22

- Draft: per-track phase offset as LFO PMTR destination PHAS (index 36).
- Parked under `sdk/drafts/`; not catalog-listed.
