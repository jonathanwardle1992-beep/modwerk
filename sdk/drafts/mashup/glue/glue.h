/* SPDX-License-Identifier: MIT
 * SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
 *
 * MASHUP's native FLEX glue: what stock must see around its START and render calls on a MASHUP track, the
 * track's own retrigs, and the play rate stock reads outside those calls.
 *
 * Written clean-room from PLAN.md, docs/module-guides/machines.md, HOOKS.md and the base headers, without
 * reading AMIGA's amiga.c or the 8 December mashup.c (PLAN.md, Jannik's answer).
 *
 * MASHUP's bytes, in stock's FLEX places (the 8 December layout, kept 11 December 2026):
 *   lane MAIN halfwords (value << 8 | fraction), fp + 2 slot:  0 PTCH, 1 LEN, 2 RTRG, 3 RTIM, 4 SPD, 5 GRN
 *   lane SETUP bytes, fp + 24 + slot:                          0 LOOP, 1 SLIC, 2 STRT, 3 RATE, 4 STR, 5 RPT
 * Stock's FLEX reads the same places as:
 *   MAIN  0 PTCH, 1 STRT, 2 LEN, 3 RATE, 4 RTRG, 5 RTIM
 *   SETUP 0 LOOP, 1 SLIC, 2 LEN mode, 3 RATE mode, 4 TSTR, 5 TSNS
 *
 * Facts used, and where from:
 *   the lane: 0x80000510 + 384 ping + 48 track; the packer's current lane pointer 0x800062a8 (FRACT's
 *     native_source.h, synth README "the per-frame record");
 *   render state 0x80004898 + 40 track: +4 the RTRG count as stock latches it (the SRC+8 halfword, the
 *     registry's host fixture), +24 the retrig interval from RTIM (synth README);
 *   voice 0x800049d8 + 168 track: +24 cached TSTR (FRACT);
 *   RATE mode byte 0: RATE acts on pitch (synth README: "applied when the mode byte fp@(27) is 0");
 *   the SRC page's DSP halfwords 0x80000a50 + 64 track + 2 slot, value << 8 (machines.md).
 * Hypotheses, each a first emulator check (TESTING.md, glue):
 *   H1 LEN mode 1 is TIME;
 *   H2 stock's retrig-interval table 0x400aae0c holds one long per RTIM value;
 *   H3 the reverse crawl is the DSP reading slot 3 (RTIM here) as RATE between MASHUP's calls, so mirroring
 *      the real RATE into the DSP halfword cures it.
 */
#ifndef MSH_GLUE_H
#define MSH_GLUE_H

#include <stdint.h>

#ifndef MSH_U8
#define MSH_U8(a) (*(volatile uint8_t *)(uintptr_t)(a))
#define MSH_U16(a) (*(volatile uint16_t *)(uintptr_t)(a))
#define MSH_U32(a) (*(volatile uint32_t *)(uintptr_t)(a))
#endif

#define MSH_LANE(ping, t) (0x80000510u + 384u * (ping) + 48u * (t))
#define MSH_LANE_NOW 0x800062a8u
#define MSH_STATE(t) (0x80004898u + 40u * (t))
#define MSH_STATE_COUNT 4u
#define MSH_STATE_INTERVAL 24u
#define MSH_VOICE(t) (0x800049d8u + 168u * (t))
#define MSH_VOICE_TSTR 24u
#define MSH_DSP_SRC(t) (0x80000a50u + 64u * (t))
#define MSH_RETRIG_TABLE 0x400aae0cu

#define MSH_LEN_TIME 1u     /* H1 */
#define MSH_RATE_PITCH 0u

/* MASHUP's slots in the lane */
enum { MS_PTCH, MS_LEN, MS_RTRG, MS_RTIM, MS_SPD, MS_GRN };
enum { MS_LOOP, MS_SLIC, MS_STRT, MS_RATE, MS_STR, MS_RPT };

/* The lane as MASHUP stored it, kept while stock sees its FLEX view. */
typedef struct MshView {
    uintptr_t fp;
    uint16_t main[6];
    uint8_t setup[6];
} MshView;

/* A track's own retrigs: what stock's count was left at, and whether a trig armed it. */
typedef struct MshRetrig {
    uint32_t count, interval;
    uint8_t armed;
} MshRetrig;

/* The track's lane in the frame being built, or 0 when the packer is not on it. */
uintptr_t msh_lane(unsigned track);
/* Show stock a plain FLEX track: MASHUP's values moved to stock's places, LEN as TIME, RATE on pitch, TSTR and
 * TSNS off. Returns 0 (nothing touched) when the packer is not on this track's lane. */
int msh_view_open(unsigned track, MshView *v);
/* Put MASHUP's bytes back exactly, and keep stock's cached TSTR off. */
void msh_view_close(unsigned track, const MshView *v);

/* The retrig interval stock derives from an RTIM value (H2); 0 when it cannot be read. */
uint32_t msh_retrig_interval(unsigned rtim);
/* A trig on a MASHUP track: arm its retrigs from its real RTRG and RTIM (the view already open). */
void msh_retrig_trig(unsigned track, MshRetrig *r, const MshView *v);
/* Around each native render: put the track's own count and interval in stock's render state before, take the
 * count back after (stock may run it down). The base keeps them under MODWERK_MACHINE_OWN_RETRIG. */
void msh_retrig_before(unsigned track, MshRetrig *r, const MshView *v); /* RTIM read live: locks and LFOs act */
void msh_retrig_after(unsigned track, MshRetrig *r);

/* H3: keep the real RATE where the DSP reads SRC slot 3, every frame. */
void msh_rate_mirror(unsigned track, const MshView *v);

#endif
