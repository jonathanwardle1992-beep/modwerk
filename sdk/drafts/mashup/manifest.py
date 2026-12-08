"""MASHUP -- a track machine: the track's Flex sample with a cyclic time-stretch, built on AMIGA's.

Stock's FLEX reader plays the sample; the machine's render restarts the reader
every cycle (GRN) where the sample would be at speed SPD, as stock's retrig
restarts a note, with at most a 96-frame crossfade (or none: HARD, ZERO). SRC
holds PTCH, LEN, RTRG, RTIM, SPD and GRN, all lockable; SRC SETUP holds LOOP,
SLIC, STRT, RATE, STR and RPT. START and render show stock a plain FLEX.

No stock code is patched: the machine joins the base's machine list and START
dispatch through runtime.json (ot_machines, ot_machine_starts). A private
prototype: nothing here has run on a unit yet (TESTING.md).
"""

from remix.schema import Category, Gate, Kind, Linked, Module, Proof

MODULE = Module(
    name="mashup",
    key="MASHUP",
    kind=Kind.CF_PATCH,
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Host gate on the engine only; not yet run on a unit or in the emulator (TESTING.md).",
    doc="Track machine: a Flex sample with a cyclic time-stretch, LEN, RTRG, RTIM, SPD and GRN lockable on SRC.",
    linked=(
        Linked("mashup", "modules/mashup/mashup_core.s", cpu="5475", dram=True),
    ),
    gates=(Gate("modules/mashup/verify.py", remix_arg=False),),
)
