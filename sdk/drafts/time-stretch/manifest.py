"""TIME STRETCH -- production LFO PMTR destination (index 38).

Production PMTR index restored after the MOP-16 USB evidence stub (which
used a temporary index 31). Destination detour uses the measured
pad_to=8 lea+cmpi pattern rejoining at 0x4000d04a. Alone, the audio PMTR
count grows 30 -> 39 and indices 30..37 sink.

Full draft remains in unit.full.s until store/panel sites are guarded.
Parked under sdk/drafts/; not catalog-listed (no force-list).
"""

import os

from remix.schema import Category, Detour, Proof, Gate, Kind, Linked, Module, Poke
from remix.stock_guard import stock_guard

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")
H = bytes.fromhex

MODULE = Module(
    name="time-stretch",
    key="TIME STRETCH",
    kind=Kind.CF_PATCH,
    doc="TIME STRETCH as LFO PMTR destination TSTR (index 38, pad_to=8 dest stub).",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note=(
        "Guards filled from local 1.40C. MOP-16 USB Undo used temporary "
        "index-31 stub; production index 38 private package Undo OK on "
        "--dev twin a7227df2… (MOP-16/18/22). Package e8d00ee0479fd276… (282 B). Audible "
        "destination / Keep untested. Not catalog-listed."
    ),
    linked=(Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),),
    detours=(
        Detour(
            0x4000D042,
            stock_guard(0x4000D042, 8, "412d91594354e553d2a90677a72a0131603f8dade41cf1ad6c1b73269838c75e"),
            "unit",
            "xs_dest_audio",
            "audio LFO destination lea+cmpi (pad_to=8); PMTR 38 -> linked halfwords; 30..37 sunk",
            pad_to=8,
        ),
    ),
    pokes=(
        Poke(
            0x400D38A8,
            stock_guard(0x400D38A8, 4, "560231689713a5933b6c8ac3e6b2f243730e49e1c6b0c610c41e8e8dad26044c"),
            H("00000027"),
            "audio LFO page PMTR count poke (alone 30 -> 39; owns 38)",
        ),
    ),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
