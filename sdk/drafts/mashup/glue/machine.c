/* SPDX-License-Identifier: MIT
 * SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
 *
 * MASHUP's START and render callbacks (ot_machine_starts, ot_machines render), clean-room (glue.h).
 *
 * This slice plays a MASHUP track through stock's FLEX reader with MASHUP's own layout, its own retrigs
 * (MODWERK_MACHINE_OWN_RETRIG) and the real RATE mirrored for the DSP. The stretch itself (engine.c: the place,
 * restarts and fades) is wired in by msh_stretch(), a no-op until the reader plumbing (sample length and the
 * reader's position) is settled: PLAN.md, Render glue.
 */
#include "glue.h"

#ifndef MSH_FLEX_START
#define MSH_FLEX_START(t, s, f) ((int (*)(unsigned, unsigned, unsigned))(uintptr_t)0x4000f450u)(t, s, f)
#endif
#ifndef MSH_FLEX_RENDER
#define MSH_FLEX_RENDER(t, p, s, e) ((int (*)(unsigned, unsigned, unsigned, unsigned))(uintptr_t)0x40004008u)(t, p, s, e)
#endif

static MshRetrig retrig[8];

/* The stretch, between the native render and the view's close: nothing in this slice. */
__attribute__((weak)) void msh_stretch(unsigned track, const MshView *v, unsigned start, unsigned end)
{
    (void)track, (void)v, (void)start, (void)end;
}

int mashup_start(unsigned track, unsigned sample, unsigned flags)
{
    MshView v;
    if (!msh_view_open(track, &v)) return 0;      /* not this track's lane: stock never sees MASHUP's bytes */
    int result = MSH_FLEX_START(track, sample, flags);
    msh_retrig_trig(track, &retrig[track], &v);
    msh_view_close(track, &v);
    return result;
}

int mashup_render(unsigned track, unsigned ping, unsigned start, unsigned end)
{
    MshView v;
    if (!msh_view_open(track, &v)) return 0;
    msh_retrig_before(track, &retrig[track], &v);
    int result = MSH_FLEX_RENDER(track, ping, start, end);
    msh_retrig_after(track, &retrig[track]);
    msh_stretch(track, &v, start, end);
    msh_view_close(track, &v);
    msh_rate_mirror(track, &v);
    return result;
}
