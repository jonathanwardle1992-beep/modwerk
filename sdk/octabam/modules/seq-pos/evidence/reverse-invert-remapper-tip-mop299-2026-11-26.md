# SPOS reverse / invert remapper path tip (MOP-299)

Tip-docs only. Europe/London · 26 November 2026. Tracker **MOP-299**.
Consumes [mop297](tempo-dial-clamp-tip-mop297-2026-11-26.md) remapper
**clean** (`sp_map` monotonic; no invert) and
[mop298](usb-reverse-remapper-open-mop298-2026-11-26.md) USB reverse gate
**PASS** on attempt A only (B/C/D Open). Prefer SPOS reverse path.
**No USB this tip. No Accept. No Proven invent. No upstream.**

## Verdict

| Question | Answer |
| --- | --- |
| Does `sp_map` invert / reverse? | **No** — linked `unit.s` is monotonic high→step; mop297 stands |
| Who owns reverse direction? | **LFO** driving `sp_pos_w` high **down** over time |
| Preferred reverse recipe (tip) | mop298 attempt **A** — `invert-zero-then-func-raise` |
| mop298 B / C / D | **Open** — forwardish / frozen@64 / frozen@64 |
| Remapper bug explaining B–D? | **Not indicated** — map still forward-only by design |
| Reverse / ratchet / dens Proven | **No** — A gate PASS ≠ overall Proven |
| Accept / USB this tip | **none** / **none** |

## 1. Remapper path (tip — no firmware change)

Address mode on (`sp_en[t]`), length known (default 16):

1. LFO SETUP **PMTR = SPOS** writes the modulated value into `sp_pos_w[t]`.
2. On `ev_audio_step` / `ev_ui_step`, tip glue calls `sp_map(track, raw)`.
3. `sp_map` takes high byte `0..127`, scales `step = (hi × len) >> 7`,
   clamps to `len−1`.

There is **no** invert, reverse, or direction bit in `sp_map`. A falling
high byte maps to falling steps; a rising high maps to rising steps. The
remapper only **translates** the high byte the LFO already wrote.

So “reverse” is not a remapper feature to add. It is an LFO **trajectory**
that spends the sample window with meanLate < meanEarly (reverseish) while
`sp_ui_shown` / words still walk addressed steps.

## 2. Why mop298 A PASS / B–D Open (tip read of USB)

| Attempt | Recipe (USB label) | Result | Tip read |
| --- | --- | --- | --- |
| **A** | `invert-zero-then-func-raise` | **PASS** — highUnique **36**; reverseish; meanEarly≈65.4→meanLate≈59.8; desc **39**/asc **32** | Invert after zero-park, then FUNC-raise DEP — LFO high falls across the sample |
| **B** | `seed127-wave-cycle-func-dep-neg` | Open — forwardish (≈58.9→≈63.9) | Seed-high + WAVE/DEP-neg alone did not keep a falling mean under the window |
| **C** | `seed120-spd-max-func-wave-dep-neg` | Open — frozen high=**64** | Drive never moved `sp_pos_w` high (depth/WAVE/FUNC order left modulation dead) |
| **D** | `seed127-max-then-func-depneg` | Open — frozen high=**64** | Same freeze class as C |

Honesty carried from USB mop298:

- Reverse gate **PASS** only on A. Do **not** invent overall Proven from
  one reverseish pass (isolation still **Open** on Play Modes dual;
  mop296 TEMPO dial clamp with PROB **PASS** stands on a different set).
- mop297 already ruled out a missing `sp_map` invert — A’s PASS is LFO
  drive succeeding, not remapper polarity flipping.
- Stock PLAYHEAD / `0x800065b5` ignored as PASS metric (latch-only).

## 3. Preferred reverse tip recipe (for next USB / protocol)

Prefer mop298 **A**-class when Keep-safe Undo re-runs reverse under
latch-only (mop286 step D):

1. Address on; pin `sp_len=16` STOPPED; resolve `sp_ui_shown`.
2. PMTR = SPOS. Park high near **0** (toast / LEVEL bind) so the LFO has
   room to fall from a known floor — not a mid/HOLD freeze.
3. Apply **invert** (LFO invert / polarity) with DEP still low / zero.
4. FUNC-raise DEP (and WAVE/MULT as needed) so the inverted LFO actually
   sweeps high **down** across 127→0 during PLAY sample.
5. Judge reverseish: meanEarly → meanLate falling **and** words/shown
   unique rises (mop298 A: highUnique ≥ ~30 class; desc ≥ asc). Write
   **Open** if forwardish or frozen@64.

Do **not** prefer seed-127 + DEP-neg alone (B–D class) as the primary
recipe — tip treats those as known Open failure modes until a later USB
shows otherwise.

## 4. Protocol pointer (mop286 D)

Update next Keep-safe Undo reverse step to cite this tip’s A-class recipe.
Still: dens not required; isolation Open on PM dual until dial-39 set;
overall Proven only when reverse **and** isolation (and preferably
ratchet) PASS on the same honest set. Tip prose ≠ Proven.

## What this tip does **not** claim

- USB re-run or new reverse peeks.
- Reverse / ratchet / dens Proven.
- That `sp_map` needs an invert branch.
- That B–D will PASS without changing LFO drive.
- Accept / catalog / upstream merge.

## Cross links

- USB reverse A PASS: [`usb-reverse-remapper-open-mop298-2026-11-26.md`](usb-reverse-remapper-open-mop298-2026-11-26.md) / [#265](https://github.com/jonathanwardle1992-beep/modwerk/pull/265)
- Remapper clean: [`tempo-dial-clamp-tip-mop297-2026-11-26.md`](tempo-dial-clamp-tip-mop297-2026-11-26.md)
- Protocol: [`peer-ratchet-undo-protocol-mop286-2026-11-26.md`](peer-ratchet-undo-protocol-mop286-2026-11-26.md)
- Ownership tip: [`peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md`](peer-tempo-tspd-spos-ratchet-tip-mop278-2026-11-26.md)
- Hub: [`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#spos-reverse-invert-remapper-tip-mop-299)
