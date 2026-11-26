# SPOS peer TEMPO/TSPD → ratchet/reverse tip dig (MOP-278)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-278**.
After [mop271](usb-dens-asymmetric-open-mop271-2026-11-26.md) dens USB
**Open/null** (0/0/0) stamped **latch-only**, and
[mop275](peer-lfo-ratchet-tip-gates-mop275-2026-11-26.md) tip-gate matrix
**unblocked** peer dig via that fallback. Catalog already **PINNED**.
**No USB. No Accept. No dens PASS invent. No ratchet Proven invent.**

## Verdict

| Question | Answer |
| --- | --- |
| Gate for this dig? | **Latch-only** (mop271 stamp) — remapper Proven on latch/toast + arm/words |
| dens playhead Proven? | **No** — mop271 densA/B/C = 0/0/0; do **not** invent dens PASS |
| Who owns tempo vs track speed vs step address? | **TEMPO** / **TSPD** / **SPOS** (strict split below) |
| Tip dig landed? | **Yes** — ownership + ratchet/reverse/stage plan under latch-only |
| Ratchet / reverse / stage Proven? | **No** — tip plan only; USB still owed when unit free |
| Stock PLAYHEAD / `0x800065b5` | Still **marches** by design — not a PASS metric |
| Accept / catalog invent | **none** |

## Ownership split (tip — not a firmware change)

| Module | PMTR | Owns | Does **not** own |
| --- | --- | --- | --- |
| Tempo LFO | **TEMPO** (39) | Project BPM → `PROJECT_BPM24` (`0x8000181c`) | Track scale; SPOS / `sp_map` / `ev_audio_step` |
| Track Speed LFO | **TSPD** (34) | Per-track scale → `tr+0x51` | Project BPM; SPOS remapper sites |
| Seq Pos | **SPOS** (37) | Step address → `sp_pos_w` / `sp_map` on `ev_audio_step` + `ev_ui_step` | Tempo; track speed |

Intended SPOS role (preference + mop275): step-addressable (1–16 / path
to 64) so peer LFOs can drive **ratchet / reverse / stage** through the
pattern under address mode. TEMPO/TSPD own tempo vs track speed — SPOS tip
does **not**. Peers coexist on dial/index only; they do **not** share
remapper hooks.

## What ratchet / reverse / stage mean (tip plan)

All three assume address mode on (`sp_en[t]`), length known (default 16),
and `sp_map`: `step = (SPOS_hi × len) >> 7` (clamp to `len−1`).

| Mode | Tip meaning | How an LFO drives it | Tip judge (when USB runs) |
| --- | --- | --- | --- |
| **Stage** | Park on one addressed step | FUNC+TRACK+LEVEL or LFO HOLD at extreme 0 / 127 | STOPPED `sp_ui_shown` / toast stick (mop268 **PASS**; mop271 reconfirmed) |
| **Ratchet** | Walk addressed steps forward through the pattern | LFO → PMTR=SPOS; rising WAVE (TRI/SAW) or SQR; MULT fast enough that high byte advances across 0…127 within a few ticks | PLAY: `sp_pos_w` high / `sp_ui_shown` **move** through expected steps; words unique rises — **not** dens A/B/C invent |
| **Reverse** | Walk addressed steps backward | Falling WAVE (or inverted DEP polarity) so high byte falls 127→0 | Same latch/words metrics, descending order |

Stock PLAYHEAD / `0x800065b5` still march under address — **expected**.
Judge remapped UI via `sp_ui_shown` / toast; judge audio remapper via
arm/words + (when separable) onset dens. mop271 proved dens cannot isolate
on the asymmetric fixture → dens remains **not** Proven; latch-only is the
honest gate for planning this dig.

## Why TEMPO/TSPD appear in this dig

They are the **peer timing knobs** that must stay out of SPOS’s job:

1. **TEMPO** changes global BPM — ratchet *rate* of transport ticks, not
   which step body plays. Pointing LFO at TEMPO must **not** write
   `sp_pos_w` or call `sp_map`.
2. **TSPD** changes per-track scale — how fast that track’s sequencer
   advances relative to the project. Same isolation: no SPOS remapper
   writes.
3. **SPOS** alone chooses the addressed step for ratchet/reverse/stage.

A future Keep-safe Undo coexist must prove: with TEMPO and/or TSPD also
loaded and optionally LFO-driven, SPOS latch/words still follow SPOS-only
rules; TEMPO/TSPD PMTR never spoof SPOS high / `sp_ui_shown`.

## Gate matrix (honest, after mop278 tip)

| Gate | Evidence | Status |
| --- | --- | --- |
| `sp_ui_shown` latch | mop268 (+ mop271 stick) | **PASS** |
| dens (asymmetric) | mop271 | **Open / null** (0/0/0) — **not** Proven |
| Latch-only fallback | mop271 stamp | **Stamped** |
| Peer ownership tip dig | **this tip** | **Landed** |
| Ratchet / reverse / stage USB | — | **Deferred** (unit tip-only / AFK) |
| dens Proven / ratchet Proven / Accept | — | **No** / **no** / **none** |

## Next USB (Keep-safe Undo only — not this tip)

Pre: tip24 Keep; **ASK JON power-cycle** if twin still on RAM. Prefer
tip-matched coexist (TEMPO + TSPD draft/publish path + SPOS + dial peers).
Never Accept / lifecycle.

1. Twin Undo-only; resolve `sp_ui_shown` (`wordsPtr-0x28`).
2. **Stage reconfirm (STOPPED):** toast 0 then 127 → `sp_ui_shown` 0 then
   15 @ len 16 (already PASS — optional).
3. **Ratchet:** PMTR=SPOS; WAVE TRI/SAW or SQR; raise DEP/MULT; PLAY;
   sample `sp_pos_w` high / `sp_ui_shown` over time — expect forward walk
   of addressed steps. Do **not** require dens PASS; do **not** invent it.
4. **Reverse:** falling WAVE / inverted DEP; expect descending walk.
5. **Peer isolation:** with PMTR=TEMPO then PMTR=TSPD (other LFO or same
   track after retarget), confirm SPOS words / latch do not move from those
   destinations; BPM/scale may move on their own sites.
6. Undo → `[]`. ASK JON PC. Write **Open** or **PASS** only for what the
   peeks show. Catalog / Accept stay separate owner auth.

## What this tip does **not** claim

- dens playhead Proven (mop271 null stands).
- Ratchet / reverse / stage Proven from tip prose alone.
- Any `unit.s` / firmware / catalog / Accept change.
- That TEMPO or TSPD remaps steps.
- That stock PLAYHEAD stick is required.

## Cross links

- Latch-only dens USB: [`usb-dens-asymmetric-open-mop271-2026-11-26.md`](usb-dens-asymmetric-open-mop271-2026-11-26.md)
- Tip-gate matrix: [`peer-lfo-ratchet-tip-gates-mop275-2026-11-26.md`](peer-lfo-ratchet-tip-gates-mop275-2026-11-26.md)
- Latch PASS: [`usb-ui-shown-peeks-pass-mop268-2026-11-26.md`](usb-ui-shown-peeks-pass-mop268-2026-11-26.md)
- Hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#spos-peer-tempo-tspd--spos-ratchet-tip-dig-mop-278)
- Undo protocol (consumes this tip): [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
