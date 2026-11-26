# Trig Prob — evidence hooks

Self-hosted / USB workers drop real results here. Do not invent Keep, cycles, audible destination, or SETUP labels.

| Path | Purpose |
| --- | --- |
| `performance.json` | ColdFire `schema: 1` — cycles 640; load ISR 154.3→155.4 µs; stress 62 s OK |
| `usb-*-*.md` | Private package digest, base SHA, Undo/Keep outcome |
| `usb-audible-mop52-2026-11-23.md` | WDM-KS MAIN capture + DEP0/127 compare |
| `otemu-cycles-mop55-2026-11-23.md` | ot_emu PC-watch measured cycles; cfmeter compose unblock |
| `cfmeter-load-stress-mop57-2026-11-23.md` | cfmeter.py stock/module flood + 62 s stress |
| `usb-fire-gate-mop58-desktop.md` | DESKTOP Undo-only steps to prove panel fire-gate (no forged audio) |
| `usb-audible-mop60-2026-11-23.md` | MOP-60: toast 00% proven; MAIN drop blocked (STATIC fixture / no trig-counter advance) |
| `usb-audible-mop63-2026-11-23.md` | MOP-63: tip-base Keep; pattern scan A–H + live TRIG; toast reconfirmed; audible still blocked |
| `usb-audible-mop64-2026-11-23.md` | MOP-64: Keep `eb667962…`/24; FLEX+LOOP OFF+bank subsample; counter still frozen; audible not claimed |
| `usb-fire-gate-mop74-2026-11-24.md` | MOP-74: package hit/keep/drop counters prove `tp_trig` traffic + 00%/100% gate; voice +0x90 still frozen; audible WAV still open |
| `usb-audible-mop75-2026-11-24.md` | MOP-75: toast + counter gate reconfirmed; MAIN silent; T1/hot USB peaks identical 00% vs 100% — audible drop **not** proven |
| `catalog-gate-mop77-2026-11-24.md` | MOP-77: honest catalog furtherance — pin still forbidden; next fixture = LOOP OFF / trig-gated (warn Screen Off soft on twin) |
| `usb-audible-mop78-2026-11-24.md` | MOP-78: LOOP OFF / FLEX fixture attempt; toast + counter gate reconfirmed; T1/hot USB peaks still identical — audible drop **not** proven |
| `catalog-gate-mop79-2026-11-24.md` | MOP-79: honest catalog furtherance — pin still forbidden after LOOP OFF miss; next = different one-shot / sparse-trig fixture (warn Screen Off soft on twin) |
| `usb-audible-mop80-2026-11-24.md` | MOP-80: sparse grid + LOOP OFF re-verify + live TRIG1; toast + counter gate reconfirmed; T1/hot peaks still identical — audible drop **not** proven |
| `catalog-gate-mop81-2026-11-24.md` | MOP-81: honest catalog furtherance — pin still forbidden after sparse miss; next = disable RTRG/RTIM + short non-`RECORDING1` one-shot / non-FLEX (warn Screen Off soft on twin) |
| `usb-audible-mop85-2026-11-24.md` | MOP-85: STATIC + `key gabout` + RTRG/RTIM off + LOOP OFF; toast/words yes; drop-counter gate not proven on STATIC; T1/hot peaks still identical — audible drop **not** proven |
| `catalog-gate-mop86-2026-11-24.md` | MOP-86: honest catalog furtherance — pin still forbidden after STATIC miss; next = drop-counter preflight on exact candidate before WAV (warn Screen Off soft on twin) |
| `usb-audible-mop87-2026-11-24.md` | MOP-87: FLEX drop-preflight **passed** (+14239→0); WAV peaks identical; non-`RECORDING1` assign did not stick — audible **not** proven |
| `static-drop-mop88-2026-11-24.md` | MOP-88: tip diagnosis — STATIC drops+0 at 00% means T1 never entered `tp_trig` (not a roll/toast bug); next = per-track hit histogram / stuck non-`RECORDING1` |
| `catalog-gate-mop90-2026-11-24.md` | MOP-90: honest catalog furtherance after mop87; next = stuck non-`RECORDING1` / STATIC drop diagnosis / PHAS bias — **schedule superseded** by mop160 dig; see mop291 honesty |
| `catalog-gate-honesty-mop291-2026-11-26.md` | MOP-291: catalog-gate honesty after mop160 dead-end — SHUT still current; tip audible digs exhausted; ASK JON; no force-list |
| `protocol-mop91-stuck-sample-2026-11-24.md` | MOP-91: tip-only protocol prep — Keep tip24 → stuck non-`RECORDING1` SRC check → drop preflight → WAV; elevated by MOP-111 / MOP-114 |
| `usb-audible-mop98-2026-11-24.md` | MOP-98: Undo twin — STATIC assign stuck `key gabout`; FLEX select reset to `RECORDING1`; stick abort; drop/WAV skipped — audible **not** proven |
| `tp-trig-histogram-plan-mop97-2026-11-24.md` | MOP-97: tip-only Undo recipe — private `tp_hits_t[8]` from `d1&7` @ `wordsPtr+28`; STATIC @00% expect T1≈0; FLEX expect T1≈`Δdrops`; no twin / catalog; elevated by MOP-111 |
| `next-audible-fixture-mop111-2026-11-24.md` | MOP-111: Keep-safe Undo audible protocol consolidating #67 stuck-sample + #69 histogram + drop-preflight (peeks, WAV A/B plan, twin trap); links MOP-100 queue + MOP-81/86/90 gates; tip-only; cites mop98 stick-abort honesty. MOP-114: last MOP-100 queue tip path after Keep restore. MOP-134 / **MOP-143**: executable after-SPOS trial (alone dest 30 OK; abort honesty) |
| `usb-audible-mop160-2026-11-24.md` | MOP-160: queue #9 tip24 Keep Undo; toast LCD yes; words T1 stuck `4000`; drops gate fail; WAV peaks null — audible **not** proven |
| `usb-audible-mop160-retry-2026-11-24.md` | MOP-160 retry: LFO park → words/gate **pass** (+16289→0); WAV peaks identical → honestNullAudible — audible **not** proven |
| `usb-audible-mop160-dig-2026-11-24.md` | MOP-160 dig: five fixtures exhaust; gate pass all; USB peaks never move; RECORDING1 stick fail — **dead end** for audible on this path |
| `media/` | Twin/unit panel PNGs + mop52 SETUP/DEP stills |

Post-SPOS handoff (tip-only; **historical**): after SPOS peeks/WAV + Undo
`[]` + Jon PC, next USB was #9 PROB —
[MOP-151](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-spos-handoff-to-queue-9-prob-mop-151).
Trial sheet [MOP-134](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-9-undo-trial-prob-after-spos-tip-mop-134)
(**MOP-143**) ran as [MOP-160](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-9-prob-undo-ran-mop-160)
— dig **dead-end honestNull**. Current tip honesty
[MOP-291](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#trig-prob-catalog-gate-honesty-mop-291):
catalog **SHUT** still current; tip audible digs exhausted; **ASK JON**
(alternate / waive / park); no force-list.

Catalogue still needs a **fixture where USB energy moves with PROB** (MAIN or
isolated track), a filled `tests.qualification`, and publication OT UI.
Measured cycles (MOP-55) and cfmeter load/stress (MOP-57, emulator) filled.
SETUP PMTR=PROB, panel toast (including 00%), and FLEX counter-level fire-gate
(MOP-74/75/78/80) are proven on `--dev` twins. USB capture works (WDM-KS); MOP-75,
MOP-78, MOP-80, and MOP-85 showed track energy without a PROB peak delta.
**MOP-86/88/90/91/97/98/111/134/143:** do not force-list; STATIC toast≠T1 site
traffic (MOP-88); FLEX drop proof ≠ audible (MOP-87/90). **MOP-98:** STATIC
sample can stick (`key gabout`) but FLEX machine select resets to
`RECORDING1` — stick abort. Next Undo trial sheet: **MOP-134** (**MOP-143**
strengthen: abort honesty + histogram plan + alone dest 30 / coexist dial if
needed + Keep-safe Undo + ASK JON PC; after SPOS tip; runs mop111 histogram +
stuck-on-FLEX + drop-preflight → WAV, or honest stick abort). No catalog
force-list.
