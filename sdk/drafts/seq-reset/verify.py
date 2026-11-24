"""SEQ RESET -- host notes. Behaviour gates need the ColdFire port + OS."""

print(
    "seq-reset: unit.s symbols sr_on_store, sr_lfo_store (legacy helper), "
    "sr_oneshot, sr_init, sr_lfo_pmtr; do not private-detour 0x4000d07a (MOP-72)"
)
print("seq-reset: USB runtime.json contributes sr_lfo_pmtr -> ot_lfo_pmtr_dest (order 20)")
print("seq-reset: no alone-sink count/formatter/beq (base owns those after #21/#23)")
print(
    "seq-reset: lea-free after MOP-61; base owns 0x4000d042 and 0x4000d07a; "
    "audible RST still open (MOP-108 fixture tip; MOP-84 gate closed)"
)
print("seq-reset: do not treat this print as a behavioural pass")
