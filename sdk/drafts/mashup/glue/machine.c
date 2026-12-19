/* SPDX-License-Identifier: MIT
 * SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
 *
 * MASHUP's START and render callbacks (ot_machine_starts, ot_machines render), clean-room (glue.h).
 *
 * This slice plays a MASHUP track through stock's FLEX reader with MASHUP's own layout and its own retrigs
 * (MODWERK_MACHINE_OWN_RETRIG). The RATE mirror is gone: it overwrote MASHUP's RTIM (glue.h, H3). The stretch
 * (engine.c: the place, restarts and fades) acts after each native render through msh_stretch() (stretch.c).
 */
#include "glue.h"
#include "modwerk_flex.h"

#ifndef MSH_FLEX_START
#define MSH_FLEX_START(t, s, f) ((int (*)(unsigned, unsigned, unsigned))(uintptr_t)0x4000f450u)(t, s, f)
#endif
#ifndef MSH_FLEX_RENDER
#define MSH_FLEX_RENDER(t, p, s, e) ((int (*)(unsigned, unsigned, unsigned, unsigned))(uintptr_t)0x40004008u)(t, p, s, e)
#endif

static MshRetrig retrig[8];

#ifdef MSH_DEBUG
/* Emulator probe only (never in a release build): the last packet and the stretch's state for track 0. */
volatile struct {
    uint32_t magic, seq, start, end, cur0, cur1, hdr[4], pos0, pos1, restarts, last_target;
    uint32_t jump_sum, jump_n, step_sum, step_n, at_sum; int32_t data[8];   /* splices: |jump| after a restart, else */
} msh_dbg = {.magic = 0x4d534844u, .seq = 0};
static int16_t dbg_last;
static uint8_t dbg_spliced;
#endif

int mashup_start(unsigned track, unsigned sample, unsigned flags)
{
    MshView v;
    /* START reads the lane its ping names, also for the UI's starts, so the view goes there. A preview (AED's TRIM playback,
     * the audition in the sample list) starts in the packer like a trig but has no note: while AED or the SRC list is open
     * on this track it plays the sample as it is, as on a FLEX track: LEN off, no stretch, no retrigs (the owner's MKII, 19
     * December 2026: TIME cut both previews to a quarter step, and with LEN off AED's played backwards under the stretch). */
    unsigned ping = MSH_U32(MSH_PING);
    int preview = (MSH_U32(MSH_AED_OPEN) || MSH_U32(MSH_SRC_LIST_OPEN)) && (MSH_U8(MSH_CURRENT_TRACK) & 7u) == track;
    if (!msh_view_open(track, ping, MSH_U32(MSH_LANE_NOW) == MSH_LANE(ping, track) && !preview, &v)) return 0;
    int result = MSH_FLEX_START(track, sample, flags);
    if (preview) {
        retrig[track].armed = 0;
        msh_stretch_off(track);
    } else {
        msh_retrig_trig(track, &retrig[track], &v);
        msh_stretch_trig(track, &v);
    }
    msh_view_close(track, &v);
    return result;
}

int mashup_render(unsigned track, unsigned ping, unsigned start, unsigned end)
{
    MshView v;
    if (!msh_view_open(track, ping, 1, &v)) return 0;
    msh_retrig_before(track, &retrig[track], &v);
    struct modwerk_flex_render wrap;
    modwerk_flex_render_begin(modwerk_flex_voice(track), &wrap);
    int result = MSH_FLEX_RENDER(track, ping, start, end);
    msh_retrig_after(track, &retrig[track]);
    msh_stretch(track, &v, start, end, &wrap);
#ifdef MSH_DEBUG
    if (track == 0u) {
        uintptr_t packet = wrap.packet;
        int32_t was = wrap.was;
        uint32_t now = MSH_U32(MSH_VOICE(track) + MSH_VOICE_READ);
        msh_dbg.start = start, msh_dbg.end = end, msh_dbg.cur0 = packet, msh_dbg.cur1 = MSH_U32(MSH_CURSOR);
        for (unsigned i = 0; i < 4u; ++i) msh_dbg.hdr[i] = MSH_U32(packet + 4u * i);
        for (unsigned i = 0; i < 8u; ++i) msh_dbg.data[i] = (int32_t)MSH_U32(packet + 16u + 4u * i);
        unsigned n = msh_dbg.hdr[0] & 0xffu;
        if (n && msh_dbg.cur1 - packet == 16u + 8u * n) {
            int16_t first = (int16_t)(MSH_U32(packet + 16u) >> 16);
            int32_t d = first - dbg_last;
            if (d < 0) d = -d;
            if (dbg_spliced) msh_dbg.jump_sum += (uint32_t)d, msh_dbg.jump_n++, msh_dbg.at_sum += (uint32_t)(first < 0 ? -first : first);
            else msh_dbg.step_sum += (uint32_t)d, msh_dbg.step_n++;
            dbg_last = (int16_t)(MSH_U32(packet + 8u + 8u * n) >> 16);
            dbg_spliced = now != (uint32_t)was + ((int16_t)MSH_U16(MSH_VOICE(track) + 0x24u) < 0 ? -n : n);
            if (dbg_spliced) msh_dbg.restarts++, msh_dbg.last_target = now;
        }
        msh_dbg.pos0 = (uint32_t)was, msh_dbg.pos1 = now;
        msh_dbg.seq++;
    }
#endif
    msh_view_close(track, &v);
    return result;
}
