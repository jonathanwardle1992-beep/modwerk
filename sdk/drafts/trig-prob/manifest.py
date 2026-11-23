"""TRIG PROB -- per-track trig probability as LFO PMTR destination PROB.

Adds a 0..127 (shown as 0..100%) probability per audio track. Trigs that
would otherwise fire are kept or dropped by a roll against that value.
The live value is the LFO destination word for PMTR = PROB (index 30), so
any audio-track LFO can modulate the percentile with stock DEP, WAVE,
MULT, TRIG, p-locks and scenes.

Panel edit: hold FUNC + TRACK n and turn LEVEL (callable; key path not
wired yet). Default 127 (100%) so installing the module changes nothing
until PROB is lowered or an LFO targets it.

USB (MOP-40 / MOP-49): runtime.json contributes tp_lfo_pmtr to
ot_lfo_pmtr_dest (order 10). Alone-sink count poke, formatter detour,
SETUP beq nop and dest lea are base-owned after #21/#23/#25; packages that
still poke them verify-reject (MOP-37 / MOP-43 twins).

Kept in the package:

  0x40006844  new-trig voice starter -> tp_trig (mute-modes mt_trig)

Base owns 0x4000d042 (mw_lfo_pmtr_dest) and resolves contributed words.
Conflicts with mute-modes while both claim the new-trig starter; a
base-owned trig-gate event would let both subscribe. Not listed in
sdk/catalog.json until packages and evidence exist.
"""

import os

from remix.schema import Category, Detour, Proof, Gate, Kind, Linked, Module
from remix.stock_guard import stock_guard

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")

MODULE = Module(
    name="trig-prob",
    key="TRIG PROB",
    kind=Kind.CF_PATCH,
    doc="Per-track trig probability (0-100%) as LFO PMTR destination PROB.",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Guards filled from local 1.40C. After #25 the package is lea-free "
               "(trig + ot_lfo_pmtr_dest contribute). MOP-43/MOP-49 --dev twins showed "
               "SETUP PMTR=PROB under Undo. Audible PROB and Keep not tested. "
               "Conflicts: mute-modes (trig site).",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(
        Detour(
            0x40006844,
            stock_guard(0x40006844, 6, "27f17790db914b0847a6bd64cfef8523d1910193c6c550577e389ea506a68b94"),
            "unit",
            "tp_trig",
            "new-trig voice starter: probability roll (mute-modes mt_trig class)",
        ),
    ),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
