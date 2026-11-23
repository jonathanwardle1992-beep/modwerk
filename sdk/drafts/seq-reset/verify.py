"""SEQ RESET -- host notes. Behaviour gates need the ColdFire port + OS."""

print("seq-reset: unit.s symbols sr_dest_audio, sr_lfo_store, sr_oneshot, sr_init, sr_lfo_pmtr")
print("seq-reset: USB runtime.json contributes sr_lfo_pmtr -> ot_lfo_pmtr_dest (order 20)")
print("seq-reset: no alone-sink count/formatter/beq (base owns those after #21/#23)")
print("seq-reset: USB keeps 0x4000d042 dest lea; sr_lfo_store deferred")
print("seq-reset: do not treat this print as a behavioural pass")
