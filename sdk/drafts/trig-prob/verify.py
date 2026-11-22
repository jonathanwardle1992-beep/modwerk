"""TRIG PROB -- host notes. Behaviour gates need the ColdFire port + OS."""

print("trig-prob: unit.s symbols tp_dest_audio, tp_trig, tp_format, tp_level, tp_init, tp_roll")
print("trig-prob: manifest wires 0x4000d042, 0x40006844, 0x4003bf64, poke 0x400d38a8 from fill_guards.py")
print("trig-prob: conflicts mute-modes (trig site) and synth (LFO dest overlap at 0x4000d03e)")
print("trig-prob: do not treat this print as a behavioural pass")
