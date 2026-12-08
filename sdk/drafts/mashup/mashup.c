/* SPDX-License-Identifier: MIT
 * Copyright (C) 2026 Jannik Aßfalg (AMIGA, sdk/octatrack/modules/amiga/amiga.c: the stretch, the crossfade, the
 *   declick, the START and render glue, the page and the pool glue this file is adapted from)
 * Copyright (C) 2026 jonathanwardle1992-beep (Mashup's changes)
 *
 * MASHUP: a track machine for cyclic time-stretch, built on AMIGA's. Stock's FLEX reader plays the track's Flex
 * sample (PTCH, STRT, LEN, RATE, RTRG, RTIM, slices, loops as stock), and every cycle (GRN) the reader restarts where
 * the sample would be at speed SPD, whatever PTCH is, so pitch and time come apart. What changes from AMIGA: no lo-fi
 * stage (SRR, BITS and LED are gone); the knobs that play live sit on SRC, where they take locks, LFOs and scenes:
 * PTCH, LEN, RTRG, RTIM, SPD, GRN. STRT and RATE move to SRC SETUP C and D (one value a Part), beside stock's LOOP and
 * SLIC; STR on E gains two splices (HARD, ZERO) and RPT on F says where a retrig repeat starts the stretch. Stock's
 * length mode is shown as TIME, so SRC LEN shortens the note. The crossfade after a restart is at most MSH_XFADE
 * frames, not half a cycle.
 *
 * Retrigs: stock repeats a FLEX note inside its own render, not through START, so the wrapper sees a repeat as the
 * reader jumping back on a forward, unlooped note. A base that clears a NATIVE_FLEX track's retrig count before every
 * render (machine_registry.c, mw_source_render_impl, December 2026) never repeats it: RTRG then does nothing.
 *
 * Stock must never read ours as its own: START and render show stock a plain FLEX for the call and put the bytes
 * back (the base's NATIVE_FLEX contract, sdk/machines/octatrack/HOOKS.md ot_machines / ot_machine_starts). No stock
 * code is patched and no stock bytes are stored: the page is cloned from stock's FLEX page at run time.
 * generate.py compiles this into mashup_core.s; verify.py runs the engine on the host. */
#include <stdint.h>

typedef struct {
    uint32_t rest;          /* 1: the note plays at its own speed and pitch, in step, nothing fading (msh_rest takes the call); 2: it is not stretched */
    uint32_t left;          /* output samples until a note at rest reaches its end */
    uint32_t rem;           /* the place's remainder below a Q6 frame while RATE slows the note */
    uint32_t back;          /* the reader runs backwards: every frame here is counted from the note's end */
    uint32_t pos;           /* where the sample should be by now, Q6 frames from the note's start */
    uint32_t window;        /* the note's length in frames; 0: this note is not stretched */
    uint32_t grain, played; /* where the reader last started, and the frames it has read since */
    uint32_t since, got;    /* output samples since the last cycle, and the frames read in them */
    uint32_t first, length; /* the note's start within the sample, and the sample's length, in frames */
    uint32_t sample, flags; /* the trig's START arguments, for the restarts */
    uint32_t origin, end;   /* the note's first and last frame as stock counts them */
    int32_t last[2], off[2]; /* the last frame read, and the step a restart left (>> 9), which runs out over MSH_FADE frames */
    uint32_t fade, jump;
    uint32_t tail, down, xk, xlen, xstep, xnext; /* the crossfade after a restart: the last grain goes on from `tail` */
    uintptr_t page;         /* the sample page read last: its address, first frame and frames */
    uint32_t pfirst, pcount;
    uint32_t slice, strt;   /* a sliced note: its slice + 1 (0: not sliced), and the STRT that picked it */
    uint32_t repeat;        /* output samples between the last two retrig repeats (0: none yet): a longer cycle is clamped to it */
    uint32_t heard;         /* output samples since the trig or the last repeat */
    uint32_t reader;        /* stock's reader before this render call, to see a repeat by */
} MshVoice;
#define KEEP (-1)
#define OVER (-2)
#define NONE 0xffffffffu
#define MSH_FADE 32u   /* the declick: the step a restart leaves runs out over this many frames */
#define MSH_XFADE 96u  /* the crossfade's longest: about 2 ms */
#define MSH_ZERO 32u   /* ZERO looks at most this many frames either side */
#define TOLERANCE 16

/* STR: how the stretch runs and how it splices. */
#define STR_OFF 0u
#define STR_ON 1u
#define STR_PCH 2u
#define STR_SYNC 3u
#define STR_HARD 4u
#define STR_ZERO 5u
#define STR_COUNT 6u
#define RPT_ANCH 0u
#define RPT_ROLL 1u

typedef struct {
    uintptr_t (*locate)(const void *ctx, uint32_t frame, uint32_t *first, uint32_t *count);
    const void *ctx;
    uint32_t frames, bytes, channels;
} MshSample;

#ifdef MSH_HOST
static inline int16_t top(const int32_t *a) { return (int16_t)(*a >> 16); }
#else
typedef int16_t __attribute__((may_alias)) Top;
static inline int16_t top(const int32_t *a) { return *(const Top *)a; }
#endif

/* Frame `frame` of the sample, top 16 bits a channel; silence outside it. */
static inline void sample_frame(MshVoice *v, const MshSample *s, uint32_t frame, int32_t *o)
{
    o[0] = o[1] = 0;
    if (frame >= s->frames) return;
    if (frame - v->pfirst >= v->pcount) {
        uint32_t first = 0, count = s->frames;
        uintptr_t page = s->locate ? s->locate(s->ctx, frame, &first, &count) : (uintptr_t)s->ctx;
        v->page = page; v->pfirst = first; v->pcount = page ? count : 0;
        if (!page) return;
    }
    const uint8_t *p = (const uint8_t *)v->page + (frame - v->pfirst) * s->bytes * s->channels;
    o[0] = (int16_t)(p[0] << 8 | p[1]);
    o[1] = s->channels > 1 ? (int16_t)(p[s->bytes] << 8 | p[s->bytes + 1]) : o[0];
}

/* After a restart, the last grain's continuation under the new one, fading out over xlen frames. */
void msh_cross(MshVoice *v, int32_t *a, unsigned n, const MshSample *s)
{
    uint32_t k = v->xk, len = v->xlen, step = v->xstep, w = k * step, frame = v->tail, dir = v->down ? 0xffffffffu : 1u;
    if (k >= len) { v->xlen = 0; return; }
    for (; n && k < len; --n, ++k, a += 2, w += step, frame += dir) {
        int32_t o[2];
        sample_frame(v, s, frame, o);
        int32_t q = (int32_t)(w >> 16), l = top(a), r = top(a + 1);
        a[0] = (o[0] + (((l - o[0]) * q) >> 15)) * 65536;
        a[1] = (o[1] + (((r - o[1]) * q) >> 15)) * 65536;
    }
    v->xk = k; v->tail = frame;
    if (k >= len) v->xlen = 0;
}

/* The reader was restarted at `frame` of the note. `tail`: the sample frame the last grain would have read next,
 * NONE when the sample cannot be read; `down`: it read downwards. `str` picks the splice: ON, PCH and SYNC cross over
 * at most MSH_XFADE frames (half the last cycle's frames when that is shorter); HARD and ZERO splice with no fade. */
void msh_seek(MshVoice *v, uint32_t frame, uint32_t tail, unsigned down, unsigned str)
{
    v->grain = frame; v->played = 0;
    if (str == STR_HARD || str == STR_ZERO) { v->jump = 0; v->fade = 0; v->xlen = 0; return; }
    if (tail == NONE || v->xlen) v->jump = 1;
    v->xlen = 0;
    if (tail == NONE) return;
    uint32_t len = v->xnext < 16u ? 16u : v->xnext > MSH_XFADE ? MSH_XFADE : v->xnext;
    v->tail = tail; v->down = down != 0; v->xk = 0; v->xlen = len; v->xstep = 0x7fff0000u / len; v->pcount = 0;
}

static __attribute__((noinline)) void declick_fade(MshVoice *v, int32_t *a, unsigned n)
{
    if (v->jump) {
        v->jump = 0; v->fade = MSH_FADE;
        v->off[0] = (v->last[0] >> 9) - (a[0] >> 9); v->off[1] = (v->last[1] >> 9) - (a[1] >> 9);
    }
    if (v->fade > MSH_FADE) v->fade = 0;
    for (unsigned i = 0; i < n && v->fade; ++i, --v->fade)
        for (unsigned c = 0; c < 2; ++c) {
            int32_t s = (a[2 * i + c] >> 2) + v->off[c] * (int32_t)(v->fade * 128u / MSH_FADE);
            a[2 * i + c] = (s > 0x1fffffff ? 0x1fffffff : s < -0x20000000 ? -0x20000000 : s) * 4;
        }
}
void msh_declick(MshVoice *v, int32_t *a, unsigned n)
{
    if (!n) return;
    if (v->jump || v->fade) declick_fade(v, a, n);
    v->last[0] = a[2 * n - 2]; v->last[1] = a[2 * n - 1];
}

/* ZERO: the frame nearest `frame` within `window` where the sample's left channel crosses zero going up. */
uint32_t msh_zero(MshVoice *v, const MshSample *s, uint32_t frame, uint32_t window)
{
    if (window > MSH_ZERO) window = MSH_ZERO;
    if (frame <= window || frame + window >= s->frames) return frame;
    uint32_t best = frame, dist = window + 1u;
    int32_t prev[2], cur[2];
    sample_frame(v, s, frame - window - 1u, prev);
    for (uint32_t f = frame - window; f <= frame + window; ++f) {
        sample_frame(v, s, f, cur);
        if (prev[0] < 0 && cur[0] >= 0) {
            uint32_t d = f > frame ? f - frame : frame - f;
            if (d < dist) dist = d, best = f;
        }
        prev[0] = cur[0];
    }
    v->pcount = 0; /* the crossfade's page cache starts afresh */
    return best;
}

/* A new note of `window` frames: a trig, not a repeat. */
void msh_note(MshVoice *v, uint32_t window)
{
    v->rest = v->left = v->rem = v->back = 0;
    v->pos = v->grain = v->played = v->since = v->got = v->fade = v->jump = v->xlen = v->xnext = v->pcount = 0;
    v->repeat = v->heard = 0;
    v->window = window;
}

/* The cycle in output samples: GRN's (96 + GRN^2/4, AMIGA's scale), clamped to the time between retrig repeats. */
uint32_t msh_cycle(const MshVoice *v, unsigned grn)
{
    if (grn > 127) grn = 127;
    uint32_t cycle = 96u + grn * grn / 4u;
    return v->repeat && v->repeat < cycle ? (v->repeat < 16u ? 16u : v->repeat) : cycle;
}

/* Stock repeated the note (a retrig): the stretch starts again. ANCH from the note's start, so every repeat is the
 * same; ROLL from where the stretch had got to. Returns the frame of the note to restart the reader at. */
int32_t msh_retrig(MshVoice *v, unsigned rpt)
{
    if (!v->window) return KEEP;
    v->repeat = v->heard; v->heard = 0;
    v->since = v->got = 0; v->rest = 0;
    if (rpt != RPT_ROLL) { v->pos = 0; v->rem = 0; return 0; }
    uint32_t at = v->pos >> 6;
    return at < v->window ? (int32_t)at : KEEP;
}

int msh_face(MshVoice *v, int back, unsigned loop)
{
    if (!v->window || (v->back != 0u) == (back != 0)) return 0;
    uint32_t reader = v->grain + v->played;
    if (loop) reader %= v->window;
    else if (reader > v->window) reader = v->window;
    v->back = back != 0;
    v->grain = v->window - reader; v->played = 0;
    v->pos = v->grain << 6; v->rem = 0; v->since = v->got = 0; v->xlen = 0; v->jump = 0; v->fade = 0; v->rest = 0;
    return 1;
}

static int32_t stretch_step(MshVoice *v, unsigned out, unsigned src, uint32_t advance, uint32_t cycle, unsigned loop)
{
    if (!v->window) return KEEP;
    v->pos += advance; v->played += src; v->since += out; v->got += src;
    uint32_t reader = v->grain + v->played;
    if (v->since < cycle) return KEEP;
    uint32_t got = v->got;
    v->since = v->got = 0;
    uint32_t at = v->pos >> 6;
    if (at >= v->window) {
        if (!loop) { v->window = 0; v->xlen = 0; return OVER; }
        at %= v->window; v->pos = at << 6 | (v->pos & 63u);
    }
    if (loop && reader >= v->window) reader %= v->window;
    int32_t drift = (int32_t)(at - reader);
    if (drift >= -TOLERANCE && drift <= TOLERANCE) return KEEP;
    v->xnext = got / 2u;
    return (int32_t)at;
}

int32_t msh_stretch(MshVoice *v, unsigned out, unsigned src, unsigned spd, unsigned grn, unsigned loop)
{
    if (spd > 127) spd = 127;
    v->heard += out;
    int32_t at = stretch_step(v, out, src, spd * out, msh_cycle(v, grn), loop);
    v->rest = 0;
    if (!v->window) { v->rest = 2; return at; }
    if (at != KEEP || spd != 64u || v->xlen || v->jump || v->fade || v->got != v->since || (v->pos & 63u)) return at;
    uint32_t place = v->pos >> 6, reader = v->grain + v->played;
    if (place < v->window && (reader == place || (loop && reader % v->window == place)))
        v->rest = 1, v->left = v->window - place;
    return at;
}
int32_t msh_stretch_rate(MshVoice *v, unsigned out, unsigned src, unsigned spd, unsigned grn, unsigned loop, uint32_t rate, uint32_t full, int level)
{
    if (spd > 127) spd = 127;
    if (!full) full = 1;
    uint32_t advance = (uint32_t)src << 6;
    if (!level) {
        uint32_t sum = v->rem + spd * out * rate;
        advance = sum / full; v->rem = sum % full;
    }
    v->rest = 0;
    v->heard += out;
    return stretch_step(v, out, src, advance, msh_cycle(v, grn), loop);
}
int msh_rest(MshVoice *v, unsigned out, unsigned src, unsigned spd)
{
    if (v->rest == 2u) return 2;
    if (v->rest && spd == 64u && src == out && out < v->left) return 1;
    v->rest = 0;
    return 0;
}
void msh_pass(MshVoice *v, unsigned out, unsigned grn)
{
    uint32_t cycle = msh_cycle(v, grn);
    v->pos += 64u * out; v->played += out; v->since += out; v->got += out; v->left -= out; v->heard += out;
    if (v->since >= cycle) v->since = v->got = 0;
}

/* STR's PCH: the stretch as a pitch shift (AMIGA's). */
int msh_shift(unsigned percent)
{
    static const uint8_t semitone[13] = {100, 106, 112, 119, 126, 133, 141, 150, 159, 168, 178, 189, 200};
    int down = percent < 100u;
    if (!percent) return 0;
    if (down) percent *= 2u;
    if (percent < 100u) percent = 100u;
    if (percent >= 200u) return down ? 0 : 15360;
    unsigned k = 0;
    while (semitone[k + 1] <= percent) ++k;
    return (int)(k * 1280u + (percent - semitone[k]) * 1280u / (semitone[k + 1] - semitone[k])) - (down ? 15360 : 0);
}

uint32_t msh_strt(uint32_t at, uint32_t length)
{
    while (length >> 16) length >>= 1, at >>= 1;
    uint32_t f = length ? (at << 15) / length : 0;
    return f > 0x7fffu ? 0x7fffu : f;
}
uint32_t msh_frame(uint32_t strt, uint32_t length) { return (length >> 15) * strt + (((length & 32767u) * strt) >> 15); }

#ifndef MSH_HOST
#include "modwerk_events.h"
#include "modwerk_page.h"

#define U8(a) (*(volatile uint8_t *)(uintptr_t)(a))
#define U16(a) (*(volatile uint16_t *)(uintptr_t)(a))
#define U32(a) (*(volatile uint32_t *)(uintptr_t)(a))
#define FLEX_RENDER ((int (*)(unsigned, unsigned, unsigned, unsigned))(uintptr_t)0x40004008u)
#define FLEX_START ((int (*)(unsigned, unsigned, unsigned))(uintptr_t)0x4000f450u)
#define FP_PTR 0x800062a8u     /* the track's live parameter lane this frame */
#define CURSOR 0x80001c80u     /* the frame packer's write position */
#define TEMPO24 0x8000181cu    /* the project's tempo, BPM x 24 */
#define VOICE 0x800049d8u      /* stock's voice records, 168 bytes a track: +0 sounding, +8 its sample's record, +40/+44 the note's first and last frame, +68 the reader */
#define FLEX_SETUP 0x400d320cu /* stock's FLEX defaults, 12 bytes */

static MshVoice voices[8];

/* The track's Flex sample in stock's sample memory, for the crossfade and ZERO (AMIGA's, after FRACT's Flex adapter, ex1010, MIT). */
typedef struct { uint32_t slot, perpage; } Pages;
static Pages pages[8];
static MshSample samples[8];
static uintptr_t flex_page(const void *ctx, uint32_t frame, uint32_t *first, uint32_t *count)
{
    const Pages *p = ctx;
    uintptr_t bases = U32(0x80006918u), map = U32(0x80006914u);
    uint32_t total = U32(0x40096f82u), index, page;
    if (((bases - 0x46000000u) | (map - 0x46000000u)) >= 0x02000000u) return 0;
    index = U32(bases + 4u * p->slot) + frame / p->perpage;
    if (index > total || !(page = U16(map + 2u * index)) || page > total) return 0;
    *first = frame - frame % p->perpage; *count = p->perpage;
    return U32(0x4000045eu) + page * 6144u;
}
static int recorder_idle(uint32_t slot)
{
    unsigned t = slot - 128u, sel = U32(0x80004f18u) >> t & 1u;
    return !U8(0x80004f1eu + 84u * (t + 8u * sel)) && (U8(0x80004f1eu + 84u * (t + 8u * (1u - sel))) | 2u) == 2u;
}
static int flex_sample(unsigned track, uintptr_t voice)
{
    uint32_t taken = 14602u - U32(0x40096f82u), m = U32(voice + 4u) - 0x46c922c4u, slot = m / 44u;
    if (taken >= 14602u || U32(0x4000045eu) - 0x40a955e0u > (taken & 0xffffu) * 6144u || m % 44u || slot >= 136u) return 0;
    if (slot >= 128u && !recorder_idle(slot)) return 0;
    uintptr_t at = 0x46c922c4u + m;
    uint32_t mode = U32(at), frames = U32(at + 16u), id = U32(at + 20u);
    if (mode > 3u || U32(at + 8u) || frames - 1u >= 44860416u || !id || id != U32(0x46c920a4u + 4u * slot)) return 0;
    MshSample *s = &samples[track];
    s->bytes = mode < 2u ? 3u : 2u; s->channels = (mode & 1u) + 1u; s->frames = frames; s->locate = flex_page; s->ctx = &pages[track];
    pages[track].slot = slot; pages[track].perpage = 6144u / (s->bytes * s->channels);
    return 1;
}

static uintptr_t lane(unsigned track)
{
    uintptr_t at = 0x80000510u + track * 48u, fp = U32(FP_PTR);
    return track < 8 && (fp == at || fp == at + 384u) ? fp : 0;
}

/* The lane as MASHUP lays it out (locks, LFOs and scenes applied), and as stock reads a plain FLEX there for START and
 * render. SRC words (the value in the high byte): MASHUP's A PTCH, B LEN, C RTRG, D RTIM, E SPD, F GRN; stock's
 * PTCH, STRT, LEN, RATE, RTRG, RTIM. SETUP bytes: A LOOP and B SLIC are stock's own and stay; MASHUP's C STRT, D RATE,
 * E STR, F RPT; stock's LEN (length mode), RATE (mode), TSTR, TSNS. Between our calls stock finds our layout: its
 * frame builder latches slot E (SPD) as RTRG at a trig, which the base clears; and Amiga saw a backward note crawl when
 * RATE was shown to stock only during the calls (MKII, 11 November 2026), which RATE on SETUP risks here. */
#define LEN_TIME 1u /* stock's length mode TIME: SRC LEN sets the note's length (assumed value; check on the unit) */
typedef struct { uint16_t src[6]; uint8_t setup[4]; uint16_t ptch, strt, rate; uint8_t spd, grn, str, rpt; } View;
static void view_open(uintptr_t fp, View *w)
{
    for (unsigned k = 0; k < 6; ++k) w->src[k] = U16(fp + 2u * k);
    for (unsigned k = 0; k < 4; ++k) w->setup[k] = U8(fp + 26u + k);
    w->ptch = w->src[0]; w->spd = (uint8_t)(w->src[4] >> 8); w->grn = (uint8_t)(w->src[5] >> 8);
    w->strt = (uint16_t)(w->setup[0] << 8); w->rate = (uint16_t)(w->setup[1] << 8);
    w->str = w->setup[2] < STR_COUNT ? w->setup[2] : STR_ON; w->rpt = w->setup[3];
    if (w->spd > 127u) w->spd = 127u;
    if (w->grn > 127u) w->grn = 127u;
    unsigned ptch = w->ptch;
    if (w->str == STR_PCH) {
        int shifted = (int)ptch + msh_shift(w->spd ? 6400u / w->spd : 0u);
        ptch = (unsigned)(shifted < 0x0400 ? 0x0400 : shifted > 0x7c00 ? 0x7c00 : shifted);
    }
    U16(fp) = (uint16_t)ptch; U16(fp + 2u) = w->strt; U16(fp + 4u) = w->src[1]; U16(fp + 6u) = w->rate;
    U16(fp + 8u) = w->src[2]; U16(fp + 10u) = w->src[3];
    U8(fp + 26u) = LEN_TIME; U8(fp + 27u) = 0; U8(fp + 28u) = 0; U8(fp + 29u) = U8(FLEX_SETUP + 11u); /* RATE by pitch, TSTR off, TSNS as FLEX starts */
}
static void view_close(uintptr_t fp, const View *w)
{
    for (unsigned k = 0; k < 6; ++k) U16(fp + 2u * k) = w->src[k];
    for (unsigned k = 0; k < 4; ++k) U8(fp + 26u + k) = w->setup[k];
}

int msh_start(unsigned track, unsigned sample, unsigned flags)
{
    uintptr_t fp = lane(track);
    if (!fp) return 0;
    View w;
    view_open(fp, &w);
    int result = FLEX_START(track, sample, flags);
    view_close(fp, &w);
    MshVoice *v = &voices[track];
    v->sample = sample; v->flags = flags;
    uintptr_t voice = VOICE + track * 168u, record = U32(voice + 8u);
    uint32_t window = 0, slice = 0;
    if (U8(voice) && record >> 20 == 0x100u) {
        uint32_t from = U32(record + 300u), to = U32(record + 304u), first = U32(voice + 40u), last = U32(voice + 44u);
        if (U8(fp + 25u)) {
            uint32_t count = U32(record + 0x444u);
            for (uint32_t i = 0; i < count && i < 64u && !slice; ++i)
                if (U32(record + 312u + 12u * i) == first && last > first && last <= U32(record + 316u + 12u * i)) slice = i + 1u;
            if (slice) window = last - first;
        } else if (to > from && first >= from && last > first && last <= to) {
            v->first = first - from; v->length = to - from; window = last - first;
        }
    }
    msh_note(v, window);
    v->slice = slice; v->strt = w.strt;
    v->origin = U32(voice + 40u); v->end = U32(voice + 44u);
    v->back = w.rate < 0x4000u;
    v->reader = U32(voice + 68u);
    return result;
}

static unsigned packet(unsigned track, uintptr_t fp, uintptr_t before, int32_t **pcm)
{
    uintptr_t after = U32(CURSOR), record = 0x80001c90u + (fp - (0x80000510u + track * 48u)) / 384u * 0xa80u + track * 336u;
    if (before < record || before - record > 320u || after < before + 16u || after > record + 336u) return 0;
    uint32_t header = U32(before);
    unsigned sources = header & 255u, segments = 0;
    for (uint32_t h = header >> 8; h; h >>= 8, ++segments)
        if (!(h & 255u)) return 0;
    if (!segments || after - before != 16u + 4u * (segments - 1u) + 8u * sources) return 0;
    *pcm = (int32_t *)(before + 16u);
    return sources;
}

/* Restart the reader at frame `at` of the note, as stock's retrig restarts a note: AMIGA's three ways. */
static void restart(unsigned track, uintptr_t fp, uintptr_t voice, MshVoice *v, uint32_t at, int back, unsigned str, unsigned grn)
{
    uint32_t window = v->window, rel = back ? window - at : at, place = v->origin + rel;
    uint32_t tail = NONE;
    int readable = flex_sample(track, voice);
    if (readable && str != STR_HARD && str != STR_ZERO) tail = U32(voice + 68u);
    if (readable && str == STR_ZERO && !back) { /* the nearest rising zero crossing, within a quarter of the cycle */
        uint32_t near = msh_zero(v, &samples[track], place, msh_cycle(v, grn) / 4u);
        if (near >= v->origin && near - v->origin < window) rel = near - v->origin, place = near;
    }
    uintptr_t record = U32(voice + 8u), slice = v->slice && record >> 20 == 0x100u ? record + 300u + 12u * v->slice : 0;
    if (!back && slice) {
        uint32_t start = U32(slice);
        if (place + 64u < U32(slice + 4u)) {
            U32(slice) = place; U16(fp + 2u) = (uint16_t)v->strt;
            FLEX_START(track, v->sample, v->flags);
            U32(slice) = start;
            uint32_t reader = U32(voice + 40u) - v->origin;
            msh_seek(v, reader < window ? reader : rel, tail, 0, str);
        }
    } else if (!back && !v->slice) {
        uint32_t strt = msh_strt(v->first + rel, v->length), frame = msh_frame(strt, v->length);
        U16(fp + 2u) = (uint16_t)strt;
        FLEX_START(track, v->sample, v->flags);
        msh_seek(v, frame > v->first ? frame - v->first : 0, tail, 0, str);
    } else if (record >> 20 == 0x100u && (!slice || place > U32(slice) + 64u)) {
        uintptr_t ends = slice ? slice + 4u : record + 304u;
        uint32_t to = U32(ends);
        U32(ends) = place < to ? place : to;
        if (slice) U16(fp + 2u) = (uint16_t)v->strt;
        FLEX_START(track, v->sample, v->flags);
        U32(ends) = to;
        uint32_t reader = U32(voice + 68u);
        U32(voice + 44u) = v->end;
        if (reader < v->origin || reader > v->end) reader = place;
        msh_seek(v, window > reader - v->origin ? window - (reader - v->origin) : 0, tail, 1, str);
    }
}

/* Frame interrupt, twice a frame for each owned track: at most 16 output frames a call. */
int msh_render(unsigned track, unsigned ping, unsigned start, unsigned end)
{
    uintptr_t fp = lane(track);
    if (!fp || start > end || end > 16) return 0;
    View w;
    MshVoice *v = &voices[track];
    uintptr_t before = U32(CURSOR), voice = VOICE + track * 168u;
    view_open(fp, &w);
    uint32_t reader_was = U32(voice + 68u);
    int result = FLEX_RENDER(track, ping, start, end);
    if (U8(voice)) {
        int32_t *pcm = 0;
        unsigned sources = packet(track, fp, before, &pcm), out = end - start;
        unsigned str = w.str, spd = str == STR_PCH ? 64u : w.spd, grn = w.grn > 127u ? 127u : w.grn;
        unsigned rate = w.rate;
        unsigned loop = U8(voice + 23u) == 1;
        int stretch = str != STR_OFF, back = rate < 0x4000u;
        uint32_t record = U32(voice + 8u), tempo = U32(TEMPO24), bpm = str == STR_SYNC && record >> 20 == 0x100u ? U32(record + 0x114u) : 0;
        int sync = bpm - 720u <= 6480u && tempo - 720u <= 6480u && bpm != tempo, full = rate >= 0x7f00u && !sync;
        if (stretch && msh_face(v, back, loop) && back) U32(voice + 40u) = U32(voice + 48u) = v->origin;
        /* A retrig repeat: stock restarted a forward, unlooped reader by itself, so it jumped back. */
        uint32_t reader_now = U32(voice + 68u);
        int repeated = stretch && v->window && !back && !loop && reader_was == v->reader && reader_now < reader_was;
        v->reader = reader_now;
        int rest = !stretch || repeated ? 0 : full ? msh_rest(v, out, sources, spd) : v->rest == 2u ? 2 : 0;
        if (pcm) {
            if (v->xlen) msh_cross(v, pcm, sources, &samples[track]);
            if (!rest) msh_declick(v, pcm, sources);
        }
        if (repeated) {
            int32_t at = msh_retrig(v, w.rpt);
            if (at >= 0) restart(track, fp, voice, v, (uint32_t)at, 0, str, grn);
        } else if (rest == 1) msh_pass(v, out, grn);
        else if (stretch && !rest) {
            uint32_t whole = back ? 0x4000u : 0x3f00u, part = back ? 0x4000u - rate : rate - 0x4000u;
            if (part > whole) part = whole;
            if (sync) part = (part >> 6) * tempo, whole = (whole >> 6) * bpm;
            int32_t at = full ? msh_stretch(v, out, sources, spd, grn, loop) :
                msh_stretch_rate(v, out, sources, spd, grn, loop, part, whole, !sync && spd == 64u && U16(fp) == 0x4000u);
            if (at == OVER) U8(voice) = 0;
            else if (at >= 0) restart(track, fp, voice, v, (uint32_t)at, back, str, grn);
        }
        v->reader = U32(voice + 68u);
    }
    view_close(fp, &w);
    return result;
}

/* The page: SRC A PTCH, B LEN, C RTRG, D RTIM (stock's own controls, moved), E SPD, F GRN; SRC SETUP A LOOP, B SLIC
 * (stock's), C STRT, D RATE (stock's, moved), E STR, F RPT. */
static void word(char *out, const char *text) { while ((*out++ = *text++)) {} }
static void rpt_text(char *out, int value) { word(out, value <= 0 ? "ANCH" : "ROLL"); }
static void str_text(char *out, int value)
{
    static const char names[STR_COUNT][5] = {"OFF", "ON", "PCH", "SYNC", "HARD", "ZERO"};
    unsigned k = value < 0 ? 0u : (unsigned)value;
    word(out, names[k >= STR_COUNT ? STR_COUNT - 1u : k]);
}
#define KNOBS 4u
static const struct { uint8_t slot, start, count; char name[6]; void (*text)(char *, int); } knobs[KNOBS] = {
    {4, 64, 128, "SPD", 0}, {5, 64, 128, "GRN", 0}, {10, STR_SYNC, STR_COUNT, "STR", str_text}, {11, RPT_ANCH, 2, "RPT", rpt_text}};
/* Stock's controls in their new places: {MASHUP's slot, stock FLEX's slot}. */
#define MOVED 5u
static const uint8_t moved[MOVED][2] = {{1, 2}, {2, 4}, {3, 5}, {8, 1}, {9, 3}};
#define STOCK_PAGE 0x400d3176u
/* One slot of stock's FLEX page into another slot of ours: name, default, minimum, count, formatter and widget (the
 * descriptor's tables, P = desc + 0x38: names P+0x16, defaults P+0x5e, minimums P+0x6a, counts P+0x9a, formatters
 * P+0xca, widgets P+0xfa; synth's README); the edit handler is stock's bounded editor, as modwerk_page_control sets. */
static void move_slot(uint8_t *desc, unsigned to, unsigned from)
{
    for (unsigned i = 0; i < 6u; ++i) desc[0x4eu + 6u * to + i] = U8(STOCK_PAGE + 0x4eu + 6u * from + i);
    desc[0x96u + to] = U8(STOCK_PAGE + 0x96u + from);
    for (unsigned table = 0xa2u; table <= 0x132u; table += 0x30u)
        for (unsigned i = 0; i < 4u; ++i) desc[table + 4u * to + i] = U8(STOCK_PAGE + table + 4u * from + i);
    for (unsigned i = 0; i < 4u; ++i) desc[0x162u + 4u * to + i] = 0;
}
static uint8_t defaults[12];
static uint8_t page[0x1ca] __attribute__((aligned(4)));
static uint32_t page_built;
#define BUILT 0x4d415348u

static uint32_t msh_page(const volatile uint8_t *slot)
{
    (void)slot;
    if (page_built != BUILT) {
        static const char title[5] = "MASH", kind[13] = "CYC STRETCH";
        for (unsigned i = 0; i < sizeof page; ++i) page[i] = U8(STOCK_PAGE + i);
        for (unsigned i = 0; i < 5; ++i) page[0x3c + i] = (uint8_t)title[i];
        for (unsigned i = 0; i < 13; ++i) page[0x41 + i] = (uint8_t)kind[i];
        for (unsigned k = 0; k < MOVED; ++k) move_slot(page, moved[k][0], moved[k][1]);
        for (unsigned k = 0; k < KNOBS; ++k)
            modwerk_page_control(page, knobs[k].slot, knobs[k].name, knobs[k].start, knobs[k].count, knobs[k].text);
        /* The drawing nibbles (P+0x18e: slots 0-7, slot 0 lowest; P+0x18a: slots 8-11): 1 draws a knob, 3 draws it
         * joined to its left neighbour, as stock joins STRT to LEN and RTRG to RTIM. Here only RTIM (D) joins RTRG (C);
         * STRT and RATE on SETUP C and D draw as plain knobs. */
        page[0x38 + 0x18e + 1] = 0x11; page[0x38 + 0x18e + 2] = 0x31; page[0x38 + 0x18e + 3] = 0x11;
        page[0x38 + 0x18a + 3] = 0x11;
        page_built = BUILT;
    }
    return (uint32_t)(uintptr_t)(page + 0x38);
}
static uint32_t msh_setup_page(uint32_t stock) { (void)stock; return msh_page(0); }
static unsigned msh_admit(const volatile uint8_t *part, unsigned track)
{
    (void)part; (void)track;
    for (unsigned k = 0; k < 12; ++k) defaults[k] = U8(FLEX_SETUP + k);
    for (unsigned k = 0; k < MOVED; ++k) defaults[moved[k][0]] = U8(FLEX_SETUP + moved[k][1]);
    for (unsigned k = 0; k < KNOBS; ++k) defaults[knobs[k].slot] = knobs[k].start;
    return 1;
}

/* The sample pool: stock's own Flex slot list, opened on a MASHUP track (AMIGA's glue, after FRACT's sample_pool.h
 * and POLY8's browser convention, MIT, ex1010, Sam Banks / repeat98). */
#define BANK 0x46c82456u
#define POOL_WINDOW 0x460e70e0u
static uint32_t pool_bank, publish_bank;
static uint8_t pool_part, pool_track, pool_direct, publish_part, publish_tracks;

__asm__(".text\n\t.even\nmsh_stock_pool:\n\tmove.l %a2,-(%sp)\n\ttst.l 0x460e70e0\n\tjmp 0x400791ec\n");
extern void msh_stock_pool(void);

static int bank_ok(void) { uint32_t b = U32(BANK); return b >= 0x40000000u && b < 0x47f00000u; }
static volatile uint8_t *part_at(unsigned i) { return (volatile uint8_t *)(uintptr_t)(U32(BANK) + 0x8ed80u + i * 6322u); }
static int ours(const volatile uint8_t *p, unsigned t)
{
    const volatile uint8_t *s = p + 60u + 30u * t;
    return t < 8 && p[0x22u + t] == 1 && s[0] == 'M' && s[1] == 'U' && s[2] == 1;
}
static int pool_ours(void)
{
    return pool_direct && bank_ok() && U32(BANK) == pool_bank && (U8(0x100b14cfu) & 3u) == pool_part &&
        U8(0x100b14ccu) == pool_track && !U8(0x80000015u) && ours(part_at(pool_part), pool_track);
}
static unsigned msh_chooser(unsigned type, const volatile uint8_t *slot)
{
    return pool_ours() && slot == part_at(pool_part) + 0x22u + pool_track ? type : 5;
}
static void put12(volatile uint8_t *part, volatile uint8_t *mirror, unsigned t, const volatile uint8_t *from)
{
    for (unsigned k = 0; k < 12; ++k) {
        unsigned at = (k < 6 ? 0x30u : 0x1e0u) + 30u * t + k % 6u;
        part[at] = mirror[at] = from[k];
    }
}
static unsigned msh_assign(volatile uint8_t *part, unsigned t, unsigned on)
{
    unsigned index = 0;
    if (!bank_ok() || t >= 8) return (unsigned)-1;
    while (index < 4 && part != part_at(index)) ++index;
    if (index == 4) return (unsigned)-1;
    volatile uint8_t *mirror = (volatile uint8_t *)(uintptr_t)(0x100a4eceu + index * 6322u), *sig = part + 60u + 30u * t;
    int was = ours(part, t), keep = pool_ours() && part == part_at(pool_part) && t == pool_track;
    if (!on && !keep && !was) return 1;
    if ((on || keep) && !was) put12(part, mirror, t, defaults);
    if (!on && !keep) put12(part, mirror, t, (const volatile uint8_t *)(uintptr_t)FLEX_SETUP);
    for (unsigned k = 0; k < 3; ++k) {
        uint8_t v = on || keep ? (uint8_t)"MU\1"[k] : 0;
        sig[k] = v; mirror[60u + 30u * t + k] = v;
    }
    if (!was || (!on && !keep)) {
        if (publish_bank != U32(BANK) || publish_part != index) publish_tracks = 0;
        publish_bank = U32(BANK); publish_part = (uint8_t)index; publish_tracks |= (uint8_t)(1u << t);
    }
    return 1;
}
static void msh_pool_open(void)
{
    if (!bank_ok() || U8(0x80000015u) || U32(0x460e5e30u) || U32(POOL_WINDOW)) return;
    unsigned part = U8(0x100b14cfu) & 3u, t = U8(0x100b14ccu);
    if (!ours(part_at(part), t)) return;
    pool_bank = U32(BANK); pool_part = (uint8_t)part; pool_track = (uint8_t)t; pool_direct = 1;
    msh_stock_pool();
    if (!U32(POOL_WINDOW)) pool_direct = 0;
    ((void (*)(int))(uintptr_t)0x4004d948u)(-1);
}
static void msh_pool_left(unsigned key, unsigned edge)
{
    pool_direct = 0;
    ((void (*)(unsigned, unsigned))(uintptr_t)0x4007893cu)(key, edge);
}
static void msh_ui_tick(void)
{
    if (pool_direct && (!U32(POOL_WINDOW) || !pool_ours())) pool_direct = 0;
    unsigned tracks = publish_tracks;
    publish_tracks = 0;
    if (!tracks || !bank_ok() || U32(BANK) != publish_bank || (U8(0x100b14cfu) & 3u) != publish_part || U8(0x80000015u)) return;
    volatile uint8_t *part = part_at(publish_part);
    for (unsigned t = 0; t < 8; ++t)
        if (tracks >> t & 1u)
            for (unsigned k = 0; k < 6; ++k) {
                ((int (*)(unsigned, unsigned, unsigned))(uintptr_t)0x40054cd8u)(t, k, part[0x30u + 30u * t + k]);
                U8(0x80000830u + 72u * t + k) = part[0x1e0u + 30u * t + k];
            }
}

const struct modwerk_machine_setup mashup_machine = {.machine = {
    .abi = MODWERK_MACHINE_ABI, .sig = {'M', 'U'}, .sig_lo = 1, .sig_hi = 1, .label = "MASHUP",
    .flags = MODWERK_MACHINE_PROTECT | MODWERK_MACHINE_POOL | MODWERK_MACHINE_START | MODWERK_MACHINE_NATIVE_FLEX |
        MODWERK_MACHINE_SETUP_ALL | MODWERK_MACHINE_SETUP_PAGE,
    .defaults = defaults, .admit_track = msh_admit, .assign = msh_assign, .chooser_type = msh_chooser,
    .track_page = msh_page, .ui_tick = msh_ui_tick, .pool_open = msh_pool_open, .pool_left = msh_pool_left,
    .render = msh_render,
}, .page = msh_setup_page};
const struct modwerk_machine_start mashup_machine_start = {
    .abi = MODWERK_MACHINE_START_ABI, .bytes = sizeof(struct modwerk_machine_start),
    .machine = &mashup_machine.machine, .start = msh_start,
};
#endif
