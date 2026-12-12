/* SPDX-License-Identifier: MIT
 * SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
 *
 * MASHUP's stretch wired to stock's FLEX reader (engine.c decides, this file acts). Clean-room (glue.h).
 *
 * What stock's render leaves, measured in ot_emu on a development twin (OS 1.40C, 11 December 2026; emulator only):
 *   - each call appends one packet for the track at the packer cursor (MSH_CURSOR): four header longs, then the
 *     SOURCE frames stock read from the sample, each frame a left and a right long, the 16-bit sample in the high
 *     half. Header: +0 (output samples << 8) | source frames; +8 the reader's speed, Q26 (0x04000000 the sample's
 *     own speed); +4 and +12 the DSP's ring place. The DSP resamples the frames to the call's output samples, so the
 *     packet holds frames, not output samples: 16 at PTCH 0, 18 or 19 two semitones up;
 *   - the voice: +0x44 the next frame stock reads (and +0x48 a copy); +0x24 a halfword, negative backwards; +0x28 the
 *     note's first frame and +0x2c one past its last (after STRT, LEN and slices); +0x04 the slot record (+0x08
 *     nonzero while it loads, +0x10 its length in frames, +0x14 its load count, which the voice's +0x10 must match);
 *   - the sample is paged in Flex RAM, so a frame's address comes from stock's own lookup (MSH_FRAME_AT: the voice
 *     and a frame in; the address in d0 and the frames that follow it in the same page run in d1).
 *   - SYNC's tempos (Repitch's facts, sdk/octatrack/modules/repitch/repitch.s): the project's tempo x24 at
 *     0x8000181c, and the sample's ORIGINAL TEMPO x24 at +0x114 of the voice's bound sample settings (voice +0x08);
 *     30..300 BPM (720..7200) is the firmware's range, anything else means no tempo.
 * So: the reader's pitch is the header's speed; a restart writes +0x44 and +0x48 and the next packet starts there;
 * the fade mixes the packet's frames (the incoming reader) with the outgoing reader's frames, one frame a step.
 */
#include "glue.h"
#include "engine.h"

#ifndef MSH_PTR
#define MSH_PTR(a) ((void *)(uintptr_t)(a))
#endif
#ifndef MSH_FRAME_AT
#define MSH_FRAME_AT(v, f) ((uint64_t (*)(uintptr_t, int32_t))(uintptr_t)0x40095bdcu)(v, f)
#endif

#define V_PLAYING 0x00u
#define V_SLOT 0x04u
#define V_SETTINGS 0x08u  /* the bound sample's settings: +0x114 its ORIGINAL TEMPO x24 */
#define SETTINGS_BPM24 0x114u
#define PROJECT_BPM24 0x8000181cu
#define BPM24_MIN 720u
#define BPM24_MAX 7200u
#define V_LOADS 0x10u
#define V_FLEX 0x14u      /* a byte: nonzero on a FLEX voice, the only kind MSH_FRAME_AT serves */
#define V_DIR 0x24u
#define V_FIRST 0x28u
#define V_END 0x2cu
#define V_READ 0x44u
#define V_READ2 0x48u
#define SLOT_LOADING 0x08u
#define SLOT_LENGTH 0x10u
#define SLOT_LOADS 0x14u

typedef struct MshSource {
    uintptr_t voice;
    int32_t from, run;   /* the frames from..from+run-1 sit at addr, four bytes apart */
    uintptr_t addr;
    int32_t length;      /* sample_length(), asked once a call: ZERO reads hundreds of frames */
} MshSource;

static MshEngine engine[8];
static uint8_t live[8];
static uint32_t repeats[8];

/* The voice's sample is whole and loaded: only then is a frame read. */
static int32_t sample_length(uintptr_t v)
{
    uintptr_t slot = MSH_U32(v + V_SLOT);
    if (!MSH_U8(v + V_FLEX) || slot < 0x40000000u || slot >= 0x48000000u) return 0;
    if (MSH_U32(slot + SLOT_LOADING) || MSH_U32(slot + SLOT_LOADS) != MSH_U32(v + V_LOADS)) return 0;
    int32_t n = (int32_t)MSH_U32(slot + SLOT_LENGTH);
    return n > 0 ? n : 0;
}

static int16_t sample_read(const void *ctx, int32_t frame, unsigned ch)
{
    MshSource *s = (MshSource *)(uintptr_t)ctx;
    if (frame < 0 || frame >= s->length) return 0;
    int32_t d = frame - s->from;
    if (d < 0 || d >= s->run) {
        uint64_t r = MSH_FRAME_AT(s->voice, frame);
        uintptr_t addr = (uintptr_t)(r >> 32);
        int32_t run = (int32_t)(uint32_t)r;
        if (run < 0) run = 1;                 /* backwards: only the frame asked for is known to be here */
        if (!run || addr < 0x41000000u || addr >= 0x48000000u) { s->run = 0; return 0; }
        s->from = frame, s->run = run, s->addr = addr, d = 0;
    }
    return (int16_t)MSH_U16(s->addr + 4u * (uint32_t)d + 2u * ch);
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

void msh_stretch_trig(unsigned track, const MshView *v)
{
    uintptr_t voice = MSH_VOICE(track);
    live[track] = 0;
    if (!MSH_U8(voice + V_PLAYING) || !sample_length(voice)) return;
    int32_t first = (int32_t)MSH_U32(voice + V_FIRST), end = (int32_t)MSH_U32(voice + V_END);
    unsigned back = v->setup[MS_RATE] < 64u;
    msh_note(&engine[track], (int32_t)MSH_U32(voice + V_READ), first, end - 1, v->setup[MS_LOOP] != 0, back);
    repeats[track] = MSH_U32(MSH_STATE(track) + MSH_STATE_DONE);
    live[track] = 1;
}

void msh_stretch(unsigned track, const MshView *v, unsigned start, unsigned end, uintptr_t packet, int32_t was)
{
    uintptr_t voice = MSH_VOICE(track);
    MshEngine *e = &engine[track];
    if (!live[track]) return;
    int32_t length = MSH_U8(voice + V_PLAYING) ? sample_length(voice) : 0;
    if (!length) { live[track] = 0; return; }
    unsigned n = end - start;
    uint32_t head = MSH_U32(packet), frames = head & 0xffu;
    int ours = (head >> 8 & 0xffu) == n && MSH_U32(MSH_CURSOR) - packet == 16u + 8u * frames;
    if (!ours) return;                        /* stock wrote no packet of this shape: leave the reader alone */
    int32_t pitch = (int32_t)(MSH_U32(packet + 8u) >> 10);
    if ((int16_t)MSH_U16(voice + V_DIR) < 0) pitch = -pitch;

    unsigned rate = v->setup[MS_RATE], back = rate < 64u;
    uint32_t tempo = v->setup[MS_STR] == MSH_SYNC ? tempo_ratio(voice) : 0;   /* SYNC without a tempo: ON */
    int32_t speed = msh_speed(v->main[MS_SPD] >> 8, tempo ? tempo : 65536u, back);
    speed = ((speed >> 2) * (int32_t)(rate_size(rate) >> 2)) >> 12;    /* |speed| <= 4.0: fits 32 bits */
    msh_controls(e, speed, v->main[MS_GRN] >> 8, v->setup[MS_STR], v->setup[MS_RPT]);

    MshSource src = {voice, 0, 0, 0, length};
    int32_t *pcm = (int32_t *)MSH_PTR(packet + 16u);
    /* A fade owed by the last restart mixes into this packet, the first that holds the incoming frames. */
    if (e->fading) msh_fade(e, pcm, frames, sample_read, &src);

    e->reader = was, e->reader_f = 0;         /* where stock's reader really was before this call */
    int act = msh_advance(e, n, pitch, sample_read, &src);
    uint32_t done = MSH_U32(MSH_STATE(track) + MSH_STATE_DONE);
    if (done != repeats[track]) {             /* stock's retrig repeated: ANCH or ROLL decides where from */
        repeats[track] = done;
        if (done && e->str != MSH_OFF) act = msh_repeat(e, pitch);   /* OFF: stock's own repeat stands */
    }
    if (act == MSH_OVER) { MSH_U8(voice + V_PLAYING) = 0; live[track] = 0; return; }
    if (act == MSH_RESTART) {
        MSH_U32(voice + V_READ) = MSH_U32(voice + V_READ2) = (uint32_t)e->target;
        e->out_step = pitch < 0 ? -65536 : 65536;   /* the fade steps a frame, as the packet does */
    }
}
