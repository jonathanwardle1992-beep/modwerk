"""TRACK SPEED LFO -- host notes. Behaviour gates need the ColdFire port + OS."""

print("track-speed-lfo: unit.s symbols ts_dest_audio, ts_after_store, ts_publish, ts_sync, ts_init")
print("track-speed-lfo: PMTR index 34 (TSPD); map 30 PROB / 31 RST / 32 SLIC / 33 SWING")
print("track-speed-lfo: indices 30..33 sunk when this module alone grows the count to 35")
print("track-speed-lfo: manifest detours empty until fill_guards.py runs against local 1.40C")
print("track-speed-lfo: do not treat this print as a behavioural pass")
