"""SEQ RESET -- per-track sequencer playhead reset as LFO PMTR destination RST.

Adds an LFO SETUP PMTR destination, RST (index 31). When an audio-track
LFO writes that destination, a rising edge of the high byte across 64
clears that track's stock step-in-pattern counter (0x800064d0[t]) and its
sub-step divider, so the playhead restarts from the beginning of the
pattern on the next tick. Stock tempo, track speed, swing and length stay
in charge; this module never keeps its own clock.

Panel: hold FUNC + TRACK n and press YES for a one-shot reset (toast
`Tn RST`). Installing the module alone changes nothing until PMTR is set
to RST or the one-shot is used.

Sibling PMTR allocation: 30=PROB (trig-prob), 31=RST (this), 32+=Swing
and later. Alone, count poke is 30->32 with index 30 sunk. A base-owned
LFO-destination table remains the shared fix for the lea/count clash.

Stock sites (OS 1.40C; see INVESTIGATION.md):

  0x4000d042  audio LFO engine destination lea (LFO.md §5)
  0x4000d07a  audio LFO destination store (rising-edge watch)
  0x400d38a8  audio LFO page PMTR value count (30 -> 32)
  PMTR label / formatter path for index 31 (measured with fill_guards.py)
  FUNC+TRACK+YES key path (measured with fill_guards.py)

Detours and pokes stay empty until fill_guards.py has been run against a
local original 1.40C extraction: Modwerk refuses stock spans that are not
SHA-256 guarded, and this cloud checkout has no OS file. The linked unit
is complete and position-independent.

Not listed in sdk/catalog.json until native packages and evidence exist.
"""

import os

from remix.schema import Category, Proof, Gate, Kind, Linked, Module

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")

MODULE = Module(
    name="seq-reset",
    key="SEQ RESET",
    kind=Kind.CF_PATCH,
    doc="Per-track sequencer playhead reset as LFO PMTR destination RST.",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Source draft: unit assembled in review only; stock_guard spans, "
               "ot_emu and hardware not run. Run sdk/drafts/seq-reset/fill_guards.py "
               "against local 1.40C before a native build.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(),
    pokes=(),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
