"""SEQ POS -- sequencer position as LFO PMTR destination SPOS (index 37).

Production PMTR index restored after the MOP-16 USB evidence stub (which
used a temporary index 31). Destination detour uses the measured
pad_to=8 lea+cmpi pattern rejoining at 0x4000d04a. Alone, the audio PMTR
count grows 30 -> 38 and indices 30..36 sink.

Address-mode step remap and FUNC+TRACK panel paths stay in unit.full.s
until their stock_guard spans are wired. Parked under sdk/drafts/; not
catalog-listed (no force-list).
"""

import os

from remix.schema import Category, Detour, Proof, Gate, Kind, Linked, Module, Poke
from remix.stock_guard import stock_guard

_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")
H = bytes.fromhex

MODULE = Module(
    name="seq-pos",
    key="SEQ POS",
    kind=Kind.CF_PATCH,
    doc="Sequencer position as LFO PMTR destination SPOS (index 37, pad_to=8).",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note=(
        "Guards filled from local 1.40C. Private USB RAM trial+Undo on base "
        "6d23e888… (22 Nov 2026) used a temporary index-31 pad_to=8 stub; "
        "production SPOS index is 37. Audible address-mode / Keep untested. "
        "Not catalog-listed."
    ),
    linked=(Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),),
    detours=(
        Detour(
            0x4000D042,
            stock_guard(0x4000D042, 8, "412d91594354e553d2a90677a72a0131603f8dade41cf1ad6c1b73269838c75e"),
            "unit",
            "sp_dest_audio",
            "audio LFO destination lea+cmpi (pad_to=8); PMTR 37 -> sp_pos_w[track]; 30..36 sunk",
            pad_to=8,
        ),
    ),
    pokes=(
        Poke(
            0x400D38A8,
            stock_guard(0x400D38A8, 4, "560231689713a5933b6c8ac3e6b2f243730e49e1c6b0c610c41e8e8dad26044c"),
            H("00000026"),
            "audio LFO page PMTR count poke (alone 30 -> 38; SPOS owns 37)",
        ),
    ),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
