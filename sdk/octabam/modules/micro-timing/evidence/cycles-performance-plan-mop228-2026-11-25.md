# Micro Timing cycles / performance plan (MOP-228, tip-only)

After mop214 static fill, mop222 stock opens, and mop230 Keep Accept +
reboot **PASS**. **Docs only** — no twin, no Accept, no invented measured
/ load / stress. Cite TEMPO mop213 / PROB mop55 / SPOS mop179 **method
shape** only; never copy their integers into Micro Timing.

Retargeted by [MOP-232 measured/qual gate](measured-qual-publish-gate-mop232-2026-11-25.md)
and filled by [MOP-234](otemu-cycles-mop234-2026-11-25.md): Keep is
**Proven**; measured / load / stress **filled**. Qual remains the
catalog blocker. **No USB protocol** from this plan — ot_emu / cfmeter only.

## Goal

Fill [`performance.json`](performance.json) as far as honest evidence
allows. **Done for measured / load / stress (MOP-234).** Budget stays
null (LEVEL-event). Qual separate.

## Ordered recipe

### A. Static (done — MOP-214)

See [`cycles-static-mop214-2026-11-25.md`](cycles-static-mop214-2026-11-25.md).

- Assemble `microtiming.s` with `m68k-*-as -mcpu=54455`
- Objdump walk of one LEVEL 64-step rewrite
- `cycles.static = authored_worst × 16`
- **Filled:** static **12720** (795 × 16)

### B. Measured (**done — MOP-234**)

See [`otemu-cycles-mop234-2026-11-25.md`](otemu-cycles-mop234-2026-11-25.md).
`cycles.measured = 12688` (793 ×16). Worst warm LEVEL rewrite under
ot_emu PC-watch (d2 trampoline; table reset for clamp cases).

### C. Load / stress (**done — MOP-234**)

cfmeter stock-vs-module under matched flood: longest **287.8** / **287.8**
µs; idle 0/0. ≥60 s stress **REACHED** (hangs=0; no Part call).

### D. Budget (**done — MOP-237 owner review**)

Optional peer envelope `4790` ≈ 10% of 362.8 µs frame at 132 MHz does
**not** apply (LEVEL-event; measured **12688** exceeds it). Owner peer
review sets **47900** = full frame @ 132 MHz (10× the cited envelope).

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
