"""TRACK LEN -- track/pattern length as LFO PMTR destination TLEN.

Adds a per-audio-track length word that stock LFOs can write through
PMTR = TLEN (index 35). When apply is armed for a track, the live high
byte maps to length 1..64 and is written into the playing pattern:
PER TRACK scale mode uses the track record +0x50; NORMAL mode writes the
shared pattern length at +0x8e53. Default off: installing the module
alone leaves stock lengths unchanged.

Panel: hold FUNC + TRACK n and turn LEVEL to set TLEN and enable
(toast Tn TLEN nn). Hold FUNC + TRACK n and press NO to restore the
saved length and disable (toast Tn TLEN OFF).

PMTR index assignment (draft family):

  stock destinations .......... 0..29
  PROB ........................ 30
  RST ......................... 31
  SLIC ........................ 32
  SWING ....................... 33
  TSPD ........................ 34
  Track Len (this) TLEN ....... 35  (>=35)

Alone, this module pokes the audio PMTR count 30 → 36 so index 35 is
reachable (30..34 stay vacant unless sibling modules fill them). Two or
more custom PMTR destinations cannot each own the count poke and the
destination lea at 0x4000d042: a base-owned PMTR-extension table is the
required follow-up before catalogue coexistence.

Stock sites (OS 1.40C; see INVESTIGATION.md):

  0x4000d042  audio LFO engine destination lea (LFO.md §5)
  0x4000d07a  LFO store halfword (provisional; confirm with fill_guards)
  0x400d38a8  audio LFO page PMTR value count (30 → 36)
  PMTR label / formatter path for index 35 (measured with fill_guards.py)
  FUNC+TRACK+LEVEL and FUNC+TRACK+NO key paths (measured with fill_guards.py)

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
    name="track-len",
    key="TRACK LEN",
    kind=Kind.CF_PATCH,
    doc="Track/pattern length as LFO PMTR destination TLEN (index 35).",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Source draft: unit assembled in review only; stock_guard spans, "
               "ot_emu and hardware not run. Run sdk/drafts/track-len/fill_guards.py "
               "against local 1.40C before a native build.",
    linked=(
        Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),
    ),
    detours=(),
    pokes=(),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
