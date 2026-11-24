# PHAS vs base `ev_audio_step` remapper path (MOP-99, tip-only)

Host tip after #68 / MOP-92 SPOS Play Modes conflict design. **Docs only** —
no twin boot, no Accept, no lifecycle, no `sdk/catalog.json` force-list. Do
**not** invent an audible PHAS bias-energy claim here. Does not reopen SPOS
coexistence PRs; leaves trig-prob histogram (MOP-97) and store-wire scan
(MOP-96) alone.

## Why this note

MOP-92 named the coexistence path for **Seq Pos** and Keep **Play Modes**: a
base-owned `ev_audio_step` remapper list that claims tick site `0x400a2d6a`
once, then dispatches optional step remappers. The parallel next question for
**Track Phase Offset (PHAS)** is whether PHAS joins that same remapper list —
or why it must stay off it.

## Exact sites (stock-distinct)

| Module | Role | Manifest site | Length | What it owns |
| --- | --- | --- | --- | --- |
| Keep **Play Modes** / draft **Seq Pos** | Step remappers | `0x400a2d6a` | 6 | Load / remap `step = 0x800064d0[t]` before `0x4009d1e8(...)` |
| Draft **Track Phase Offset** | Fire-time bias | `0x400a2e12` | 10 (`pad_to=10`) | After stock writes `0x80001904[t]`, add signed PHAS offset |

PHAS does **not** share the Play Modes / SPOS stock_guard. Remixer conflict
on `0x400a2d6a` does not apply to this draft’s Detour. Declared
`compatibility.conflicts` for PHAS stay about the LFO PMTR lea / count family
(Trig Prob), not Play Modes’ tick remap site.

## How PHAS relates to `ev_audio_step` (design only)

**PHAS does not register as an `ev_audio_step` remapper.** Remappers choose
*which* step fires; PHAS biases *when* that chosen step’s fire time lands.

Intended tick order once a base remapper event exists:

1. Base claims `0x400a2d6a` and runs the ordered remapper list (Play Modes map,
   SPOS address map — owner order; see
   `../seq-pos/evidence/playmodes-audio-step-conflict-mop92-2026-11-24.md`).
2. Stock (or base) schedules fire time into `0x80001904[t]` for the
   post-remap step.
3. PHAS’s existing `po_fire` at `0x400a2e12` adds
   `(high byte of poff_w[t]) − 64` onto that long — same as today’s Detour.

So PHAS **consumes** the remapped schedule; it does **not** join the remapper
contrib list. Stacking PHAS onto `0x400a2d6a` would be the wrong site and
would invent a Play Modes clash this draft does not have.

## Optional later base hygiene (not this tip)

If the owner later wants fire-time bias off private Detours too, that is a
**separate** base-owned hook (working name `ev_fire_time` / after-schedule
contrib), not an entry on the `ev_audio_step` remapper list. Design rules if
that PR is opened:

- Base claims `0x400a2e12` once (current PHAS stock_guard) and calls optional
  bias contribs after the stock store.
- PHAS drops its private Detour and registers the bias contrib instead.
- Re-prove Keep-safe Undo with Play Modes + SPOS remappers + PHAS bias
  together; audible energy still follows the MOP-89 fixture, not this note.

Until then, private `po_fire` at `0x400a2e12` remains the honest v0.1 path
and stays compatible with a future `ev_audio_step` without code change at
the remapper site.

## after_store hygiene (MOP-89 / MOP-74)

`after_store` → `po_on_store` (broadcast written halfword across all eight
`poff_w` tracks) is already correct after MOP-89 tip hygiene. Manifest /
verify / octamod must not regress to pre-MOP-74 `after_store NULL`. Bias
probe fields (`po_fire_hits` / `po_bias_last` / `po_pre` / `po_post`) stay
the structural gate; they are **not** audible proof.

## Honest next hardware step (when twin is allowed)

Unchanged from MOP-89: Undo-only two-track bias energy fixture
(`next-audible-fixture-mop89-2026-11-24.md`). Null delta allowed. Do not
wait on `ev_audio_step` to run that fixture — PHAS’s fire-time site is
independent of the remapper conflict. Warn Jon first about Screen Off /
soft UP+NO (MOP-76). Undo-only; never lifecycle.

## What this does **not** claim

- No audible PHAS micro-timing / MAIN or track peak delta.
- No base `ev_audio_step` or `ev_fire_time` implementation in this tip.
- No Accept / catalog pin / elemod / force-list.
- No competing SPOS remapper PR; no trig-prob histogram / store-wire work.

## Cross links

- SPOS / Play Modes remapper design: `../seq-pos/evidence/playmodes-audio-step-conflict-mop92-2026-11-24.md` (MOP-92 / #68)
- after_store hygiene + audible fixture: `next-audible-fixture-mop89-2026-11-24.md` (MOP-89 / #62)
- Catalog ceiling: `catalog-gate-mop83-2026-11-24.md`
- Structural Undo (SPOS + PHAS): Project store `internal/mop73-spos-phas.md`
- Bias counters: Project store `internal/mop74-prob-or-phas.md`
- LFO PMTR peers: `docs/OCTATRACK_LFO_PMTR_EXTENSION.md`
