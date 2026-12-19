/* SPDX-License-Identifier: MIT
 * SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
 *
 * MASHUP's stretch wired to stock's FLEX reader (engine.c decides, this file acts). Clean-room (glue.h).
 *
 * What stock's render leaves, measured in ot_emu on a development twin (OS 1.40C, 11 December 2026; emulator only):
 *   - each call appends one packet for the track at the packer cursor (modwerk_flex.h): four header longs, then the
 *     SOURCE frames stock read from the sample, each frame a left and a right long, the 16-bit sample in the high
 *     half. Header: +0 (output samples << 8) | source frames; +8 the reader's speed, Q26 (0x04000000 the sample's
 *     own speed); +4 and +12 the DSP's ring place. The DSP resamples the frames to the call's output samples, so the
 *     packet holds frames, not output samples: 16 at PTCH 0, 18 or 19 two semitones up;
 *   - the voice: +0x44 the next frame stock reads (and +0x48 a copy); +0x24 a halfword, negative backwards; +0x28 the
 *     note's first frame and +0x2c one past its last (after STRT, LEN and slices); +0x04 the slot record (+0x08
 *     nonzero while it loads, +0x10 its length in frames, +0x14 its load count, which the voice's +0x10 must match);
 *   - the sample is paged in Flex RAM, so a frame's address comes from stock's own lookup (modwerk_flex.h: the voice
 *     and a frame in; the address in d0 and the frames that follow it in the same page run in d1).
 *   - SYNC's tempos (Repitch's facts, sdk/octatrack/modules/repitch/repitch.s): the project's tempo x24 at
 *     0x8000181c, and the sample's ORIGINAL TEMPO x24 at +0x114 of the voice's bound sample settings (voice +0x08);
 *     30..300 BPM (720..7200) is the firmware's range, anything else means no tempo.
 * So: the reader's pitch is the header's speed; a restart writes +0x44 and +0x48 and the next packet starts there;
 * the fade mixes the packet's frames (the incoming reader) with the outgoing reader's frames, one frame a step.
 */
#include "glue.h"
#include "engine.h"

#include "modwerk_flex.h"

#define V_SETTINGS 0x08u  /* the bound sample's settings: +0x114 its ORIGINAL TEMPO x24 */
#define SETTINGS_BPM24 0x114u
#define PROJECT_BPM24 0x8000181cu
#define BPM24_MIN 720u
#define BPM24_MAX 7200u

static MshEngine engine[8];
static uint8_t live[8];
static uint32_t repeats[8];

/* engine.c's frame reader: the header's, over a source opened once a render (ZERO reads hundreds of frames). */
static int16_t sample_read(const void *ctx, int32_t frame, unsigned ch)
{
    return modwerk_flex_read((struct modwerk_flex_source *)(uintptr_t)ctx, frame, ch);
}

/* SYNC's tempo ratio, project / ORIGINAL TEMPO in Q16 (one division a call); 0 when either has no tempo. */
static uint32_t tempo_ratio(uintptr_t v)
{
    uint32_t project = MSH_U32(PROJECT_BPM24);
    uintptr_t settings = MSH_U32(v + V_SETTINGS);
    if (!settings || project < BPM24_MIN || project > BPM24_MAX) return 0;
    uint32_t sample = MSH_U32(settings + SETTINGS_BPM24);
    if (sample < BPM24_MIN || sample > BPM24_MAX) return 0;
    return (project << 16) / sample;      /* 7200 << 16 fits 32 bits */
}

/* RATE as stock shows it (64 stopped, 127 full forwards, 0 full backwards): its size in Q16. */
static uint32_t rate_size(unsigned rate)
{
    unsigned m = rate >= 64u ? rate - 64u : 64u - rate;
    uint32_t q = (uint32_t)m * 1040u;         /* m / 63 without a division: 63 -> 65520 */
    return q > 65536u ? 65536u : q;
}

void msh_stretch_off(unsigned track) { live[track] = 0; }

void msh_stretch_trig(unsigned track, const MshView *v)
{
    uintptr_t voice = modwerk_flex_voice(track);
    live[track] = 0;
    if (!modwerk_flex_playing(voice) || !modwerk_flex_length(voice)) return;
    int32_t first = modwerk_flex_first(voice), end = modwerk_flex_end(voice);
    unsigned back = v->setup[MS_RATE] < 64u;
    msh_note(&engine[track], modwerk_flex_reader(voice), first, end - 1, v->setup[MS_LOOP] != 0, back);
    repeats[track] = MSH_U32(MSH_STATE(track) + MSH_STATE_DONE);
    live[track] = 1;
}

void msh_stretch(unsigned track, const MshView *v, unsigned start, unsigned end, struct modwerk_flex_render *r)
{
    uintptr_t voice = modwerk_flex_voice(track);
    MshEngine *e = &engine[track];
    if (!live[track]) return;
    struct modwerk_flex_source src;
    modwerk_flex_source_open(&src, voice);
    if (!modwerk_flex_playing(voice) || !src.length) { live[track] = 0; return; }
    unsigned n = end - start;
    int32_t *pcm = modwerk_flex_render_end(voice, r, n);
    if (!pcm) return;                         /* stock wrote no packet of this shape: leave the reader alone */
    uint32_t frames = r->frames;
    int32_t pitch = r->speed;

    unsigned rate = v->setup[MS_RATE], back = rate < 64u;
    uint32_t tempo = v->setup[MS_STR] == MSH_SYNC ? tempo_ratio(voice) : 0;   /* SYNC without a tempo: ON */
    int32_t speed = msh_speed(v->main[MS_SPD] >> 8, tempo ? tempo : 65536u, back);
    speed = ((speed >> 2) * (int32_t)(rate_size(rate) >> 2)) >> 12;    /* |speed| <= 4.0: fits 32 bits */
    msh_controls(e, speed, v->main[MS_GRN] >> 8, v->setup[MS_STR], v->setup[MS_RPT]);

    /* A fade owed by the last restart mixes into this packet, the first that holds the incoming frames. */
    if (e->fading) msh_fade(e, pcm, frames, sample_read, &src);

    e->reader = r->was, e->reader_f = 0;         /* where stock's reader really was before this call */
    int act = msh_advance(e, n, pitch, sample_read, &src);
    uint32_t done = MSH_U32(MSH_STATE(track) + MSH_STATE_DONE);
    if (done != repeats[track]) {             /* stock's retrig repeated: ANCH or ROLL decides where from */
        repeats[track] = done;
        if (done && e->str != MSH_OFF) act = msh_repeat(e, pitch);   /* OFF: stock's own repeat stands */
    }
    if (act == MSH_OVER) { modwerk_flex_stop(voice); live[track] = 0; return; }
    if (act == MSH_RESTART) {
        modwerk_flex_restart(voice, e->target);
        e->out_step = pitch < 0 ? -65536 : 65536;   /* the fade steps a frame, as the packet does */
    }
}
