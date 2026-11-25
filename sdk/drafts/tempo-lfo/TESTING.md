# Tempo LFO testing

### MOP-204 tip scaffold (this pass)

Parked draft under `sdk/drafts/tempo-lfo/`: contribute `ot_lfo_pmtr_dest`
**TEMPO** index **39**, order **100**, `after_store` → `tm_on_store` →
`PROJECT_BPM24` (`0x8000181c`). Hub note in
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md).
Peer conflict lists + `drafts:park-check` updated. **No USB / Accept /
catalog force-list** in this tip. Do not invent Proven.

## Commands and exact revision

Draft on branch `cursor/mop204-tempo-lfo-draft-934b`. Linked `unit.s` is
the tip TEMPO=39 ColdFire unit (lea-free / store-free contribute).

```sh
python3 sdk/drafts/tempo-lfo/fill_guards.py --os ~/.cache/modwerk-native/section_3_MAIN_OS.bin
npm run drafts:park-check
# (optional, local with Elekloader + OS)
# npm run module:doctor -- tempo-lfo
```

`verify.py` only prints readiness notes; it is not a behavioural gate.

## Hardware and audio quality

### Untested — MOP-204 tip scaffold (25 Nov 2026)

No USB twin, Accept, Keep, or audible WAV in this pass. Planned later
(not claimed):

1. Alone Undo contribute → dial max 30 (planned dest 39; same alone-dial
   ABI as peers).
2. Coexist MWMS so dial can reach **39**; peeks on `tm_bpm_w` +
   `PROJECT_BPM24`.
3. Keep-safe Undo WAV A/B for audible tempo motion.
4. Measured cycles / `tests.qualification` before any catalog pin.

Catalog remains **SHUT**.

## Not tested

- USB package build / twin Undo / Keep
- SETUP LCD glyph for TEMPO at index 39
- Audible BPM motion under LFO
- ot_emu / cfmeter cycles
- MIDI LFO / MIDI clock interaction while TEMPO is driven
- Coexistence with TSPD on the same remix (conflict-listed until base
  table + `modules:compat`)
