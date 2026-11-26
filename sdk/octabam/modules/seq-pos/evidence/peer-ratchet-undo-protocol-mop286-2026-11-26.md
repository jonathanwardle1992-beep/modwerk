# SPOS peer ratchet Keep-safe Undo protocol under latch-only (MOP-286)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-286**.
Operational Undo protocol that **consumes**
[mop278](peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md) peer
TEMPO/TSPD → SPOS ratchet/reverse/stage tip dig under
[mop284](publishability-gates-hub-mop284-2026-11-26.md) latch-only
publish path. Catalog already **PINNED**. **No USB this tip. No Accept.
No dens PASS invent. No ratchet Proven invent.** dens playhead remains
**not** Proven (mop282/285 path separate).

## Verdict

| Question | Answer |
| --- | --- |
| What lands? | Keep-safe Undo **peer ratchet protocol** under latch-only |
| Gate? | **Latch-only** (mop271 stamp) — not dens A/B |
| dens Proven required? | **No** — do not wait on mop285 dens USB |
| Ratchet / reverse / stage Proven? | **No** — protocol only; USB deferred |
| Accept / catalog invent | **none** |

## Preconditions

1. tip24 Keep. Twin on RAM → **ASK JON PC** first.
2. Keep-safe **Undo only** — never Accept / lifecycle.
3. Prefer tip-matched coexist: SPOS + Play Modes; TEMPO and/or TSPD when
   available on dial (drafts OK for tip coexist — do not force-publish).
4. Resolve `sp_ui_shown` (`wordsPtr-0x28`). Pin `sp_len=16` STOPPED.
5. Judge remapped UI via `sp_ui_shown` / toast — **ignore** stock
   PLAYHEAD / `0x800065b5` march.

## Protocol (Keep-safe Undo — latch-only)

| # | Step | Pass | Fail → |
| --- | --- | --- | --- |
| A | Twin dual; dial SPOS; address mode on (`sp_en`) | tip wire + inventory | Open (infra); Undo; ASK JON PC |
| B | **Stage reconfirm (STOPPED):** toast 0 then 127 → `sp_ui_shown` 0 then 15 @ len=16 | stick PASS (mop268 class) | Open (infra) — fix latch before ratchet |
| C | **Ratchet:** PMTR=SPOS; WAVE TRI/SAW or SQR; raise DEP/MULT; PLAY; sample `sp_pos_w` high / `sp_ui_shown` over time | forward walk of addressed steps; words unique rises | **Open** (ratchet) — write what peeks show; do **not** invent PASS |
| D | **Reverse:** prefer mop299 A-class `invert-zero-then-func-raise` (park high≈0 → invert → FUNC-raise DEP); PLAY; judge reverseish meanEarly→meanLate | descending walk + words/shown move | **Open** (reverse) — seed127/DEP-neg alone Open (mop298 B–D); `sp_map` has no invert |
| E | **Peer isolation:** prefer mop296-B dial-39 set (SPOS+Tempo+Trig Prob; no Play Modes) so TEMPO dest 39 is reachable; PMTR=TEMPO then TSPD; SPOS words / `sp_ui_shown` must **not** move | SPOS latch/words stable under TEMPO/TSPD | **Open** (isolation) — PM dual leaves TEMPO Open (mop298/300) |
| F | Optional: note dens not required; do **not** run dens invent | — | — |
| G | Undo → `[]`. **ASK JON PC** | leave clean | — |

Same-set closeout recipe (after mop300): hub
[mop301](publishability-gates-hub-mop301-2026-11-26.md) — stage
reconfirm + rising ratchet + optional reverse A + isolation on dial-39;
overall Proven only on that one inventory.

### Honesty rules

- dens A/B/C are **not** a ratchet PASS metric under latch-only.
- Stage may already be PASS from mop268/271/282 — reconfirm optional.
- Write **Open** or **PASS** only for peeks actually observed.
- Ratchet Proven requires USB C/D (and preferably E) PASS — tip prose ≠ Proven.

## Ownership reminder (from mop278)

| Module | Owns | Must not |
| --- | --- | --- |
| TEMPO | Project BPM | Write `sp_pos_w` / call `sp_map` |
| TSPD | Track scale | Write SPOS remapper |
| SPOS | Step address via `sp_map` | Own tempo / track speed |

## Relation to dens path (mop285)

Dens loud-proof Undo ([mop285](dens-loud-proof-protocol-mop285-2026-11-26.md))
is **optional** and **separate**. Peer ratchet USB may run under
latch-only without waiting for dens Proven. Do not merge dens invent into
ratchet peeks.

## What this tip does **not** claim

- Ratchet / reverse / stage Proven.
- dens playhead Proven.
- That TEMPO/TSPD remaps steps.
- Accept / catalog / firmware invent.

## Cross links

- Tip dig: [`peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md`](peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md)
- Reverse recipe tip: [`reverse-invert-remapper-tip-mop299-2026-11-26.md`](reverse-invert-remapper-tip-mop299-2026-11-26.md)
- Tip gates: [`peer-lfo-ratchet-tip-gates-mop275-2026-11-26.md`](peer-lfo-ratchet-tip-gates-mop275-2026-11-26.md)
- Publish hub: [`publishability-gates-hub-mop284-2026-11-26.md`](publishability-gates-hub-mop284-2026-11-26.md)
- Dens Undo protocol: [`dens-loud-proof-protocol-mop285-2026-11-26.md`](dens-loud-proof-protocol-mop285-2026-11-26.md)
- Latch PASS: [`usb-ui-shown-peeks-pass-mop268-2026-11-26.md`](usb-ui-shown-peeks-pass-mop268-2026-11-26.md)
- Docs hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#spos-peer-ratchet-undo-protocol-mop-286)
- Resume order: [`usb-resume-order-tip-mop287-2026-11-26.md`](usb-resume-order-tip-mop287-2026-11-26.md)
