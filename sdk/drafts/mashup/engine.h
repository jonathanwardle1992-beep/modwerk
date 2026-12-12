/* SPDX-License-Identifier: MIT
 * SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
 *
 * MASHUP's stretch engine: the cycle scheduler, the place, the restart decision, the splices (fade, HARD, ZERO),
 * retrig repeats (ANCH, ROLL) and the RTIM clamp. Written from mashup_model.py, the developer's reference model;
 * it knows nothing of stock: the render glue hands it a pitch, a speed and a way to read the sample, and acts on
 * what it answers (restart stock's reader at a frame, or not).
 *
 * Positions are frames of the sample: a whole part (int32) and a 16-bit fraction. Speeds and pitches are frames an
 * output sample in Q16 (65536 = the sample's own speed). Counters are output samples. ColdFire-safe: 32-bit
 * arithmetic only, no division in the per-call path.
 */
#ifndef MSH_ENGINE_H
#define MSH_ENGINE_H

#include <stdint.h>

#define MSH_FADE 96         /* output samples mixed after a restart or a repeat (about 2 ms): the only per-sample work */
#define MSH_TOLERANCE 16    /* a reader this close to the place is left alone: SPD 64 at pitch 0 restarts nothing */
#define MSH_ZERO_WINDOW 256 /* ZERO looks at most half a cycle, and at most this many frames, either side of the place;
                                   with no crossing there it splices with the fade (11 December 2026: 32 found few on drums) */

enum { MSH_OFF, MSH_ON, MSH_SYNC, MSH_HARD, MSH_ZERO };   /* STR, as stored (PCH dropped 11 December 2026) */
enum { MSH_ANCH, MSH_ROLL };                                       /* RPT */
enum { MSH_KEEP, MSH_RESTART, MSH_OVER };                          /* what msh_advance answers */

/* Reads one frame of channel ch (0 left, 1 right) of the note's sample; frames outside it read 0. */
typedef int16_t MshRead(const void *ctx, int32_t frame, unsigned ch);

typedef struct MshEngine {
    int32_t first, last;     /* the note's frames: first..last inclusive (the sample, or the slice) */
    int32_t anchor;          /* the trig's start, where ANCH repeats begin */
    int32_t place;           /* where the note should be */
    int32_t reader;          /* where stock's reader is, as far as the engine knows */
    uint16_t place_f, reader_f;
    int32_t speed;           /* the place's speed, Q16, negative backwards */
    uint16_t cycle;          /* output samples a cycle (GRN, clamped by RTIM) */
    uint16_t since;          /* output samples since the last cycle's end */
    uint16_t gap;            /* output samples between the last two repeats; 0: none yet */
    uint16_t since_repeat;   /* output samples since the last repeat or the trig */
    uint16_t fading;         /* fade samples still to mix */
    uint8_t str, rpt, loop, back;
    int32_t out_at;          /* the outgoing reader, for the fade */
    uint16_t out_f;
    int32_t out_step;        /* its pitch, Q16 */
    int32_t target;          /* the last restart's frame, for the glue */
} MshEngine;

/* GRN 0..127 as output samples a cycle: 96 + GRN^2 / 4, 2 ms to 94 ms. */
unsigned msh_cycle(unsigned grn);
/* SPD 0..127 as the place's speed in Q16, scaled by a tempo ratio in Q16 (65536 outside SYNC), negative backwards. */
int32_t msh_speed(unsigned spd, uint32_t tempo_q16, unsigned back);

/* A trig: the note plays first..last, starting at `start` (backwards: from its end towards first). */
void msh_note(MshEngine *e, int32_t start, int32_t first, int32_t last, unsigned loop, unsigned back);
/* The controls for the next calls: speed (msh_speed), GRN, STR, RPT. GRN acts from the next cycle. */
void msh_controls(MshEngine *e, int32_t speed, unsigned grn, unsigned str, unsigned rpt);
/* One render call of n output samples while stock's reader moves at `pitch` (Q16, signed). Returns MSH_KEEP,
 * MSH_RESTART (restart the reader at e->target) or MSH_OVER (the note has run out). ZERO reads the sample. */
int msh_advance(MshEngine *e, unsigned n, int32_t pitch, MshRead *read, const void *ctx);
/* An RTRG repeat: ANCH starts the stretch again from the anchor, ROLL from the place. Returns MSH_RESTART. */
int msh_repeat(MshEngine *e, int32_t pitch);
/* Mix the fade into n output samples (L and R longs, 16-bit samples in the high half), reading the outgoing
 * reader from the sample. Costs nothing once the fade is over. */
void msh_fade(MshEngine *e, int32_t *pcm, unsigned n, MshRead *read, const void *ctx);

#endif
