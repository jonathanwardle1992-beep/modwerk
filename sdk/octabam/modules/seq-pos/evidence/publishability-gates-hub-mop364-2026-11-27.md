# SPOS publishability gates hub — after mop359 + mop364 tip hygiene (MOP-364)

Tip-docs only. Europe/London · 27 November 2026. Tracker **MOP-364**.
Honest publishability refresh after mop359 tip hygiene and mop356 USB
evidence landing on fork main (#326). Upstream tip recheck: Seq Pos
[#2269](https://github.com/repeat98/modwerk/pull/2269) still CLEAN — rebased
again to behind 0; DIRTY tips left for Jannik. Prior hub
[mop359](publishability-gates-hub-mop359-2026-11-27.md). Catalog already
**PINNED** (mop248). **No USB this tip. No Accept. No Proven invent. No
catalog invent. No dens invent. No upstream merge.**

## Verdict

| Question | Answer |
| --- | --- |
| Twin / USB / Accept / lifecycle this tip? | **No** (USB digs continue separately as mop360+; tip arm docs-only) |
| dens playhead? | **parked** |
| mop357 latch / rising? | **41/41** / **21/41** — stands; not Proven |
| mop356 USB latch/rising on fork main? | **Landed** (#326) — still not overall Proven |
| Cycles / `performance.json`? | **Filled (emulator)** mop178/179/181 — **unchanged** (752/752 + stress 62 s) |
| Index-63 clash? | **Still open** — [hygiene stamp](upstream-index63-hygiene-mop364-2026-11-27.md) |
| Clean upstream tip rebased? | **#2269 only** → `5f1808bf687a…` (behind 0) |
| Still DIRTY (left for Jannik)? | #2193 · #2261 · #2268 · #2271 · fork #243 |
| Catalog force-list / re-pin? | **No** |
| Tip-named next USB? | Only after **ASK JON `p`** on the USB arm — dens still parked |

## Session chain

| Session | Honest stamp |
| --- | --- |
| mop357 | Tip tally — 41/41 latch; 21/41 rising |
| mop358 | Tip — cycles/protocol honesty + index-63 recheck |
| mop359 | Tip — rebase CLEAN #2269 → `fe26d2017f4a…`; stamp DIRTY drift |
| mop356 | USB — latch/rising reconfirm landed on fork main (#326) |
| mop360/361 | USB — latch digs landed (#327/#328); tip tracker renumbered off mop361 |
| mop364 | Tip — main moved again; rebase CLEAN #2269 → `5f1808bf687a…`; Jannik handoff refresh |

## Current gate sheet (cite only — no invent)

### Proven / filled (unchanged)

| Gate | Status |
| --- | --- |
| Tip-matched remapper + dual-install inventory | **Proven** (mop167) |
| Words-move peek | **Proven** (mop184) |
| Cycles / stress ≥60 s | **Filled (emulator)** (mop179/181) |
| SETUP PMTR=SPOS media | **Proven** (mop172) |
| Play Modes tip runtime coexist | **Proven** tip/USB mop188/189; published 0.1.1 `.mwrm` still Detours |
| Memory tip-wired 944 | **Proven** lineage (mop202) |
| FUNC+TRACK toast | **Proven** (mop196) |
| `sp_len` default 16 | **Proven** (mop203) |
| `sp_ui_shown` latch stick | **PASS** lineage + mop357 campaign **41/41** |
| Keep Accept + reboot inventory | **PASS** (mop245/247) |
| `tests.qualification` | **Placed** (mop197) |
| `sdk/catalog.json` | **PINNED** (mop248) |
| Undo-only `cpuPrice` on listing tip | **0** (#2269 tip; mop274 Tempo path) |

### Dial-39 / peer ratchet under latch-only (current)

| Gate | Status |
| --- | --- |
| Latch / stage stick | mop357 **PASS 41/41** (+ mop356 USB reconfirm landed) |
| Rising-drive ratchet | mop357 **PASS 21/41** · **Open 20/41** (all reverseish) |
| Reverse A on dial-39 same set | Still **Open** / skipped in campaign — mop302 stands |
| Isolation TEMPO + TSPD | Campaign **skipped** |
| dens | **parked** |
| Overall / Proven | **Open** / **No** |

### Upstream publish path (tip hygiene after mop364)

| Gate | Status |
| --- | --- |
| Base `ev_audio_step` #2271 | Open; tip `2619cb02cb4c…`; index **63**; **DIRTY** vs current main |
| Base `ot_lfo_pmtr_dest` #2261 | Open; **DIRTY**; index **63** |
| Seq Pos listing #2269 | Open; tip **`5f1808bf687a…`**; behind 0; doctor ✗ until Base |
| Tempo listing #2268 | Open; tip `bcfe24cc1d15…`; **DIRTY** vs current main |
| mop277 rebase plan | **Stands** — second Base → **64** |
| Jannik handoff | [waits sheet](jannik-handoff-waits-mop364-2026-11-27.md) |

### Open / waived / firmware gap

| Gate | Status |
| --- | --- |
| Peer ratchet overall Proven | **Open** |
| dens playhead A/B/C | **parked** |
| Jump-colour under address | **Unproven/waived** (mop243) |
| LED / stock PLAYHEAD remap | **0.1.x firmware gap** |
| DRAM Enable / address-mode reboot survival | Still **0.1.0 gap** |
| Accept / first-release invent | **none** this tip |

## Tip-named next levers (no USB this tip)

1. USB digs continue on Jon **`p`** (separate mop360+ arm). dens stays parked.
2. On **`p`**: optional reverse A reconfirm on dial-39 (Keep-safe Undo).
3. Do **not** merge upstream Bases/listings from tip docs; clash plan stands.
4. Do **not** conflict-rebase DIRTY #2193/#2261/#2268/#2271 from tip AFK.

## Related evidence

- Hygiene: [`upstream-index63-hygiene-mop364-2026-11-27.md`](upstream-index63-hygiene-mop364-2026-11-27.md)
- Handoff: [`jannik-handoff-waits-mop364-2026-11-27.md`](jannik-handoff-waits-mop364-2026-11-27.md)
- Prior hub: [`publishability-gates-hub-mop359-2026-11-27.md`](publishability-gates-hub-mop359-2026-11-27.md)
- Cycles honesty: [`cycles-protocol-honesty-mop358-2026-11-27.md`](cycles-protocol-honesty-mop358-2026-11-27.md)
