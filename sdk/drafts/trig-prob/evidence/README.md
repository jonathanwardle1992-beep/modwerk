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
| `media/` | Twin/unit panel PNGs + mop52 SETUP/DEP stills |

Catalogue still needs **audible fire-gate** (a fixture where `0x40006844` new trigs
actually run, then low PROB vs 100% MAIN hit-rate under Undo), a filled
`tests.qualification`, and publication OT UI. Measured cycles (MOP-55) and
cfmeter load/stress (MOP-57, emulator) filled. SETUP PMTR=PROB and panel toast
(including 00%) are proven on `--dev` twins. USB MAIN capture works (WDM-KS);
gating effect still unproven on this card (MOP-59/60/63/64). No catalog
force-list.
