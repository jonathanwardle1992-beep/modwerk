#!/usr/bin/env python3
"""Print stock_guard() lines for SWING LFO sites from a local 1.40C MAIN OS.

Usage:
  python3 fill_guards.py --os /path/to/section_3_MAIN_OS.bin

Never commits firmware. Paste the printed lines into manifest.py, then run
the native build and module:verify on your machine.
"""

from __future__ import annotations

import argparse
import hashlib
import sys
from pathlib import Path

OS_SHA256 = "164f31224bf61181e3f50e7dec40df9afcae5b16dbf6e4c0d0cc5e986af0a84e"
BASE = 0x40000400

# (name, address, length, note)
# Count / formatter / beq are base-owned after #21/#23 — not in this package.
SITES = (
    ("sw_dest_audio lea+cmpi (USB keeps; base owns after MOP-39)", 0x4000D042, 8, "audio LFO destination lea+cmpi → sw_dest_audio (pad_to=8)"),
    ("sw_after_store", 0x4000D07A, 6, "audio LFO store + next insn → sw_after_store (confirm span)"),
    ("PMTR count midi?", 0x400D4214, 4, "MIDI LFO PMTR count (confirm beside WAVE 0x400d4218)"),
    ("euclid frame (avoid)", 0x4000D562, 6, "post-LFO frame site Euclid owns; prefer store hook"),
)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--os", required=True, type=Path, help="section_3_MAIN_OS.bin")
    args = parser.parse_args()
    raw = args.os.read_bytes()
    digest = hashlib.sha256(raw).hexdigest()
    if digest != OS_SHA256:
        print(f"refusing: OS sha256 {digest} is not original 1.40C ({OS_SHA256})", file=sys.stderr)
        return 1
    print("# Paste into manifest.py (Detour expect= / Poke expect=)")
    print("from remix.stock_guard import stock_guard")
    print()
    for name, addr, length, note in SITES:
        offset = addr - BASE
        if offset < 0 or offset + length > len(raw):
            print(f"# SKIP {name}: outside image")
            continue
        span = raw[offset : offset + length]
        sha = hashlib.sha256(span).hexdigest()
        value = int.from_bytes(span, "big") if length <= 4 else None
        print(f"# {name}: {note}")
        print(f"# bytes {span.hex()} " + (f"u32={value} " if value is not None else "") + f"@ {addr:#x}")
        print(f'stock_guard({addr:#x}, {length}, "{sha}")')
        print()
    print("# Do not wire a private 0x4000d07a detour — base mw_lfo_pmtr_store + contribute after_store (MOP-71).")
    print("# Also locate: PMTR formatter/label table (descriptor A[6] @ 0x400d38d8)")
    print("# and append the SWING label for index 33.")
    print("# Draft PMTR map: 30=PROB, 31=RST, 32=SLIC, 33=SWING; next free ≥ 34.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
