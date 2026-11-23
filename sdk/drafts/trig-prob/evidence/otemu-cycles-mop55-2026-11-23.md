# ot_emu measured cycles — trig-prob (MOP-55)

Host: DESKTOP-JH92J0W · Europe/London · 23 November 2026  
Keep-safe: no Accept, no catalog pin, no elemod flash.

## Compose unblock

Upstream checkout `~/.cache/modwerk-upstream/octabam` (HEAD `190f5c45…`) had every
`modules/*/upstream` submodule empty. Registry load of any remix executed
`modules/batch-bugfixes/manifest.py` → `FileNotFoundError` on
`upstream/octabam-modules/batch-bugfixes/manifest.py`.

```text
git submodule update --init --recursive   # WSL Ubuntu
make bus REMIX=test/cfmeter BUILD=90      # → out/mainos_bus.bin 1,133,584 B OK
```

OS 1.40C was already present (`~/.cache/modwerk-native/section_3_MAIN_OS.bin`;
WSL junction under `out/raw/`).

## TRIG PROB measurement image

Private (untracked in upstream cache) remix `test/trig-prob` with module key
`TRIG PROB` linked from `sdk/drafts/trig-prob/unit.s` + a Port-proof manifest
using Modwerk `stock_guard` against the same OS.

```text
make bus REMIX=test/trig-prob BUILD=91
# TRIG PROB: jmp 0x40006844 -> unit:tp_trig 0x40a9567a
```

## ot_emu method

- `ot_emu --mkii --interactive --watch-pc` on every instruction of `tp_roll`+`tp_trig`
  (objdump of `out/platform/runtime/runtime.elf`).
- `callAsMain` passes stack args; the unit wants track in `d0`/`d1`. A DRAM
  trampoline (`moveq #0,d0; jmp tp_roll` at `0x40a98000`) supplies registers.
- Direct `call tp_trig` keep path jumps into stock `TRIG_BACK` (excluded) and is
  not used for the count; suppress path pops stock-saved registers the trampoline
  does not provide.

| PROB | Events | Authored in `tp_roll` |
| --- | ---: | ---: |
| 64 (mid, xorshift) | 64 | **32** (all) |
| 127 (keep) | 8 | 13 |
| 0 (drop) | 8 | 15 |

Worst event: 32 + 8 `tp_trig` wrapper instructions (prologue / `bsr` / epilogue from
the same image) = **40 authored → 640 cycles** at the ×16 envelope. Matches static.

## Still open

- cfmeter `load` stock/module flood rows (compose OK; capture not run)
- 60 s stress flood
- Audible fire-gate (MOP-52)
- LFO peer `performance.json` measured (same recipe; not cheap this pass)
