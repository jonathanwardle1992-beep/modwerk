"""TIME STRETCH -- host notes. Behaviour gates need the ColdFire port + OS."""

print("time-stretch: unit.s symbols xs_dest_audio, xs_after_store, xs_publish, xs_sync, xs_init")
print("time-stretch: PMTR index 38 (TSTR); poke count 30→39 when alone")
print("time-stretch: map 30 PROB, 31 RST, 32 SLIC, 33 SWING, 34 TSPD, 35 TLEN, 36 PHAS, 37 SPOS, 38 TSTR")
print("time-stretch: live TSTR at 0x80000830+72·t+4; modes 0..3 (OFF/AUTO/NORM/BEAT)")
print("time-stretch: manifest detours empty until fill_guards.py runs against local 1.40C")
print("time-stretch: do not treat this print as a behavioural pass")
