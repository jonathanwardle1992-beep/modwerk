# Swing LFO — MOP-71 after_store publish (Undo)

Tip: main after #43 (`e68f5afb…`) + mop71 ABI/publish source  
Twin: RAM `--dev` `5dc7059cb2564384…` (default WinUSB chunk)  
Package: private `8b0a0b1f…` / 704 B (tip-matched coexist set)

| Probe | Result |
| --- | --- |
| Keep before | `eb667962…`, 24, Mute Modes + Screen Off |
| Coexist PMTR | **33** (count `0x27`) |
| after_store | non-NULL (`sw_on_store`) |
| Words moved | yes (12 unique) |
| Track swing `+0x52` | **moved** — `0,2,6,16,20,30` |
| after_store calls | 12984 (dbg) |
| Undo | `[]` |
| Accept / catalog / elemod | none |

Audible swing timing not claimed. See Project store `mop71-peer-after-store`.
