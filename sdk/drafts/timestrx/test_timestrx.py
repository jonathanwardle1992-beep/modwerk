#!/usr/bin/env python3
"""Timestrx's host test: no firmware, no unit, no emulator. The cycle scheduler in timestrx_model.py
against the developer's plan: SPD 64 at pitch 0 restarts nothing, SPD sets the speed whatever the pitch,
retrig repeats are identical when ANCHORED and move on when ROLLING, RTIM clamps the cycle, the fade is
bounded, and ZERO splices on zero crossings with a bounded scan.

    python3 -B test_timestrx.py
"""
import math
import pathlib
import sys
import unittest

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import timestrx_model as T  # noqa: E402

FS = T.SAMPLE_RATE
# An odd length, so no point falls on a whole number of 16-sample calls (docs/module-guides/playback.md).
SINE = [round(12000 * math.sin(2 * math.pi * 110.3 * n / FS)) for n in range(FS * 4 + 37)]
SIXTEENTH_120 = FS * 60 // 120 // 4  # 1/16 at 120 BPM: 5512 samples


class Ranges(unittest.TestCase):
    def test_grn_is_amigas_scale(self):
        self.assertEqual(T.cycle_samples(0), 96)
        self.assertEqual(T.cycle_samples(64), 1120)
        self.assertEqual(T.cycle_samples(127), 4128)

    def test_spd(self):
        self.assertEqual(T.place_speed(2.0, 64), 1.0)
        self.assertEqual(T.place_speed(1.0, 32), 0.5)
        self.assertEqual(T.place_speed(1.0, 0), 0.0)
        self.assertEqual(T.place_speed(-1.0, 64), -1.0)


class Stretch(unittest.TestCase):
    def test_neutral_is_plain_flex(self):
        self.assertEqual(T.play(SINE, FS).restarts, [])

    def test_spd_sets_speed_whatever_the_pitch(self):
        n = FS
        for ptch in (-12, 0, 7, 12):
            for spd in (32, 64, 96):
                voice = T.play(SINE, n, ptch_semitones=ptch, spd=spd)
                self.assertLess(abs(voice.place - n * spd / 64), 1, (ptch, spd))
                self.assertLess(abs(voice.reader - voice.place),
                                T.cycle_samples(64) * 2 ** (ptch / 12) + T.TOLERANCE + 1, (ptch, spd))

    def test_fade_is_bounded(self):
        voice = T.play(SINE, FS, ptch_semitones=12, grn=0)
        self.assertTrue(voice.restarts)
        self.assertLessEqual(voice.fade_samples, len(voice.restarts) * T.FADE)
        # At the default GRN the fade covers under a tenth of the output.
        default = T.play(SINE, FS, ptch_semitones=12)
        self.assertLess(default.fade_samples / FS, 0.1)


class Retrigs(unittest.TestCase):
    def test_anchored_repeats_are_identical(self):
        # The developer's first proof: RTRG 4, RTIM 1/16, SPD 32 gives four identical half-speed repeats
        # (the trig and three repeats).
        voice = T.play(SINE, SIXTEENTH_120 * 4, start=1001, spd=32, rtrg=3, rtim=SIXTEENTH_120,
                       retrig_mode=T.ANCHORED, grn=127)
        self.assertEqual(voice.repeats, [1001, 1001, 1001])
        self.assertTrue(voice.restarts)
        self.assertEqual(len(voice.restarts) % 4, 0)
        k = len(voice.restarts) // 4
        first = voice.restarts[:k]
        for i in range(1, 4):
            self.assertEqual(voice.restarts[i * k:(i + 1) * k], first)

    def test_rolling_repeats_move_on(self):
        voice = T.play(SINE, SIXTEENTH_120 * 4, start=1001, spd=32, rtrg=3, rtim=SIXTEENTH_120,
                       retrig_mode=T.ROLLING, grn=127)
        self.assertEqual(len(voice.repeats), 3)
        self.assertEqual(voice.repeats, sorted(voice.repeats))
        self.assertGreater(voice.repeats[1], voice.repeats[0])

    def test_rtim_clamps_the_cycle(self):
        short = 1000  # RTIM shorter than GRN 127's 4128 samples
        voice = T.play(SINE, short * 8, ptch_semitones=12, grn=127, rtrg=7, rtim=short, retrig_mode=T.ROLLING)
        # Without the clamp no cycle would end between repeats; with it, at most one cycle end a repeat.
        self.assertTrue(voice.restarts)
        self.assertLessEqual(len(voice.restarts), 8)


class Zero(unittest.TestCase):
    def test_zero_lands_on_rising_crossings(self):
        tone = [round(12000 * math.sin(2 * math.pi * 1500.7 * n / FS)) for n in range(FS * 2 + 37)]
        voice = T.play(tone, FS, ptch_semitones=12, zero=True)
        self.assertTrue(voice.restarts)
        for frame in voice.restarts:
            self.assertLess(tone[frame - 1], 0)
            self.assertGreaterEqual(tone[frame], 0)

    def test_zero_scan_is_bounded(self):
        voice = T.play(SINE, FS, ptch_semitones=12, zero=True, grn=0)
        self.assertLessEqual(voice.scan_reads, len(voice.restarts) * (2 * T.ZERO_WINDOW + 1))
        self.assertLess(voice.scan_reads / FS, 1.0)


if __name__ == "__main__":
    unittest.main()
