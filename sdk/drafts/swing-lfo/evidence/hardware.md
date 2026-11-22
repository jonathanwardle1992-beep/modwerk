# Swing LFO — hardware evidence

**Status:** no module RAM trial on this draft.

## Why no trial yet

1. **No original OS 1.40C** in this cloud checkout, so `fill_guards.py` cannot
   produce SHA-256 stock guards, detours stay empty, and no native/browser
   package exists to `device_review` / `device_trial`.
2. **This agent VM has no USB Octatrack interface** (`lsusb` / `/dev/ttyACM*`
   absent; `pyusb` not installed). A connected unit on the owner’s desk is
   not reachable from this process without a bridge socket or an accepted
   remote session, and writes still need a buildable package.

## Safe plan once packages exist

1. Build with filled guards; import USB package (still **not** catalog-listed
   for public download until evidence is accepted).
2. Start USB bridge + MCP with `--allow-device-writes`.
3. `device_status` → `device_review({moduleIds:["swing-lfo"]})` →
   `device_trial` → observe LFO→SWING → **`device_undo`** (no Keep).
4. Record base identity, package hash, self-test result, Undo restoration.

Do not flash a card image or Keep for this experimental draft unless the
owner explicitly authorizes it.
