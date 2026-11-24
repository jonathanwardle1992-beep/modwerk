# USB behavioural — swing-lfo contribution words (MOP-69)

Date: 24 November 2026 · Europe/London  
Host: DESKTOP-JH92J0W  
Tip: `44414405e` (main after #41)  
Twin: RAM `--dev` `b20f20f14e72a195…` (mop49; default WinUSB chunk)

## Package

| Field | Value |
| --- | --- |
| SHA-256 | `daf3bfbdac840df6cc6ad9eacbb845cbe57a942f78d80af7368f57159fb2cb2d` |
| Size | 696 B |
| Planned index | **33** |
| Accept | **none** |

## Observed (Undo-only)

| Probe | Result |
| --- | --- |
| Alone SETUP | hit dial **30** (record index still 33) → resolve miss |
| Coexist count | `0x27`; dial **33**; label SWING; live `wordsPtr` |
| LFO window under PMTR=33 | moving (23 unique samples; engine alive) |
| `sw_swing_w[8]` | stayed `0000…` (30–40 samples on SETUP + PLAY) |
| Track swing byte `tr+0x52` | unchanged |
| Store `@0x4000d07a` | stock `328053af0004` (after_store unwired) |

## Keep-safe

No Accept. No catalog pin. No elemod flash.  
Unit left on RAM twin — **ASK JON: power-cycle**.

## Media

Project store `media/mop69-lfo-behavioural/` (alone runs, depth, coexist-words, resolve-diag).
