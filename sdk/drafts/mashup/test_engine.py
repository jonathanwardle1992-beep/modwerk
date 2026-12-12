"""MASHUP's C stretch engine (engine.c) on the host, against the developer's model (mashup_model.py).

Builds engine.c into a shared library with the host's cc and drives it as the render glue will: calls of 16 output
samples, a repeat every RTIM, the fade mixed into each call. Run: python3 -B test_engine.py
"""

from __future__ import annotations

import ctypes as C
import math
import os
import subprocess
import tempfile
import unittest

import mashup_model as M

HERE = os.path.dirname(os.path.abspath(__file__))
FS = 44100


class Engine(C.Structure):
    _fields_ = [("first", C.c_int32), ("last", C.c_int32), ("anchor", C.c_int32), ("place", C.c_int32),
                ("reader", C.c_int32), ("place_f", C.c_uint16), ("reader_f", C.c_uint16), ("speed", C.c_int32),
                ("cycle", C.c_uint16), ("since", C.c_uint16), ("gap", C.c_uint16), ("since_repeat", C.c_uint16),
                ("fading", C.c_uint16), ("str", C.c_uint8), ("rpt", C.c_uint8), ("loop", C.c_uint8),
                ("back", C.c_uint8), ("out_at", C.c_int32), ("out_f", C.c_uint16), ("out_step", C.c_int32),
                ("target", C.c_int32)]


READ = C.CFUNCTYPE(C.c_int16, C.c_void_p, C.c_int32, C.c_uint)
OFF, ON, SYNC, HARD, ZERO = range(5)
ANCH, ROLL = 0, 1
KEEP, RESTART, OVER = 0, 1, 2


def build():
    out = os.path.join(tempfile.mkdtemp(prefix="msh-engine-"), "engine.so")
    subprocess.run(["cc", "-std=c99", "-O2", "-Wall", "-Wextra", "-Werror", "-shared", "-fPIC",
                    os.path.join(HERE, "engine.c"), "-o", out], check=True)
    lib = C.CDLL(out)
    lib.msh_cycle.restype = C.c_uint
    lib.msh_speed.restype = C.c_int32
    lib.msh_speed.argtypes = [C.c_uint, C.c_uint32, C.c_uint]
    lib.msh_note.argtypes = [C.POINTER(Engine), C.c_int32, C.c_int32, C.c_int32, C.c_uint, C.c_uint]
    lib.msh_controls.argtypes = [C.POINTER(Engine), C.c_int32, C.c_uint, C.c_uint, C.c_uint]
    lib.msh_advance.argtypes = [C.POINTER(Engine), C.c_uint, C.c_int32, READ, C.c_void_p]
    lib.msh_repeat.argtypes = [C.POINTER(Engine), C.c_int32]
    lib.msh_fade.argtypes = [C.POINTER(Engine), C.POINTER(C.c_int32), C.c_uint, READ, C.c_void_p]
    return lib


LIB = build()


def sample_reader(sample):
    def read(_ctx, frame, _ch):
        return sample[frame] if 0 <= frame < len(sample) else 0
    return READ(read)


class Run:
    """What one played note did: restart and repeat frames, fade samples mixed, the engine at the end."""

    def __init__(self):
        self.restarts, self.repeats, self.fade_samples, self.over = [], [], 0, False


def play(sample, n_out, *, semis=0.0, spd=64, grn=64, start=0, rtrg=0, rtim=0, rpt=ANCH, str_=ON, loop=False,
         back=False, call=16, keep=None):
    read = sample_reader(sample)
    e = Engine()
    pitch = round((-1 if back else 1) * 2.0 ** (semis / 12.0) * 65536)
    first, last = 0, len(sample) - 1
    LIB.msh_note(C.byref(e), last if back and start == 0 else start, first, last, loop, back)
    LIB.msh_controls(C.byref(e), LIB.msh_speed(spd, 65536, back), grn, str_, rpt)
    run, done, next_repeat, left = Run(), 0, rtim, rtrg
    buf = (C.c_int32 * (2 * call))()
    while done < n_out:
        out = min(call, n_out - done)
        fading = e.fading
        LIB.msh_fade(C.byref(e), buf, out, read, None)
        run.fade_samples += fading - e.fading
        r = LIB.msh_advance(C.byref(e), out, pitch, read, None)
        if r == OVER:
            run.over = True
            break
        if r == RESTART:
            run.restarts.append(e.target)
        done += out
        if left and done >= next_repeat:
            LIB.msh_repeat(C.byref(e), pitch)
            run.repeats.append(e.target)
            left -= 1
            next_repeat += rtim
    run.engine = e
    if keep is not None:
        keep.append(e)
    return run


def sine(n, period=100.0, amp=12000):
    return [int(amp * math.sin(2 * math.pi * (i + 0.5) / period)) for i in range(n)]


SINE = sine(4 * FS)


class Scales(unittest.TestCase):
    def test_grn_matches_the_model(self):
        for grn in (0, 1, 17, 64, 100, 127):
            self.assertEqual(LIB.msh_cycle(grn), M.cycle_samples(grn))

    def test_spd(self):
        self.assertEqual(LIB.msh_speed(64, 65536, 0), 65536)
        self.assertEqual(LIB.msh_speed(32, 65536, 0), 32768)
        self.assertEqual(LIB.msh_speed(0, 65536, 0), 0)
        self.assertEqual(LIB.msh_speed(64, 65536, 1), -65536)
        self.assertEqual(LIB.msh_speed(64, 2 * 65536, 0), 2 * 65536)  # SYNC: a project twice the sample's tempo


class Stretch(unittest.TestCase):
    def test_neutral_is_plain_flex(self):
        self.assertEqual(play(SINE, FS).restarts, [])

    def test_off_never_restarts(self):
        self.assertEqual(play(SINE, FS, semis=12, spd=32, str_=OFF).restarts, [])

    def test_spd_sets_speed_whatever_the_pitch(self):
        n = FS  # the model test's own figures
        for semis in (-12, 0, 7, 12):
            for spd in (0, 32, 64, 96):
                with self.subTest(semis=semis, spd=spd):
                    e = play(SINE, n, semis=semis, spd=spd).engine
                    self.assertLess(abs(e.place - n * spd / 64), 2)
                    self.assertLess(abs(e.reader - e.place), M.cycle_samples(64) * 2 ** (semis / 12) + M.TOLERANCE + 2)

    def test_restarts_match_the_model(self):
        for semis, spd, grn in ((12, 64, 64), (0, 32, 20), (7, 100, 127), (-5, 32, 0)):
            with self.subTest(semis=semis, spd=spd, grn=grn):
                model = M.play(SINE, FS, ptch_semitones=semis, spd=spd, grn=grn)
                ours = play(SINE, FS, semis=semis, spd=spd, grn=grn)
                self.assertEqual(len(ours.restarts), len(model.restarts))
                for a, b in zip(ours.restarts, model.restarts):
                    self.assertLessEqual(abs(a - b), 1)

    def test_fade_is_bounded(self):
        run = play(SINE, FS, semis=12, grn=0)
        self.assertTrue(run.restarts)
        self.assertLessEqual(run.fade_samples, (len(run.restarts) + 1) * M.FADE)
        self.assertLess(play(SINE, FS, semis=12).fade_samples / FS, 0.1)

    def test_hard_and_zero_do_not_fade(self):
        for mode in (HARD, ZERO):
            run = play(SINE, FS, semis=12, str_=mode)
            self.assertTrue(run.restarts)
            self.assertEqual(run.fade_samples, 0)

    def test_note_runs_out_unless_looped(self):
        short = sine(FS // 4)
        self.assertTrue(play(short, FS, spd=127, semis=12).over)
        looped = play(short, FS, spd=127, semis=12, loop=True)
        self.assertFalse(looped.over)
        self.assertTrue(all(0 <= f < len(short) for f in looped.restarts))

    def test_backwards(self):
        n = FS // 2
        e = play(SINE, n, spd=32, back=True).engine
        self.assertLess(abs(e.place - (len(SINE) - 1 - n / 2)), 2)


class Repeats(unittest.TestCase):
    def test_anchored_repeats_are_identical(self):
        rtim = FS // 8
        run = play(SINE, FS // 2, spd=32, start=1001, rtrg=3, rtim=rtim)
        self.assertEqual(run.repeats, [1001, 1001, 1001])
        model = M.play(SINE, FS // 2, spd=32, start=1001, rtrg=3, rtim=rtim)
        self.assertEqual(run.repeats, model.repeats)

    def test_rolling_repeats_move_on(self):
        run = play(SINE, FS // 2, spd=32, start=1001, rtrg=3, rtim=FS // 8, rpt=ROLL)
        self.assertEqual(len(run.repeats), 3)
        self.assertEqual(run.repeats, sorted(run.repeats))
        self.assertGreater(run.repeats[1], run.repeats[0])

    def test_rtim_clamps_the_cycle(self):
        rtim = 1008  # shorter than GRN 127's 4128, and whole 16-sample calls
        run = play(SINE, 8 * rtim, spd=32, grn=127, rtrg=7, rtim=rtim)
        self.assertEqual(run.engine.gap, rtim)
        self.assertTrue(run.restarts)
        self.assertLessEqual(len(run.restarts), 8)


class Zero(unittest.TestCase):
    def test_zero_lands_on_rising_crossings(self):
        tone = [round(12000 * math.sin(2 * math.pi * 1500.7 * n / FS)) for n in range(FS * 2 + 37)]  # the model's
        run = play(tone, FS, semis=12, str_=ZERO)
        self.assertTrue(run.restarts)
        for f in run.restarts:
            self.assertLess(tone[f - 1], 0)
            self.assertGreaterEqual(tone[f], 0)

    def test_zero_falls_back_to_the_place(self):
        flat = [100] * FS  # no crossing anywhere
        run = play(flat, FS // 2, semis=12, str_=ZERO)
        model = M.play(flat, FS // 2, ptch_semitones=12)
        self.assertEqual(len(run.restarts), len(model.restarts))
        self.assertGreater(run.fade_samples, 0)  # with no crossing it splices with the fade, not hard


class Fade(unittest.TestCase):
    def test_fade_goes_from_outgoing_to_incoming(self):
        old, new = 10000, -10000
        sample = [old] * 1000 + [new] * 1000
        read = sample_reader(sample)
        e = Engine()
        LIB.msh_note(C.byref(e), 0, 0, len(sample) - 1, 0, 0)
        LIB.msh_controls(C.byref(e), 0, 0, ON, ANCH)
        e.reader, e.place = 10, 1500  # the place has moved on; the reader has not
        LIB.msh_advance(C.byref(e), 96, 65536, read, None)  # a cycle's end at GRN 0: restart at the place
        self.assertEqual(e.fading, M.FADE)
        buf = (C.c_int32 * (2 * M.FADE))(*([new << 16] * (2 * M.FADE)))
        LIB.msh_fade(C.byref(e), buf, M.FADE, read, None)
        first, last = buf[0] >> 16, buf[2 * M.FADE - 2] >> 16
        self.assertLess(abs(first - old), 300)   # starts on the outgoing reader
        self.assertLess(abs(last - new), 30)     # ends on the incoming one
        self.assertEqual(e.fading, 0)
        mids = [buf[2 * i] >> 16 for i in range(M.FADE)]
        self.assertEqual(mids, sorted(mids, reverse=True))  # one smooth way, no step back


if __name__ == "__main__":
    unittest.main()
