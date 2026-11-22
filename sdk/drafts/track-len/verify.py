"""TRACK LEN -- host notes. Behaviour gates need the ColdFire port + OS."""

print("track-len: unit.s symbols tl_dest_audio, tl_lfo_store, tl_level, tl_off, tl_init, tl_apply")
print("track-len: PMTR index 35 (TLEN); poke count 30→36 when alone")
print("track-len: map 30 PROB, 31 RST, 32 SLIC, 33 SWING, 34 TSPD, 35 TLEN")
print("track-len: manifest detours empty until fill_guards.py runs against local 1.40C")
print("track-len: do not treat this print as a behavioural pass")
