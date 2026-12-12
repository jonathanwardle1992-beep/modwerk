/* SPDX-License-Identifier: MIT
 * SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
 *
 * MASHUP's stretch engine (engine.h). Written from mashup_model.py; see PLAN.md for why it is its own.
 */
#include "engine.h"

#define SPEED_MAX (4 << 16) /* the place never runs past four times the sample's own speed */

/* Move a position (whole frames and a 16-bit fraction) by a Q16 amount. */
static void move(int32_t *w, uint16_t *f, int32_t by)
{
    uint32_t frac = (uint32_t)*f + ((uint32_t)by & 0xffffu);
    *w += (by >> 16) + (int32_t)(frac >> 16); /* >> on a negative Q16 rounds down, as the fraction expects */
    *f = (uint16_t)frac;
}

unsigned msh_cycle(unsigned grn)
{
    if (grn > 127u) grn = 127u;
    return 96u + (grn * grn >> 2);
}

int32_t msh_speed(unsigned spd, uint32_t tempo_q16, unsigned back)
{
    if (spd > 127u) spd = 127u;
    if (tempo_q16 > (uint32_t)SPEED_MAX) tempo_q16 = SPEED_MAX;
    int32_t s = (int32_t)(spd << 10);                          /* spd / 64 in Q16: 64 -> 65536 */
    s = (int32_t)(((uint32_t)s * (tempo_q16 >> 4)) >> 12);     /* <= 130048 * 16384: fits */
    if (s > SPEED_MAX) s = SPEED_MAX;
    return back ? -s : s;
}

void msh_note(MshEngine *e, int32_t start, int32_t first, int32_t last, unsigned loop, unsigned back)
{
    e->first = first, e->last = last < first ? first : last;
    if (start < e->first) start = e->first;
    if (start > e->last) start = e->last;
    e->anchor = e->place = e->reader = e->target = start;
    e->place_f = e->reader_f = 0;
    e->since = e->since_repeat = e->gap = e->fading = 0;
    e->loop = loop != 0, e->back = back != 0;
}

void msh_controls(MshEngine *e, int32_t speed, unsigned grn, unsigned str, unsigned rpt)
{
    e->speed = speed;
    e->cycle = (uint16_t)msh_cycle(grn);
    e->str = (uint8_t)(str <= MSH_ZERO ? str : MSH_ON);
    e->rpt = (uint8_t)(rpt ? MSH_ROLL : MSH_ANCH);
}

/* Fold a frame that left first..last back inside it (a looped note). Once a cycle at most. */
static int32_t wrap(const MshEngine *e, int32_t p)
{
    int32_t len = e->last - e->first + 1;
    p = (p - e->first) % len;
    return e->first + (p < 0 ? p + len : p);
}

/* The frame nearest p where the sample crosses zero in the reader's direction, within w frames; p if none (*found 0). */
static int32_t zero_near(const MshEngine *e, int32_t p, int32_t w, int rising, MshRead *read, const void *ctx, int *found)
{
    int32_t lo = p - w, hi = p + w, best = p, dist = w + 1;
    if (lo < e->first + 1) lo = e->first + 1;
    if (hi > e->last) hi = e->last;
    int16_t a = lo <= hi ? read(ctx, lo - 1, 0) : 0;
    for (int32_t f = lo; f <= hi && f - p < dist; ++f) {   /* nothing further off can be nearer */
        int16_t b = read(ctx, f, 0);
        if (rising ? a < 0 && b >= 0 : a >= 0 && b < 0) {
            int32_t d = f < p ? p - f : f - p;
            if (d < dist) dist = d, best = f;
        }
        a = b;
    }
    *found = dist <= w;
    return best;
}

/* Hand the reader to a new frame: remember the outgoing one for the fade, and fade unless the splice is hard. */
static int restart(MshEngine *e, int32_t at, int32_t pitch, int hard)
{
    e->out_at = e->reader, e->out_f = e->reader_f, e->out_step = pitch;
    e->reader = e->target = at, e->reader_f = 0;
    e->fading = hard ? 0 : MSH_FADE;
    return MSH_RESTART;
}

int msh_advance(MshEngine *e, unsigned n, int32_t pitch, MshRead *read, const void *ctx)
{
    move(&e->reader, &e->reader_f, pitch * (int32_t)n);
    if (e->str == MSH_OFF) { /* plain FLEX: the place is the reader */
        e->place = e->reader, e->place_f = e->reader_f;
        return MSH_KEEP;
    }
    move(&e->place, &e->place_f, e->speed * (int32_t)n);
    e->since = (uint16_t)(e->since + n);
    if (e->since_repeat < 0xffffu - n) e->since_repeat = (uint16_t)(e->since_repeat + n);
    unsigned cycle = e->gap && e->gap < e->cycle ? e->gap : e->cycle; /* RTIM shorter than a cycle clamps it */
    if (e->since < cycle) return MSH_KEEP;
    e->since = 0;
    int32_t p = e->place;
    if (p < e->first || p > e->last) {
        if (!e->loop) return MSH_OVER;
        e->place = p = wrap(e, p);
    }
    if (e->loop && (e->reader < e->first || e->reader > e->last)) e->reader = wrap(e, e->reader);
    int32_t d = p - e->reader;
    if (d <= MSH_TOLERANCE && d >= -MSH_TOLERANCE) return MSH_KEEP;
    int hard = e->str == MSH_HARD;
    if (e->str == MSH_ZERO) {     /* on a crossing, hard; none near enough: the fade */
        int32_t w = (int32_t)(cycle >> 1);
        p = zero_near(e, p, w < MSH_ZERO_WINDOW ? w : MSH_ZERO_WINDOW, pitch >= 0, read, ctx, &hard);
    }
    return restart(e, p, pitch, hard);
}

int msh_repeat(MshEngine *e, int32_t pitch)
{
    if (e->since_repeat) e->gap = e->since_repeat;
    e->since_repeat = 0, e->since = 0;
    if (e->rpt == MSH_ANCH) e->place = e->anchor, e->place_f = 0;
    return restart(e, e->place, pitch, e->str == MSH_HARD || e->str == MSH_ZERO);
}

void msh_fade(MshEngine *e, int32_t *pcm, unsigned n, MshRead *read, const void *ctx)
{
    for (unsigned i = 0; i < n && e->fading; ++i, pcm += 2) {
        unsigned k = MSH_FADE + 1u - e->fading--;            /* 1..MSH_FADE: the incoming reader's share */
        int32_t in_gain = (int32_t)(k * 341u);                /* k / 96 in Q15 */
        for (unsigned ch = 0; ch < 2; ++ch) {
            int32_t now = pcm[ch] >> 16, was = read(ctx, e->out_at, ch);
            pcm[ch] = (int32_t)((uint32_t)(was + (((now - was) * in_gain) >> 15)) << 16);
        }
        move(&e->out_at, &e->out_f, e->out_step);
    }
}
