# Trig Prob — MOP-52 audible capture + cycles ceiling

Host: DESKTOP-JH92J0W · Europe/London · 23 November 2026  
Agent: `bc-f2da1cf4-6ceb-51de-87c4-2abf23472e93`  
Source: fork `main` after #28 (`d7f0ef9f1`)

## Keep-safe preflight (after Jon power-cycle)

| Field | Value |
| --- | --- |
| Production base | `6d23e888c47ab959…` |
| Inventory | Mute Modes `73bab3b1…` + screen-off `66166c56…` |
| `missing` | nothing missing |
| Accept | **none** (Undo-only) |

## Twin

| Field | Value |
| --- | --- |
| Out | `modwerk-builds/dev-twin-mop49-2026-11-23` (reused; not flashed) |
| configHash | **`b20f20f14e72a195…`** |
| Package | lea-free contribute `649fc819…` / 764 B |

## Audible path (honest)

Windows Swift `rec` absent. **WDM-KS** PortAudio opens `Line (Elektron Octatrack DPS-1)` at **20 ch** (MAIN+CUE twin layout). MME/DirectSound/WASAPI/dshow failed (channel-format trap after layout switch).

| Capture | Result |
| --- | --- |
| Stopped baseline | peak ≈ 0 |
| PLAY no module (6 s) | peak 0.022, ~2.25 hit/s (50 ms refractory) |
| PLAY + trial, PMTR=PROB (10 s) | peak 0.022, similar rate |
| DEP=0 vs DEP=127 @ PMTR=PROB (8 s each) | **identical** hit rate 2.25/s, same IOI median — no measurable fire-gate change |
| SETUP LCD | PMTR=**PROB**, TRIG=FREE; DEP 0 then 127 confirmed on screen |
| FUNC+TRACK+LEVEL | Attempted; no PROB toast (key path still unwired) |

**Verdict:** USB MAIN capture works. Destination label PROB reconfirmed under Undo. **Audible probability gating remains unproven** (default base 127%; panel path unwired; LFO DEP max did not change observed hit rate). Media: Project store `media/mop52-audible-cycles/`.

## Cycles

| Field | Value |
| --- | --- |
| `cycles.static` | **640** (40 authored × 16 V4 envelope; `tp_trig`+`tp_roll` worst path) |
| `cycles.measured` | **null** |
| `load.*` | **null** |
| `stress.*` | **null** |

**Hard block (ot_emu/cfmeter compose):** `make bus REMIX=test/cfmeter` in `~/.cache/modwerk-upstream/octabam` fails — missing `modules/batch-bugfixes/upstream/octabam-modules/.../manifest.py`. Without a native static-stock image + CF METER, cfmeter.py load rows and ot_emu PC-watch measured stay null. OS 1.40C **is** present on this host; the gap is the incomplete upstream remix checkout / USB-contribute vs remix-module shape.

## Leave

Unit left on RAM twin `b20f20f1…`, inventory `[]`.  
**Jon: power-cycle** to restore flashed Keep (Mute Modes + Screen Off). **No Accept.**

## Not done

- Catalog pin / octabam promote / elemod flash
- Measured cycles / cfmeter load / 60 s stress
- Panel PROB edit (unwired)
- Proven audible fire-gate (low PROB vs 100%)
