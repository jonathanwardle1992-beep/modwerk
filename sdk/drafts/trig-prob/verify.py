"""TRIG PROB -- host notes. Behaviour gates need the ColdFire port + OS."""

print("trig-prob: unit.s symbols tp_trig, tp_lfo_pmtr, tp_level, tp_init, tp_roll")
print("trig-prob: USB runtime.json contributes tp_lfo_pmtr -> ot_lfo_pmtr_dest (order 10)")
print("trig-prob: no alone-sink count/formatter/beq/lea (base owns those after #21/#23/#25)")
print("trig-prob: USB keeps 0x40006844 trig only; dest lea is base mw_lfo_pmtr_dest")
print("trig-prob: conflicts mute-modes (trig site); synth lea overlap resolved by #25")
print("trig-prob: do not treat this print as a behavioural pass")
