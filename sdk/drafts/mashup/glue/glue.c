/* SPDX-License-Identifier: MIT
 * SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
 *
 * MASHUP's native FLEX glue (glue.h). Clean-room: see glue.h.
 */
#include "glue.h"

int msh_preview(unsigned track)
{
    /* Only while stopped: with the sequencer playing, the track's trigs are MASHUP's own, and stock played MASHUP's bytes
     * as FLEX's (RATE from RTIM: backwards) when this held then (the owner's MKII, 19 December 2026). */
    return MSH_U32(MSH_TRANSPORT) == 0u && (MSH_U32(MSH_AED_OPEN) || MSH_U32(MSH_SRC_LIST_OPEN)) &&
        (MSH_U8(MSH_CURRENT_TRACK) & 7u) == track;
}

uintptr_t msh_lane(unsigned track, unsigned ping)
{
    return track < 8u && ping < 2u ? MSH_LANE(ping, track) : 0;
}

int msh_view_open(unsigned track, unsigned ping, int sequenced, MshView *v)
{
    uintptr_t fp = msh_lane(track, ping);
    if (!fp) return 0;
    v->fp = fp;
    for (unsigned i = 0; i < 6u; ++i) v->main[i] = MSH_U16(fp + 2u * i), v->setup[i] = MSH_U8(fp + 24u + i);
    const uint16_t flex[6] = {
        v->main[MS_PTCH], (uint16_t)(v->setup[MS_STRT] << 8), v->main[MS_LEN],
        (uint16_t)(v->setup[MS_RATE] << 8), v->main[MS_RTRG], v->main[MS_RTIM],
    };
    /* LEN is a note length for the sequencer's trigs. A start the UI makes (the audition on a pick, AED's TRIM playback)
     * has no note: in TIME it stopped after LEN 0's quarter step (the owner's MKII, 18 December 2026: voice +22 was 1,
     * end 0x632 of 0x31951), so it gets LEN off and plays to the end, as on a FLEX track. */
    const uint8_t setup[6] = {v->setup[MS_LOOP], v->setup[MS_SLIC], sequenced ? MSH_LEN_TIME : MSH_LEN_OFF, MSH_RATE_PITCH, 0, 0};
    for (unsigned i = 0; i < 6u; ++i) MSH_U16(fp + 2u * i) = flex[i], MSH_U8(fp + 24u + i) = setup[i];
    MSH_U8(MSH_VOICE(track) + MSH_VOICE_TSTR) = 0;
    return 1;
}

void msh_view_close(unsigned track, const MshView *v)
{
    for (unsigned i = 0; i < 6u; ++i) MSH_U16(v->fp + 2u * i) = v->main[i], MSH_U8(v->fp + 24u + i) = v->setup[i];
    MSH_U8(MSH_VOICE(track) + MSH_VOICE_TSTR) = 0;
}

uint32_t msh_retrig_interval(unsigned rtim)
{
    if (rtim > 127u) return 0;
    unsigned index = 4u * rtim, shift = 0;          /* H2: 12 RTIM values an octave, 48 table entries an octave */
    while (index > 127u) index -= 48u, ++shift;
    return MSH_U32(MSH_RETRIG_TABLE + 4u * index) << shift;
}

void msh_retrig_trig(unsigned track, MshRetrig *r, const MshView *v)
{
    (void)track;
    r->count = v->main[MS_RTRG];                  /* as stock latches its RTRG: the lane halfword */
    r->interval = msh_retrig_interval(v->main[MS_RTIM] >> 8);
    r->armed = r->count && r->interval;
}

void msh_retrig_before(unsigned track, MshRetrig *r, const MshView *v)
{
    uintptr_t s = MSH_STATE(track);
    if (r->armed) {
        uint32_t interval = msh_retrig_interval(v->main[MS_RTIM] >> 8);
        if (interval) r->interval = interval;
        MSH_U32(s + MSH_STATE_INTERVAL) = r->interval;
        MSH_U32(s + MSH_STATE_COUNT) = r->count;
    } else MSH_U32(s + MSH_STATE_COUNT) = 0;        /* never the SPD stock latched from SRC+8 */
}

void msh_retrig_after(unsigned track, MshRetrig *r)
{
    if (!r->armed) return;
    r->count = MSH_U32(MSH_STATE(track) + MSH_STATE_COUNT);
    if (!r->count) r->armed = 0;
}
