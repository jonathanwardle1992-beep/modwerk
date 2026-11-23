"""SLICE NUM — lea+cmpi pad_to=8 + PMTR count wired for private USB evidence."""
import os
from remix.schema import Category, Detour, Proof, Gate, Kind, Linked, Module, Poke
from remix.stock_guard import stock_guard
_HERE = os.path.relpath(os.path.dirname(os.path.realpath(__file__))).replace("\\", "/")
H = bytes.fromhex
MODULE = Module(
    name="slice-num",
    key="SLICE NUM",
    kind=Kind.CF_PATCH,
    doc="SLICE NUM LFO PMTR draft (USB load evidence stub, pad_to=8).",
    category=Category.MACHINES,
    author="jonathanwardle1992-beep",
    author_url="https://github.com/jonathanwardle1992-beep",
    proof=Proof.UNTESTED,
    proof_note="Guards filled from local 1.40C; private USB RAM trial+Undo on base 6d23e888… (22 Nov 2026). Dest pad_to=8 stub (own index 31). Audible SLIC unproven; production index 32 deferred; no force-list.",
    linked=(Linked("unit", f"{_HERE}/unit.s", cpu="5475", dram=True),),
    detours=(
        Detour(
            0x4000D042,
            stock_guard(0x4000D042, 8, "412d91594354e553d2a90677a72a0131603f8dade41cf1ad6c1b73269838c75e"),
            "unit",
            "sn_dest_audio",
            "audio LFO destination lea+cmpi (pad_to=8); PMTR 31 -> sn_dest_audio_w[track]; 30 sunk",
            pad_to=8,
        ),
    ),
    pokes=(
        Poke(
            0x400D38A8,
            stock_guard(0x400D38A8, 4, "560231689713a5933b6c8ac3e6b2f243730e49e1c6b0c610c41e8e8dad26044c"),
            H("00000020"),
            "audio LFO page PMTR count poke (evidence 32)",
        ),
    ),
    gates=(Gate(f"{_HERE}/verify.py", remix_arg=False),),
)
