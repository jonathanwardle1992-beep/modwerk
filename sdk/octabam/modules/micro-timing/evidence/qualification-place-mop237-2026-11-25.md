# Place `tests.qualification` (MOP-237 — mop235/236 recipe §G)

Jon-authorized **owner review (G)** after mop236 stop. Tip-docs only.
Catalog **SHUT**. No Accept. No twin / lifecycle. No
`sdk/catalog.json` force-list. Do **not** invent Proven beyond cited
Keep mop230, measured **12688** / load / stress mop234, and the named
battery table.

Cite recipe A–G in
[`qualification-fill-recipe-mop228-2026-11-25.md`](qualification-fill-recipe-mop228-2026-11-25.md)
and
[`qualification-gate-mop235-2026-11-25.md`](qualification-gate-mop235-2026-11-25.md).

## A–G (this place)

| Step | Result |
| --- | --- |
| A Preconditions | Ready — `TESTING.md` + evidence; static **12720**; measured **12688** + load/stress; screenshots in-repo |
| B Identity | **Filled** — `sourceSha256` recomputed; `imageSha256` = Keep tip package `53a3e55d…` (mop25/230 Proven; QLR/USB-package binding); `evidenceRevision` = tip git SHA (40 chars; replaces invalid 64-char package digest misuse) |
| C ColdFire cycles | **Filled** — worstCase/maxConfiguration **12688**; method emulator → [`performance.json`](performance.json) |
| Budget | **Owner-reviewed** — **47900** = full 362.8 µs frame @ 132 MHz (10× the cited 4790 peer envelope). 10% envelope does **not** apply: LEVEL-event, not per-audio-frame (mop234 / cycles plan). Measured **12688** < **47900** |
| D Memory | **Filled from Proven named sizes** — battery **2048** + magic **4** = **2052** sharedBytes (`cpu-ram`). Package file **2978** B cited as Keep digest size only — **not** tip-wired as a linked-image flash region (unmeasured; limitation) |
| E Hardware functional | **Filled** — `kind: "functional"` / `status: "reported"` citing mop25–222 Undo digs, mop230 Keep Accept + reboot, mop234 emulator stress/load as prior |
| F Docs / screenshots | Paths in-repo (`media/ot-micro-t.png`, `media/ot-rec-trg.png`) |
| G Place + owner review | **Placed** — Jon AUTHORIZES owner-review (G). Object in `octamod.module.json` + `qualification.example.json` |

## Proven evidence used (no inventions)

| Piece | Source |
| --- | --- |
| Cycles measured **12688** / load 287.8/287.8 / stress REACHED | [mop234](otemu-cycles-mop234-2026-11-25.md) / [`performance.json`](performance.json) |
| Static **12720** | [mop214](cycles-static-mop214-2026-11-25.md) |
| Keep Accept + reboot | [mop230](usb-hw-mop230-keep-2026-11-25.md) |
| Package `53a3e55d…` / **2978** B | mop25 / mop230 |
| Battery 2048 + magic 4 | octamod / TESTING named (`0x100f9000`–`0x100f97ff` + `0x100f8ffc`) |
| Budget **47900** | Owner peer review on cited frameUs **362.8** × 132 MHz full-frame (plan peer envelope 4790 ×10) |
| LEVEL / Shape / stock opens | mop207 / 210 / 215 / 220 / 222 |

## What this tip does **not** claim

- Catalog pin / force-list / migrate to `sdk/octabam/modules/`
- Linked-image flash/code byte map (package file ≠ linked unit)
- Chip wall-clock timing (emulator instruction counts)
- New Accept / twin / lifecycle
- Detailed hardware check pass marks (functional report only)

## Cross links

- Gate (prior stop): [`qualification-gate-mop235-2026-11-25.md`](qualification-gate-mop235-2026-11-25.md)
- Recipe: [`qualification-fill-recipe-mop228-2026-11-25.md`](qualification-fill-recipe-mop228-2026-11-25.md)
- Keep: [`usb-hw-mop230-keep-2026-11-25.md`](usb-hw-mop230-keep-2026-11-25.md)
- Measured: [`otemu-cycles-mop234-2026-11-25.md`](otemu-cycles-mop234-2026-11-25.md)
- Field reference: [MODULE_QUALIFICATION.md](../../../../docs/MODULE_QUALIFICATION.md)
