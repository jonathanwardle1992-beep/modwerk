# SPOS publishability gates hub — after mop357 tally + mop358 tip (MOP-358)

Tip-docs only. Europe/London · 27 November 2026. Tracker **MOP-358**.
Honest publishability refresh after
[mop357](tip-latch-rising-tally-mop315-355-mop357-2026-11-27.md) latch/rising
campaign tally (fork [#323](https://github.com/jonathanwardle1992-beep/modwerk/pull/323)
merged), index-63 hygiene recheck, and cycles/protocol honesty. Prior hub
[mop310](publishability-gates-hub-mop310-2026-11-26.md). Catalog already
**PINNED** (mop248). **No USB this tip. No Accept. No Proven invent. No
catalog invent. No dens invent. No upstream merge.**

## Verdict

| Question | Answer |
| --- | --- |
| Twin / USB / Accept / lifecycle this tip? | **No** (unit off) |
| dens playhead? | **parked** (host USB silence; unmute recipe mop309 stands) |
| mop357 latch campaign (n=41)? | **PASS 41/41 (100%)** |
| mop357 rising campaign (n=41)? | **PASS 21/41 (51.2%)** · **Open 20/41** (all reverseish) |
| Overall Proven from rates? | **No** — do not invent |
| Cycles / `performance.json`? | **Filled (emulator)** mop178/179/181 — **unchanged**; see [cycles honesty](cycles-protocol-honesty-mop358-2026-11-27.md) |
| Index-63 clash? | **Still open** — [hygiene stamp](upstream-index63-hygiene-mop358-2026-11-27.md) |
| Upstream listings? | #2268/#2269/#2271 clean behind 0; #2261/#2193 DIRTY; fork #243 DIRTY |
| Catalog force-list / re-pin? | **No** |
| Tip-named next USB? | Only after **ASK JON `p`** — reverse A optional; dens still parked |

## Why a hub sync after mop357

mop310 parked dens and left overall Open after mop308 latch+rising PASS
slice. mop315–355 then ran a long Keep-safe Undo **non-dens** campaign;
mop357 tallied it tip-only. Latch is campaign-stable; rising remains a
~coin-flip under the same forward arm. That advances **honesty**, not
Proven. Cycles and cpuPrice lanes stay separate and already filled /
written — mop358 stamps that separation so tip docs do not drift.

| Session | Honest stamp |
| --- | --- |
| mop310 | Hub — dens parked; mop308 latch/rising PASS slice; overall Open |
| mop315–355 | USB digs — latch PASS every dig; rising PASS/Open ~half |
| mop357 | Tip tally — 41/41 latch; 21/41 rising; no Proven invent |
| mop358 | Tip — index-63 hygiene + cycles/protocol honesty + this hub |

## Current gate sheet (cite only — no invent)

### Proven / filled (unchanged)

| Gate | Status |
| --- | --- |
| Tip-matched remapper + dual-install inventory | **Proven** (mop167) |
| Words-move peek | **Proven** (mop184) |
| Cycles / stress ≥60 s | **Filled (emulator)** (mop179/181) — mop358 honesty lock |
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
| Latch / stage stick | mop357 **PASS 41/41** |
| Rising-drive ratchet | mop357 **PASS 21/41** · **Open 20/41** (all reverseish) |
| Reverse A on dial-39 same set | Still **Open** / skipped in campaign — mop302 stands |
| Isolation TEMPO + TSPD | Campaign **skipped** |
| dens | **parked** |
| Overall / Proven | **Open** / **No** |

### Upstream publish path (tip hygiene)

| Gate | Status |
| --- | --- |
| Base `ev_audio_step` #2271 | Open; tip `2619cb02cb4c…`; index **63**; clash with #2261 |
| Base `ot_lfo_pmtr_dest` #2261 | Open; **DIRTY**; index **63** |
| Seq Pos listing #2269 | Open; tip `6976b14e3218…`; behind 0; doctor ✗ until Base |
| Tempo listing #2268 | Open; tip `bcfe24cc1d15…`; behind 0; needs #2261 |
| mop277 rebase plan | **Stands** — second Base → **64** |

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

1. **Unit off** — wait for Jon **`p`**. dens stays parked.
2. On **`p`**: optional reverse A reconfirm on dial-39 (Keep-safe Undo;
   dens parked). Overall Proven only if reverse also PASSes on that same
   set with stage/ratchet already PASS — tip prose ≠ Proven.
3. Do **not** schedule dens Undo until mop309 unmute recipe clears peak ≥
   ~0.01.
4. Do **not** merge upstream Bases/listings from tip docs; clash plan
   stands.

## Related evidence

- Tally: [`tip-latch-rising-tally-mop315-355-mop357-2026-11-27.md`](tip-latch-rising-tally-mop315-355-mop357-2026-11-27.md)
- Index-63: [`upstream-index63-hygiene-mop358-2026-11-27.md`](upstream-index63-hygiene-mop358-2026-11-27.md)
- Cycles: [`cycles-protocol-honesty-mop358-2026-11-27.md`](cycles-protocol-honesty-mop358-2026-11-27.md)
- Prior hub: [`publishability-gates-hub-mop310-2026-11-26.md`](publishability-gates-hub-mop310-2026-11-26.md)
