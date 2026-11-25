# Tempo LFO testing

### MOP-204 tip scaffold

Parked draft under `sdk/drafts/tempo-lfo/`: contribute `ot_lfo_pmtr_dest`
**TEMPO** index **39**, order **100**, `after_store` → `tm_on_store` →
`PROJECT_BPM24` (`0x8000181c`). Hub note in
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md).
Peer conflict lists + `drafts:park-check` updated. **No USB / Accept /
catalog force-list** in the scaffold tip. Do not invent Proven.

## Commands and exact revision

```sh
python3 sdk/drafts/tempo-lfo/fill_guards.py --os ~/.cache/modwerk-native/section_3_MAIN_OS.bin
npm run drafts:park-check
# static cycles (MOP-213)
m68k-linux-gnu-as -mcpu=54455 -o /tmp/tempo-lfo.o sdk/drafts/tempo-lfo/unit.s
m68k-linux-gnu-objdump -d /tmp/tempo-lfo.o
# (optional, local with Elekloader + OS)
# npm run module:doctor -- tempo-lfo
```

`verify.py` only prints readiness notes; it is not a behavioural gate.

## Hardware and audio quality

### MOP-205 USB smoke — SETUP TEMPO + BPM24/words (25 Nov 2026 Europe/London)

Keep tip24. Twin `775d9322…`. Private tip-matched package
`643b46c3…` + coexist MWMS (PROB…TEMPO). Undo only. **No Accept.**

| Gate | Result |
| --- | --- |
| Dial max | **39** |
| SETUP PMTR → TEMPO | **39** |
| Dest `wordsPtr` / `afterStore` | live |
| PLAY `tm_bpm_w` T1 high unique | **16** (`0…63`) |
| PLAY `PROJECT_BPM24` unique | **25** (`720…3912` ≈ 30…163 BPM) |
| Undo | **`[]`** |
| Catalog / Proven / WAV | **SHUT** / not claimed |

Evidence: [`evidence/usb-smoke-mop205-2026-11-25.md`](evidence/usb-smoke-mop205-2026-11-25.md).
Fixture note: first PLAY-only pass was flat unique=1; mop184-shaped
LFO-page max + mid-PLAY wiggle moved words/BPM. `holdTrial` emptied
inventory mid-dig — leave trial active until Undo leave.

### MOP-213 tip publish gates — static cycles + qual hooks (25 Nov 2026)

No USB / Accept. Catalog **SHUT**.

| Gate | Result |
| --- | --- |
| `cycles.static` | **624** (39 authored ×16; `tm_on_store` 25 + `tm_map_bpm24` 14) |
| `cycles.measured` / load / stress | **null** (ot_emu / cfmeter not on this tip host) |
| `tests.qualification` | **Absent** — recipe hooked |
| Proven / WAV / catalog | not claimed / **SHUT** |

Evidence:
[`evidence/usb-cycles-static-mop213-2026-11-25.md`](evidence/usb-cycles-static-mop213-2026-11-25.md),
[`evidence/cycles-performance-plan-mop213-2026-11-25.md`](evidence/cycles-performance-plan-mop213-2026-11-25.md),
[`evidence/qualification-fill-recipe-mop213-2026-11-25.md`](evidence/qualification-fill-recipe-mop213-2026-11-25.md),
[`evidence/catalog-gate-mop213-2026-11-25.md`](evidence/catalog-gate-mop213-2026-11-25.md).
Hub: [MOP-213](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#tempo-lfo-tip-publish-gates-mop-213).

### MOP-226 catalog-gate honesty (25 Nov 2026)

Tip-docs only. No USB / Accept. Restates that USB smoke PASS + static
**624** + qual hooks do **not** open the catalog — measured / WAV /
`tests.qualification` place / pin still **SHUT**. Do not invent Proven.

Evidence:
[`evidence/catalog-gate-mop226-2026-11-25.md`](evidence/catalog-gate-mop226-2026-11-25.md).
Hub: [MOP-226](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#tempo-lfo-catalog-gate-honesty-mop-226).
Current stamp: [MOP-250](#mop-250-audible--keep-tip-25-nov-2026).

### MOP-250 audible + Keep tip (25 Nov 2026)

Tip-docs only. No USB dig claimed. No Accept. Catalog **SHUT**. Index
**39** locked. Audible Keep-safe Undo protocol + Keep Accept protocol
(Jon auth only) tip-ready. Do not invent Proven / WAV / Keep.

| Gate | Result |
| --- | --- |
| Audible WAV fixture tip | Ready — [`next-audible-fixture-mop250-2026-11-25.md`](evidence/next-audible-fixture-mop250-2026-11-25.md) |
| Keep Accept protocol tip | Ready under Jon auth — [`protocol-mop250-keep-usb-2026-11-25.md`](evidence/protocol-mop250-keep-usb-2026-11-25.md); AFK must **not** `device_keep` |
| USB audible / Keep this tip | **Not run** |
| Catalog / Proven | **SHUT** / not claimed |

Evidence:
[`evidence/publishability-gates-hub-mop250-2026-11-25.md`](evidence/publishability-gates-hub-mop250-2026-11-25.md),
[`evidence/catalog-gate-mop250-2026-11-25.md`](evidence/catalog-gate-mop250-2026-11-25.md).
Hub: [MOP-250](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#tempo-lfo-audible-and-keep-tip-mop-250).

### Still open (not claimed)

1. Alone Undo contribute → dial max 30 (ABI check).
2. Keep-safe Undo WAV A/B for audible tempo motion (fixture tip-ready).
3. Keep of Tempo LFO / Accept — needs **Jon Accept auth** (protocol tip-ready).
4. ot_emu `cycles.measured` / cfmeter load / ≥60 s stress.
5. Place `tests.qualification` + owner review (recipe only until then).
6. SETUP LCD glyph OCR for the TEMPO label (panel PNG retained; not OCR'd).

Catalog remains **SHUT**.

## Not tested

- Audible BPM WAV A/B under LFO
- Keep Accept / reboot persistence of Tempo LFO
- ot_emu PC-watch / cfmeter load / stress
- MIDI LFO / MIDI clock interaction while TEMPO is driven
- Coexistence with TSPD on the same remix (conflict-listed until base
  table + `modules:compat`)
- Catalog pin / Accept / Proven / `tests.qualification` place
