# Micro Timing cycles / performance plan (MOP-228, tip-only)

After mop214 static fill, mop222 stock opens, and mop230 Keep Accept +
reboot **PASS**. **Docs only** — no twin, no Accept, no invented measured
/ load / stress. Cite TEMPO mop213 / PROB mop55 / SPOS mop179 **method
shape** only; never copy their integers into Micro Timing.

Retargeted by [MOP-232 measured/qual gate](measured-qual-publish-gate-mop232-2026-11-25.md):
Keep is **Proven**; measured / load / stress remain the host dig that
blocks catalog. **No USB protocol** from this plan — ot_emu / cfmeter only.

[MOP-233 cloud ceiling](host-measured-blocker-mop233-2026-11-25.md):
plan B–C **not** runnable on the cloud tip host (no MAIN OS / ot_emu
binary). Leave nulls; DESKTOP self-hosted dig is the real next step.

## Goal

Fill [`performance.json`](performance.json) as far as honest evidence
allows, then leave remaining nulls until a host with ot_emu + tip-matched
private package can run PC-watch / cfmeter passes.

## Ordered recipe

### A. Static (done — MOP-214)

See [`cycles-static-mop214-2026-11-25.md`](cycles-static-mop214-2026-11-25.md).

- Assemble `microtiming.s` with `m68k-*-as -mcpu=54455`
- Objdump walk of one LEVEL 64-step rewrite
- `cycles.static = authored_worst × 16`
- **Filled:** static **12720** (795 × 16)

### B. Measured (self-hosted host — leave null until run)

Cloud tip **blocked** ([mop233](host-measured-blocker-mop233-2026-11-25.md)).

PROB / SPOS shape (cite method only):

1. Private tip-matched remix / USB package that links this `microtiming.s`.
2. `ot_emu --mkii` with `--watch-pc` on the LEVEL rewrite path
   (`mt_level` → `mt_apply` → `mt_rewrite` / `mt_steps` — PCs from the
   linked image).
3. Cases: ON GRID; ±23 clamp; audio vs MIDI side; cold vs warm
   `mt_ensure`.
4. Worst event authored + compare to static **795**.
5. Write `cycles.measured`; keep method prose bound to the exact image.

Do **not** invent a measured number to match static.

### C. Load / stress (self-hosted host — leave null)

cfmeter stock-vs-module under matched flood (mop57 / mop179 shape) and
≥60 s stress without hang. Until then leave `load.*` / `stress.*` null
with honest method text in `performance.json` (stalled MOP-214; cloud
ceiling restated MOP-233).

### D. Budget

Optional once measured exists: peer envelope `4790` ≈ 10% of 362.8 µs
frame at 132 MHz. Leave **null** until measured is real. Micro Timing is
LEVEL-event cost, not per-audio-frame — state that in method prose.

## Anti-patterns

| Trap | Why |
| --- | --- |
| Copy TEMPO 624 / SPOS 752 / PROB integers | Invented; wrong hot path |
| Fill measured = static without PC-watch | Forged Proven |
| Claim `perf:audit` green from static alone | Audit requires measured + load + stress |
| Force-list catalog | Pin stays **SHUT** |

## Cross links

- Static dig: [`cycles-static-mop214-2026-11-25.md`](cycles-static-mop214-2026-11-25.md)
- Qual recipe: [`qualification-fill-recipe-mop228-2026-11-25.md`](qualification-fill-recipe-mop228-2026-11-25.md)
- Measured/qual gate: [`measured-qual-publish-gate-mop232-2026-11-25.md`](measured-qual-publish-gate-mop232-2026-11-25.md)
- Cloud ceiling: [`host-measured-blocker-mop233-2026-11-25.md`](host-measured-blocker-mop233-2026-11-25.md)
- Keep gate: [`keep-publish-gate-mop228-2026-11-25.md`](keep-publish-gate-mop228-2026-11-25.md)
- Keep evidence: [`usb-hw-mop230-keep-2026-11-25.md`](usb-hw-mop230-keep-2026-11-25.md)
- Catalog gate: [`catalog-gate-mop225-2026-11-25.md`](catalog-gate-mop225-2026-11-25.md)
