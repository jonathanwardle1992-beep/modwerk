# Track Speed LFO — MOP-71 after_store publish (Undo)

Tip: main after #43 (`e68f5afb…`) + mop71 ABI/publish source  
Twin: RAM `--dev` `5dc7059cb2564384…` (default WinUSB chunk)  
Package: private `db713a22…` / 708 B (tip-matched coexist set)

| Probe | Result |
| --- | --- |
| Keep before | `eb667962…`, 24, Mute Modes + Screen Off |
| Coexist PMTR | **34** (count `0x27`) |
| after_store | non-NULL (`ts_on_store`) |
| Words moved | yes (10 unique) |
| Track scale `+0x51` | **moved** — `0,1,2,3` |
| after_store calls | 25992 (dbg after tspd pass) |
| Undo | `[]` |
| Accept / catalog / elemod | none |

Audible scale / PER-TRACK mode not claimed. See Project store `mop71-peer-after-store`.
