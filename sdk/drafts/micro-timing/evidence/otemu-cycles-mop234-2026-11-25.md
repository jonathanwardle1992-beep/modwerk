# ColdFire cycles measured / cfmeter dig (MOP-234)

Host: DESKTOP · Europe/London · 25 November 2026  
Resume of disconnected DESKTOP dig `bc-4f61c9ba…`. Catalog **SHUT**.
No Accept. No Proven invent. Qual still Open.

| Check | Result |
| --- | --- |
| Keep tip24 / Accept | unchanged — mop230 Keep **PASS** cited only |
| `cycles.static` | **12720** (795 ×16, MOP-214) |
| `cycles.measured` | **12688** (793 authored ×16; warm LEVEL rewrite) |
| `cycles.budget` | **null** — LEVEL-event cost, not per-audio-frame; leave until owner peer review |
| cfmeter load | stock longest **287.8** µs / module **287.8** µs; idle **0.0** / **0.0** |
| ≥60 s stress | **REACHED** 170,887 frames; hangs=0; watch-pc 191,960 |
| Catalog | **SHUT** |

## Measured (ot_emu PC-watch)

Private remix `test/micro-timing` BUILD=96 → `micro-timing-bus.bin`
(1112560 B). Card-backed SPOS project (`mt.img` staged as `/tmp/mop234/spos.img`
for fast LOAD). Trampoline at `0x40a98000`:

`moveq #<imm>,d2 ; jmp mt_apply` (`0x74xx 4ef9 400d6cda`)

Prior dig used `moveq` into **d1** (`0x72xx`) — later events kept a stale
`d2` and early-exited at `mt_apply` when clamped value == table byte
(782 then 41…). Fixed to **d2**; optional `MT_TABLE[0]` poke to 0 before
each clamp event. Warm magic `0x4d54494d` at `0x100f8ffc` before calls.
`--watch-pc` on 104 apply-path PCs (`mt_current`…`mt_dirty`); add
`mt_level` authored **10** from the same linked image.

| Case | Events | Apply-path / event | + mt_level | ×16 cycles |
| --- | ---: | ---: | ---: | ---: |
| rewrite_alt23 (±23) | 8 | **782** (all full) | 792 | 12672 |
| rewrite_reset23 (+23 + table reset) | 6 | **782** | 792 | 12672 |
| clamp_pm40 (±40 + table reset) | 6 | **782–783** | **793** | **12688** |
| ongrid (d2=0) | 4 | 7 | 17 | 272 |
| cold_then_warm (magic cleared) | 2 | 2322 / 41 | — | one-shot init; **not** LEVEL bound |

Worst warm LEVEL rewrite = **793** authored → **12688** cycles.
Static walk was **795** (MOP-214); Δ −2 authored on the linked image
(branch/watch coverage), not forged equality.

## Load (CF METER page-2 watch-mem)

Stock `test/cfmeter-port` BUILD=92 vs module
`test/cfmeter-micro-timing` BUILD=97. Same 33,075-frame / ~3,000
three-byte/s + clock 240 BPM flood. Decoder:
`decode-page2-watch.py` on lane `0x80000a40` (sample on k-write).

| Image | isr max (4 cycles) | longest | idle % |
| --- | --- | ---: | ---: |
| Stock | 266.1 / 279.5 / 287.8 / 266.8 | **287.8** | 0.00 |
| Module | 266.1 / 279.5 / 287.8 / 266.8 | **287.8** | 0.00 |

Δ ISR **0.0** µs under this flood (LEVEL not swept). Port period slot
~725 µs — noted, not used as `frameUs` (keep **362.8**).

## Stress

≥60 s / 170,887 frames, mop57-shaped flood + STOP/START holds at
7/22/37/52 s. **No** Part `callAsMain` (mop179 ILLEGAL / mop181 lesson).
Ended **REACHED**; MIDI IN queued **0**; MIDI OUT **3** bytes; watch-pc
total **191,960**. hangs=0; stuckNotes=0; dropped=0.

## What this dig does **not** claim

- Chip timing (emulator instruction counts ≠ ColdFire wall time).
- That measured must equal static **12720**.
- `tests.qualification` place or owner review.
- Catalog pin / Accept / Proven invent.

## Leave

Catalog **SHUT**. Qual still **Open**. Private artifacts under
`modwerk-builds/mop234-mt-cycles-measured/` (not committed).

## Cross links

- Plan: [cycles-performance-plan-mop228-2026-11-25.md](cycles-performance-plan-mop228-2026-11-25.md)
- Static: [cycles-static-mop214-2026-11-25.md](cycles-static-mop214-2026-11-25.md)
- Cloud ceiling: [host-measured-blocker-mop233-2026-11-25.md](host-measured-blocker-mop233-2026-11-25.md)
- Keep: [usb-hw-mop230-keep-2026-11-25.md](usb-hw-mop230-keep-2026-11-25.md)
- Record: [performance.json](performance.json)
