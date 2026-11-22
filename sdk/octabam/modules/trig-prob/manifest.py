"""TRIG PROB -- per-track trig probability as LFO PMTR destination PROB.

Adds a 0..127 (shown as 0..100%) probability per audio track. Trigs that
would otherwise fire are kept or dropped by a roll against that value.
The live value is the LFO destination word for PMTR = PROB (index 30), so
any audio-track LFO can modulate the percentile with stock DEP, WAVE,
MULT, TRIG, p-locks and scenes.

Panel edit: hold FUNC + TRACK n and turn LEVEL. Default 127 (100%) so
installing the module changes nothing until PROB is lowered or an LFO
targets it.

Stock sites (OS 1.40C; see INVESTIGATION.md):

  0x4000d042  audio LFO engine destination lea (LFO.md §5)
  0x40006844  new-trig voice starter (mute-modes mt_trig class)
  0x400d38a8  audio LFO page PMTR value count (30)
  PMTR label / formatter path for index 30 (measured with fill_guards.py)
  FUNC+TRACK+LEVEL key path (measured with fill_guards.py)

Detours and pokes stay empty until fill_guards.py has been run against a
local original 1.40C extraction: Modwerk refuses stock spans that are not
SHA-256 guarded, and this cloud checkout has no OS file. The linked unit
is complete and position-independent.

Conflicts with mute-modes while both claim the new-trig starter; a
base-owned trig-gate event would let both subscribe. Not listed in
sdk/catalog.json until native packages and evidence exist.
"""

import os

from remix.schema import Category, Proof, Gate, Kind, Linked, Module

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
    proof_note="Source draft: unit assembled in review only; stock_guard spans, "
               "ot_emu and hardware not run. Run modules/trig-prob/fill_guards.py "
               "against local 1.40C before a native build.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(),
    pokes=(),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
