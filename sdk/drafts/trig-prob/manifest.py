"""TRIG PROB -- per-track trig probability as LFO PMTR destination PROB.

Adds a 0..127 (shown as 0..100%) probability per audio track. Trigs that
would otherwise fire are kept or dropped by a roll against that value.
The live value is the LFO destination word for PMTR = PROB (index 30), so
any audio-track LFO can modulate the percentile with stock DEP, WAVE,
MULT, TRIG, p-locks and scenes.

Panel edit (MOP-58): hold FUNC + TRACK n and turn LEVEL. TRACK hold uses
the playmodes site; plain LEVEL uses output-matrix's known prologue at
0x4004eb24 (pad_to=8). Default 127 (100%) so installing the module
changes nothing until PROB is lowered or an LFO targets it.

USB (MOP-40 / MOP-49): runtime.json contributes tp_lfo_pmtr to
ot_lfo_pmtr_dest (order 10). Alone-sink count poke, formatter detour,
SETUP beq nop and dest lea are base-owned after #21/#23/#25; packages that
still poke them verify-reject (MOP-37 / MOP-43 twins).

Kept in the package:

  0x40006844  new-trig voice starter -> tp_trig (mute-modes mt_trig)
  0x40040250  TRACK key held flag -> tp_track_key (playmodes site)
  0x4004eb24  plain LEVEL encoder -> tp_level_enc (pad_to=8)

Base owns 0x4000d042 (mw_lfo_pmtr_dest) and resolves contributed words.
Conflicts with mute-modes (trig) and playmodes (TRACK key). Not listed in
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
    proof_note="Guards filled from local 1.40C. Lea-free contribute after #25. "
               "MOP-58 wires FUNC+TRACK+LEVEL (TRACK 0x40040250 + LEVEL 0x4004eb24 "
               "pad_to=8; DESKTOP stock_guard). MOP-59/60 Undo twin: toast T1 PROB "
               "xx% incl. 00% (USB: TRACK then FUNC); MAIN drop not proven on STATIC "
               "A04 (trig counter frozen). Keep not proven. Conflicts: mute-modes, "
               "playmodes.",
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
        Detour(
            0x40040250,
            stock_guard(0x40040250, 6, "d6c9f1f60272197a17511f496fc19dd21ddd7df5f1f1ec0cab7a16cad60b0609"),
            "unit",
            "tp_track_key",
            "TRACK key held flag for FUNC+TRACK+LEVEL (playmodes pm_track_key class)",
        ),
        Detour(
            0x4004EB24,
            stock_guard(0x4004eb24, 8, "4c0570fc6ef0682508e64de2367e111c27f895b6b78e58c300b3f2e7b8010118"),
            "unit",
            "tp_level_enc",
            "plain LEVEL: FUNC+held TRACK edits PROB (pad_to=8; output-matrix prologue)",
            pad_to=8,
        ),
    ),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
