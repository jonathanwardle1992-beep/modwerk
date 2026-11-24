"""TRIG PROB -- host notes. Behaviour gates need the ColdFire port + OS."""

print("trig-prob: unit.s symbols tp_trig, tp_track_key, tp_level_enc, tp_level, tp_init, tp_roll")
print("trig-prob: USB runtime.json contributes tp_lfo_pmtr -> ot_lfo_pmtr_dest (order 10)")
print("trig-prob: no alone-sink count/formatter/beq/lea (base owns those after #21/#23/#25)")
print("trig-prob: USB sites 0x40006844 trig, 0x40040250 TRACK, 0x4004eb24 LEVEL pad_to=8")
print("trig-prob: conflicts mute-modes (trig), playmodes (TRACK); synth lea overlap resolved by #25")
print(
    "trig-prob: audible PROB still open "
    "(MOP-111 fixture tip; MOP-81/86/90 gates closed)"
)
print("trig-prob: do not treat this print as a behavioural pass")
