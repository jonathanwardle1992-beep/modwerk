# Track Speed LFO — draft release notes

Catalog `src/community/module-changelogs/` entries are for listed modules
only. Keep this file until the module is promoted out of `sdk/drafts/` and
listed in `sdk/catalog.json`.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-162)

- Tip-docs: point README / verify string at MOP-162 / MOP-113 catalog-gate
  checklist (8/9 audibleProven; pin still **SHUT**; #9 PROB mop160 miss —
  **not** 9/9). No USB twin / Accept / catalog force-list.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-152)

- Tip-docs: point README / verify string at MOP-152 / MOP-113 catalog-gate
  checklist after mop148 (four levers audibleProven; pin still SHUT). No
  USB twin / Accept / catalog force-list.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-140)

- Tip-docs honesty: USB-audibleProven under coexist Keep-safe Undo (#101 /
  mop127), but catalog listing remains SHUT until publishability criteria
  elsewhere are met — do not invent readiness; never force-list. README +
  TESTING restated; cross-link MOP-137 / MOP-113 checklist. No USB twin /
  Accept / draft code change.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-137)

- Tip-docs: refresh MOP-84 catalog-gate + MOP-113 hub checklist — mop127
  audibleProven stands; catalog pin still SHUT; coexist dial-max /
  Keep-safe Undo + PC / Screen Off soft traps restated. No USB twin /
  Accept / catalog force-list.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-127)

- Keep-safe Undo coexist WAV A/B after mop126 tip: PMTR **34**, peeks
  moved (`tr+0x51` `0,1,2,3`), onset Δ **+574** samples → audibleProven
  (peaks/ZC near-null). `evidence/usb-audible-mop127-2026-11-24.md`.
  No Accept / catalog pin. Next queue lever: SLIC.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-126)

- Tip-only executable Keep-safe Undo trial sheet for queue #2 TSPD — next
  USB after Jon PC once SWING #1 is audibleProven (#97 / mop125). Prefer
  tip-matched coexist MWMS when dial needs peers (alone dial-max 30 vs
  dest **34**; #95/#96), mop104 peeks + WAV plan. Hub
  `docs/OCTATRACK_LFO_PMTR_EXTENSION.md` (MOP-126). Fixture envelope
  updated to prefer coexist. No USB twin / Accept / catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-104)

- Tip-only Keep-safe Undo audible protocol for lever #2 TSPD:
  `evidence/next-audible-fixture-mop104-2026-11-24.md` (preflight peeks,
  WAV A/B compare plan, MOP-76 twin trap). Links MOP-100 queue + MOP-84
  catalog gate. Mirrors mop103 SWING structure. No USB twin / Accept /
  catalog pin; leaves mop102 / mop98 alone.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-93)

- Hygiene follow-up: `fill_guards.py` still printed “Wire `ts_lfo_store`…”;
  now hashes the store span only and says do **not** private-detour
  `0x4000d07a` (MOP-71/92). Tip docs only — no USB twin / Accept / catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-92)

- Hygiene: drop stale “wire `ts_lfo_store` / store deferred” tips in
  hardware.md, manifest, octamod, README, INVESTIGATION, verify. MOP-71
  `ts_on_store` is the publish path; next gate is audible TSPD / PER TRACK.
  Tip docs only — no USB twin / Accept / catalog pin.

## 0.1.0-experimental — docs note 2026-11-24 (MOP-71)

- Contribute ABI 2: `ts_lfo_pmtr.after_store` → `ts_on_store` maps the high
  byte onto scale 0..6 and publishes into pattern track scale (`tr+0x51`).
  Base `mw_lfo_pmtr_store` calls it; this package does not claim
  `0x4000d07a`. Keep-safe Undo twin evidence in Project store
  `mop71-peer-after-store`. No Accept / catalog pin / elemod flash.

## 0.1.0-experimental — docs note 2026-11-23 (MOP-67)

- Tip-matched private `.mwrm` Undo-only SETUP contribute on RAM `--dev`
  twin `b20f20f1…` (after #38/#39): alone → PMTR index **30** (planned
  catalog **34**); count `1f`, beq nop, lea stays base; Undo → `[]`.
  No Accept / catalog pin / elemod flash. LCD glyph at 30 matches mop63
  peer pattern (not a clear `TSPD` word). See
  `evidence/usb-undo-mop67-2026-11-23.md`.

## 0.1.0-experimental — docs note 2026-11-23 (MOP-65)

- ColdFire assemble: `ts_lfo_store` dirty mark uses `moveq #1,%d1` /
  `move.b %d1,(%a0,%d0.l)` instead of illegal immediate-to-indexed
  `move.b #1,(%a0,%d0.l)`. Lea-free contribute shape unchanged. No twin
  evidence claimed in this note.

## 0.1.0-experimental — 2026-11-22

- Draft: maps per-track scale/speed (SCALE page, indices 0–6 / 2X–1/8X) to
  LFO PMTR destination TSPD at index **34**, with shadow halfwords, dirty
  publish into the pattern track scale byte, and sync from the stock SCALE
  menu when not driven.
- PMTR index 34 follows the coordinated map 30 PROB / 31 RST / 32 SLIC /
  33 SWING / 34 TSPD. Alone, count poke grows 30→35 and sinks 30..33.
  Documents the shared base-owned PMTR extension table need.
- Linked `unit.s` is the **production** ColdFire unit: pad_to=8 dest lea
  (rejoin `0x4000d04a`), TSPD formatter, count 35. `ts_lfo_store` is coded
  (Seq Reset site `0x4000d07a`) but deferred in the manifest until its
  stock_guard is pasted. MOP-16 USB Undo stub retained as `unit.stub.s`
  (temporary index 31).
- Staged in `sdk/drafts/track-speed-lfo/` — **not** force-listed. Audible
  TSPD=34 / Keep / measured cycles still open.
