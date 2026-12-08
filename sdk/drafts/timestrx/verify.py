#!/usr/bin/env python3
"""Timestrx's gate: the engine in timestrx.c (cycle, stretch, retrig, crossfade, ZERO) compiled for the host,
the generated unit against its source, and the cycle scheduler's model test.

    python3 -B verify.py            # needs cc; m68k-elf-gcc for the generated-unit check

It checks the engine only. The START and render glue, the page and the machine list need the base:
the emulator or a unit (TESTING.md).
"""
import ctypes
import math
import pathlib
import shutil
import subprocess
import sys
import tempfile

HERE = pathlib.Path(__file__).resolve().parent
failed = []


def check(name, ok, detail=''):
    print(('[PASS] ' if ok else '[FAIL] ') + name + (f': {detail}' if detail and not ok else ''))
    if not ok:
        failed.append(name)


U32, I32 = ctypes.c_uint32, ctypes.c_int32


class Voice(ctypes.Structure):
    _fields_ = [(n, U32) for n in ('rest', 'left', 'rem', 'back', 'pos', 'window', 'grain', 'played', 'since', 'got',
                                   'first', 'length', 'sample', 'flags', 'origin', 'end')] + [
        ('last', I32 * 2), ('off', I32 * 2)] + [(n, U32) for n in (
            'fade', 'jump', 'tail', 'down', 'xk', 'xlen', 'xstep', 'xnext')] + [
        ('page', ctypes.c_void_p), ('pfirst', U32), ('pcount', U32), ('slice', U32), ('strt', U32),
        ('repeat', U32), ('heard', U32), ('reader', U32)]


LOCATE = ctypes.CFUNCTYPE(ctypes.c_size_t, ctypes.c_void_p, U32, ctypes.POINTER(U32), ctypes.POINTER(U32))


class Sample(ctypes.Structure):
    _fields_ = [('locate', LOCATE), ('ctx', ctypes.c_void_p), ('frames', U32), ('bytes', U32), ('channels', U32)]


KEEP, OVER, NONE = -1, -2, 0xffffffff
STR_ON, STR_HARD, STR_ZERO = 1, 4, 5
ANCH, ROLL = 0, 1
FS = 44100

cc = shutil.which('cc') or shutil.which('gcc')
if not cc:
    sys.exit('[FAIL] no host C compiler (cc or gcc) for the engine gate')

with tempfile.TemporaryDirectory() as tmp:
    so = pathlib.Path(tmp) / 'timestrx.so'
    subprocess.run([cc, '-O2', '-shared', '-fPIC', '-DTSX_HOST', '-o', str(so), str(HERE / 'timestrx.c')], check=True)
    lib = ctypes.CDLL(str(so))
    for f in ('tsx_cycle', 'tsx_zero', 'tsx_strt', 'tsx_frame'):
        getattr(lib, f).restype = U32
    for f in ('tsx_stretch', 'tsx_retrig'):
        getattr(lib, f).restype = I32

    def note(window):
        v = Voice()
        lib.tsx_note(ctypes.byref(v), window)
        return v

    # GRN is AMIGA's scale; a run of retrig repeats clamps a longer cycle to their spacing.
    v = note(100000)
    check('GRN 0, 64 and 127 are 96, 1120 and 4128 samples',
          [lib.tsx_cycle(ctypes.byref(v), g) for g in (0, 64, 127)] == [96, 1120, 4128])
    v.repeat = 1000
    check('repeats 1000 samples apart clamp GRN 127 to 1000', lib.tsx_cycle(ctypes.byref(v), 127) == 1000)
    check('...and never shorter than GRN 0 asks', lib.tsx_cycle(ctypes.byref(v), 0) == 96)
    v.repeat = 5
    check('a cycle is at least 16 samples', lib.tsx_cycle(ctypes.byref(v), 127) == 16)

    def run(spd, grn, n, pitch=1.0, str_=STR_ON, window=FS * 4):
        """Play n output samples, 16 a call; stock's reader reads pitch frames a sample. Returns the voice and restarts."""
        v, restarts, frac = note(window), [], 0.0
        for _ in range(n // 16):
            frac += 16 * pitch
            src = int(frac); frac -= src
            at = lib.tsx_stretch(ctypes.byref(v), 16, src, spd, grn, 0)
            if at == OVER:
                break
            if at >= 0:
                restarts.append(at)
                lib.tsx_seek(ctypes.byref(v), at, at + 1000, 0, str_)
        return v, restarts

    v, r = run(64, 64, FS)
    check('SPD 64 at the sample\'s own pitch restarts nothing', r == [], r[:4])
    check('...and rests (plain FLEX playback)', v.rest == 1)
    v, r = run(32, 64, FS)
    check('SPD 32 restarts once a cycle', len(r) > 30, len(r))
    check('SPD 32 moves through the sample at half speed', abs((v.pos >> 6) - FS // 2) < 64, v.pos >> 6)
    v, r = run(64, 64, FS, pitch=2.0)
    check('an octave up at SPD 64 keeps the length', abs((v.pos >> 6) - FS) < 64 and len(r) > 30, (v.pos >> 6, len(r)))

    # The splice: at most 96 frames of crossfade (half the last cycle when shorter), none for HARD and ZERO.
    v = note(FS)
    v.xnext = 2064
    lib.tsx_seek(ctypes.byref(v), 100, 5000, 0, STR_ON)
    check('ON crossfades at most 96 frames, not half a cycle', v.xlen == 96, v.xlen)
    v.xlen = 0; v.xnext = 4
    lib.tsx_seek(ctypes.byref(v), 100, 5000, 0, STR_ON)
    check('...and at least 16', v.xlen == 16, v.xlen)
    for mode, name in ((STR_HARD, 'HARD'), (STR_ZERO, 'ZERO')):
        v = note(FS); v.xnext = 2064; v.fade = 7
        lib.tsx_seek(ctypes.byref(v), 100, 5000, 0, mode)
        check(f'{name} splices with no crossfade or declick', v.xlen == 0 and v.jump == 0 and v.fade == 0)
    v = note(FS)
    lib.tsx_seek(ctypes.byref(v), 100, NONE, 0, STR_ON)
    check('ON without a readable sample declicks instead', v.jump == 1 and v.xlen == 0)

    # The crossfade itself: the old grain fades into the new one within xlen frames, and the rest is left alone.
    frames = 4096
    tone = [round(12000 * math.sin(2 * math.pi * 1500.7 * n / FS)) for n in range(frames)]
    pcm = bytearray()
    for s in tone:
        pcm += (s & 0xffff).to_bytes(2, 'big') * 2
    buf = ctypes.create_string_buffer(bytes(pcm), len(pcm))
    sample = Sample(LOCATE(), ctypes.cast(buf, ctypes.c_void_p), frames, 2, 2)
    v = note(frames); v.xnext = 2064
    lib.tsx_seek(ctypes.byref(v), 0, 2000, 0, STR_ON)
    a = (I32 * 256)(*([0x10000000] * 256))
    lib.tsx_cross(ctypes.byref(v), a, 128, ctypes.byref(sample))
    check('the crossfade starts on the old grain', a[0] >> 16 == tone[2000], (a[0] >> 16, tone[2000]))
    check('...and leaves the new grain alone after 96 frames', all(a[2 * k] == 0x10000000 for k in range(96, 128)) and v.xlen == 0)

    # ZERO lands on the nearest rising zero crossing, within its window.
    v = note(frames)
    pairs = [(f, lib.tsx_zero(ctypes.byref(v), ctypes.byref(sample), f, 32)) for f in range(200, 3800, 97)]
    check('ZERO restarts on a rising zero crossing within 32 frames',
          all(abs(z - f) <= 32 and tone[z - 1] < 0 <= tone[z] for f, z in pairs), pairs[:4])
    check('ZERO\'s window is at most 32 frames either side',
          abs(lib.tsx_zero(ctypes.byref(v), ctypes.byref(sample), 1000, 500) - 1000) <= 32)

    # Retrigs: ANCH starts every repeat from the note's start, ROLL from where the stretch has got to.
    v = note(FS * 4)
    v.pos = 5000 << 6; v.heard = 5512; v.since = 300
    check('ANCH restarts a repeat at the note\'s start', lib.tsx_retrig(ctypes.byref(v), ANCH) == 0 and v.pos == 0)
    check('...and the repeats\' spacing clamps the cycle', v.repeat == 5512 and v.heard == 0 and v.since == 0)
    v = note(FS * 4)
    v.pos = 5000 << 6; v.heard = 5512
    check('ROLL restarts a repeat where the stretch had got to', lib.tsx_retrig(ctypes.byref(v), ROLL) == 5000 and v.pos == 5000 << 6)

    # The developer's first proof, on the engine: four repeats of 1/16 at 120 BPM, SPD 32, ANCH: identical restarts.
    def repeats(rpt):
        v, out, seen = note(FS * 4), [], []
        for k in range(4):
            if k:
                at = lib.tsx_retrig(ctypes.byref(v), rpt)
                lib.tsx_seek(ctypes.byref(v), max(at, 0), NONE, 0, STR_HARD)
                seen.append(at)
            restarts = []
            for _ in range(5512 // 16):
                at = lib.tsx_stretch(ctypes.byref(v), 16, 16, 32, 127, 0)
                if at >= 0:
                    restarts.append(at)
                    lib.tsx_seek(ctypes.byref(v), at, NONE, 0, STR_HARD)
            out.append(restarts)
        return out, seen
    out, seen = repeats(ANCH)
    check('RTRG 4, RTIM 1/16, SPD 32, ANCH: four identical half-speed repeats',
          seen == [0, 0, 0] and out[1] == out[2] == out[3] and out[1], (seen, [r[:3] for r in out]))
    out, seen = repeats(ROLL)
    check('...ROLL: each repeat goes on from the last', seen == sorted(seen) and seen[0] > 0 and seen[1] > seen[0], seen)

    # An unsliced restart goes through STRT, 1/32768 of the sample: it lands at most two STRT steps early, never late
    # (9 frames on a 4-second sample). So ZERO on a long unsliced sample lands near a crossing, not on it.
    errors = [f - lib.tsx_frame(lib.tsx_strt(f, 176400), 176400) for f in range(0, 176400, 97)]
    check('STRT round trip lands at most two STRT steps early, never late', 0 <= min(errors) and max(errors) <= 2 * 176400 // 32768,
          (min(errors), max(errors)))

# The generated unit matches its source (needs the ColdFire compiler).
if shutil.which('m68k-elf-gcc'):
    r = subprocess.run([sys.executable, '-B', str(HERE / 'generate.py'), '--check'], capture_output=True, text=True)
    check('timestrx_core.s matches timestrx.c', r.returncode == 0, (r.stdout + r.stderr).strip())
else:
    print('[SKIP] timestrx_core.s against timestrx.c: no m68k-elf-gcc')

# The cycle scheduler's reference model.
r = subprocess.run([sys.executable, '-B', str(HERE / 'test_timestrx.py')], capture_output=True, text=True)
check('the model test (test_timestrx.py)', r.returncode == 0, r.stderr.strip()[-400:])

if failed:
    sys.exit(f'{len(failed)} failed: ' + ', '.join(failed))
print('all passed')
