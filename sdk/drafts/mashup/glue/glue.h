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
 *   render state 0x80004898 + 40 track (ot_emu on a development twin, stock FLEX, 11 December 2026): +4 the RTRG
 *     target as the SRC+8 halfword (0x0400 for four repeats), zeroed by stock when the run ends; +8 the repeats
 *     done, counting up from 0; +12 the phase, +28 added a frame (0xb400 at 120 BPM); a repeat restarts the
 *     reader when the phase passes +24, the interval from RTIM;
 *   voice 0x800049d8 + 168 track: +24 cached TSTR (FRACT);
 *   RATE mode byte 0: RATE acts on pitch (synth README: "applied when the mode byte fp@(27) is 0");
 *   the halfwords 0x80000a50 + 64 track + 2 slot hold the same values as the lane: a write there reached both
 *     lanes (ot_emu, 11 December 2026), so the glue never writes them.
 * Hypotheses, checked in ot_emu (development twin, 11 December 2026; emulator only, not hardware):
 *   H1 LEN mode 1 is TIME: confirmed, the note ends at (LEN + 1) / 4 steps;
 *   H2 0x400aae0c holds one long per RTIM value: false. It is an exponential table, 48 entries an octave, and stock's
 *      interval is table[4 RTIM - 48 k] << k (k the least that keeps the index within 127): RTIM 31, 43, 47, 63, 79
 *      and 91 matched exactly, 47 and 63 within 2 (stock keeps lower bits); msh_retrig_interval() computes that;
 *   H3 mirroring RATE into slot 3's halfword cured the crawl: it overwrote MASHUP's RTIM in the lane instead, so the
 *      mirror is gone. Reverse RATE on a MASHUP track moved stock's reader at full speed backwards in ot_emu; the
 *      audible rate was not measured.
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
#define MSH_AED_OPEN 0x460e5e4cu       /* nonzero while the audio editor is open (stock's AED key handler 0x4006e274) */
#define MSH_SRC_LIST_OPEN 0x460e70e0u  /* nonzero while SRC SETUP's list window is open (the base's pool window test) */
#define MSH_TRANSPORT 0x800065b8u      /* 1 playing, 0 stopped, 2 paused (docs/OCTATRACK_DRIVING.md) */
#define MSH_CURRENT_TRACK 0x100b14ccu  /* the selected track, low 3 bits */
#define MSH_PING 0x800000e0u   /* the lane stock's START reads: MSH_LANE([MSH_PING], track), from the UI's auditions too */
#define MSH_STATE(t) (0x80004898u + 40u * (t))
#define MSH_STATE_COUNT 4u    /* the RTRG target halfword; stock zeroes it when the run ends */
#define MSH_STATE_DONE 8u     /* repeats done, counting up */
#define MSH_STATE_INTERVAL 24u
#define MSH_VOICE(t) (0x800049d8u + 168u * (t))
#define MSH_VOICE_TSTR 24u
#define MSH_DSP_SRC(t) (0x80000a50u + 64u * (t))
#define MSH_RETRIG_TABLE 0x400aae0cu
#define MSH_CURSOR 0x80001c80u   /* the packer's cursor: where the next track's packet goes (stretch.c) */
#define MSH_VOICE_READ 0x44u     /* the next frame stock's reader reads */

#define MSH_LEN_OFF 0u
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
int msh_preview(unsigned track);
uintptr_t msh_lane(unsigned track, unsigned ping);
/* Show stock a plain FLEX track: MASHUP's values moved to stock's places, LEN as TIME, RATE on pitch, TSTR and
 * TSNS off. Returns 0 (nothing touched) when the packer is not on this track's lane. */
int msh_view_open(unsigned track, unsigned ping, int sequenced, MshView *v);
/* Put MASHUP's bytes back exactly, and keep stock's cached TSTR off. */
void msh_view_close(unsigned track, const MshView *v);

/* The retrig interval stock derives from an RTIM value (H2, measured): table[4 r - 48 k] << k; 0 above 127. */
uint32_t msh_retrig_interval(unsigned rtim);
/* A trig on a MASHUP track: arm its retrigs from its real RTRG and RTIM (the view already open). */
void msh_retrig_trig(unsigned track, MshRetrig *r, const MshView *v);
/* Around each native render: put the track's own target and interval in stock's render state before, take the
 * target back after (stock zeroes it when the run ends). The base keeps them under MODWERK_MACHINE_OWN_RETRIG. */
void msh_retrig_before(unsigned track, MshRetrig *r, const MshView *v); /* RTIM read live: locks and LFOs act */
void msh_retrig_after(unsigned track, MshRetrig *r);

/* The stretch (stretch.c, engine.c): a trig after stock's START (the view still open), and each render after stock's,
 * given the render wrap begun before it (modwerk_flex.h: where the packet goes and where the reader was). */
struct modwerk_flex_render;
void msh_stretch_trig(unsigned track, const MshView *v);
void msh_stretch_off(unsigned track);
void msh_stretch(unsigned track, const MshView *v, unsigned start, unsigned end, struct modwerk_flex_render *r);

#endif
