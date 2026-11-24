# USB behavioural — track-speed-lfo contribution words (MOP-69)

Date: 24 November 2026 · Europe/London  
Host: DESKTOP-JH92J0W  
Tip: `44414405e` (main after #41)  
Twin: RAM `--dev` `b20f20f14e72a195…` (mop49; default WinUSB chunk)

## Package

| Field | Value |
| --- | --- |
| SHA-256 | `d0999f63259518e1e042d6bdf8e8a9f6120d88ab9a436a3a74ddc066692ab63a` |
| Size | 696 B |
| Planned index | **34** |
| Accept | **none** |

## Observed (Undo-only)

| Probe | Result |
| --- | --- |
| Alone SETUP | hit dial **30** (record index still 34) → resolve miss |
| Coexist | dial **34**; label TSPD; live `wordsPtr` |
| `ts_spd_w[8]` | stayed `0000…` under PLAY |
| Track scale byte `tr+0x51` | unchanged |
| `ts_lfo_store` | still deferred (store site stock) |

## Keep-safe

No Accept. No catalog pin. No elemod flash.  
**ASK JON: power-cycle** after twin leave.

## Media

Project store `media/mop69-lfo-behavioural/`.
