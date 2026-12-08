"""Timestrx's cycle scheduler, as a reference model for the ColdFire render wrapper.

Timestrx (working title) builds on AMIGA's cyclic stretch (Jannik Aßfalg, MIT):
the track's Flex sample plays through stock's own FLEX reader, a second
position, the *place*, moves at SPD's speed, and once a GRN cycle the reader
restarts at the place, so pitch and length come apart. AMIGA's word-length,
storage-rate and lowpass stages are left out, and stock's RTRG and RTIM stay
on the SRC page.

What this model adds to AMIGA's scheme, for the developer's plan:
- retrigs: each RTRG repeat restarts the stretch, either ANCHORED (from the
  trig's start every time, so repeats are identical) or ROLLING (from where
  the stretch has got to);
- RTIM shorter than a GRN cycle clamps the cycle to RTIM (the developer's
  lean; to be confirmed on the unit);
- a short fade of at most FADE samples at each restart and repeat, instead of
  AMIGA's half-cycle crossfade, so the per-sample work is bounded;
- ZERO, optionally, puts a restart on the nearest zero crossing instead.

No code is copied from AMIGA into this file; its controls' ranges are
AMIGA's, so the two machines feel the same. Rates are frames of the sample
an output sample, floats here; the C version uses Q26 like stock's increment.
"""

from __future__ import annotations

from dataclasses import dataclass, field

SAMPLE_RATE = 44100

# A reader within this many frames of the place is left alone (AMIGA's 16),
# so SPD 64 at pitch 0 is plain FLEX playback with no restarts.
TOLERANCE = 16
# The fade at a restart or a repeat, in output samples (about 2 ms). The only per-sample work.
FADE = 96
# ZERO looks at most this many frames either side of the place.
ZERO_WINDOW = 32

ANCHORED, ROLLING = "anchored", "rolling"
KEEP = None


def cycle_samples(grn: int) -> int:
    """GRN 0..127 as output samples a cycle, AMIGA's scale: 96 + GRN^2 / 4 (2 ms to 94 ms)."""
    if not 0 <= grn <= 127:
        raise ValueError("GRN is 0..127")
    return 96 + grn * grn // 4


def place_speed(pitch: float, spd: int) -> float:
    """SPD 0..127 as the place's speed: 64 the sample's own speed, 32 half, 0 holds, 127 about twice.

    The place moves in RATE's direction, whatever the pitch (PTCH) reads at.
    """
    if not 0 <= spd <= 127:
        raise ValueError("SPD is 0..127")
    direction = -1.0 if pitch < 0 else 1.0
    return direction * spd / 64.0


@dataclass
class Voice:
    """One track's state: what the C wrapper keeps in its record."""

    start: float = 0.0          # the trig's start frame (STRT)
    place: float = 0.0          # where the note should be
    reader: float = 0.0         # where stock's reader is
    since: int = 0              # output samples since the last cycle's end
    fading: int = 0             # output samples of fade still to mix
    restarts: list = field(default_factory=list)
    repeats: list = field(default_factory=list)
    fade_samples: int = 0       # output samples that were mixed, all restarts
    scan_reads: int = 0


def zero_target(sample, place: int, slope: int, window: int):
    """The frame nearest `place` where the sample crosses zero going the way `slope` says; (frame, reads)."""
    reads, best = 0, None
    for frame in range(max(1, place - window), min(len(sample) - 1, place + window) + 1):
        reads += 1
        a, b = sample[frame - 1], sample[frame]
        if (slope >= 0 and a < 0 <= b) or (slope < 0 and a >= 0 > b):
            if best is None or abs(frame - place) < abs(best - place):
                best = frame
    return (place if best is None else best), reads


def _restart(voice: Voice, target: float, into: list):
    voice.reader = target
    voice.fading = FADE
    into.append(round(target))


def retrig(voice: Voice, mode: str):
    """An RTRG repeat: restart the stretch. ANCHORED from the trig's start, ROLLING from the place."""
    if mode == ANCHORED:
        voice.place = voice.start
    elif mode != ROLLING:
        raise ValueError(mode)
    voice.since = 0
    _restart(voice, voice.place, voice.repeats)


def render_call(voice: Voice, sample, out: int, pitch: float, speed: float, cycle: int,
                zero: bool, loop: bool):
    """One render call of `out` output samples: returns the restart frame, KEEP, or 'OVER'."""
    end = len(sample)
    mixed = min(out, voice.fading)
    voice.fade_samples += mixed
    voice.fading -= mixed
    voice.reader += pitch * out
    voice.place += speed * out
    voice.since += out
    if voice.since < cycle:
        return KEEP
    voice.since = 0
    place = voice.place
    if place >= end or place < 0:
        if not loop:
            return "OVER"
        place %= end
        voice.place = place
    if loop:
        voice.reader %= end
    if abs(place - voice.reader) <= TOLERANCE:
        return KEEP
    target = int(place)
    if zero:
        target, reads = zero_target(sample, target, 1 if pitch >= 0 else -1, min(ZERO_WINDOW, cycle // 4))
        voice.scan_reads += reads
    _restart(voice, target, voice.restarts)
    return target


def play(sample, n_out: int, *, ptch_semitones: float = 0.0, spd: int = 64, grn: int = 64, start: int = 0,
         rtrg: int = 0, rtim: int = 0, retrig_mode: str = ANCHORED, zero: bool = False, loop: bool = False,
         call: int = 16):
    """Play `n_out` output samples from a trig at `start`, with `rtrg` repeats every `rtim` output
    samples (0: none). The cycle is clamped to RTIM when RTIM is shorter."""
    pitch = 2.0 ** (ptch_semitones / 12.0)
    speed = place_speed(pitch, spd)
    cycle = cycle_samples(grn)
    if rtrg and rtim:
        cycle = min(cycle, rtim)
    voice = Voice(start=float(start), place=float(start), reader=float(start))
    done, next_repeat, repeats_left = 0, rtim, rtrg
    while done < n_out:
        out = min(call, n_out - done)
        if render_call(voice, sample, out, pitch, speed, cycle, zero, loop) == "OVER":
            break
        done += out
        if repeats_left and done >= next_repeat:
            retrig(voice, retrig_mode)
            repeats_left -= 1
            next_repeat += rtim
    return voice
