/* SPDX-License-Identifier: MIT
 * Host check of MASHUP's glue (glue.c, machine.c) over a synthetic model of the memory it touches. */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static uint8_t lanes[2 * 384], states[8 * 40], voices[8 * 168], dsp[8 * 64], table[128 * 4], now[4], cursor[4], pingw[4], aedw[4], curw[1], listw[4], transw[4];
static uint8_t *at(uint32_t a)
{
    struct { uint32_t base, size; uint8_t *bytes; } seg[] = {
        {0x80000510u, sizeof lanes, lanes}, {0x80004898u, sizeof states, states}, {0x800049d8u, sizeof voices, voices},
        {0x80000a50u, sizeof dsp, dsp}, {0x400aae0cu, sizeof table, table}, {0x800062a8u, 4, now},
        {0x80001c80u, 4, cursor}, {0x800000e0u, 4, pingw}, {0x460e5e4cu, 4, aedw}, {0x100b14ccu, 1, curw}, {0x460e70e0u, 4, listw}, {0x800065b8u, 4, transw},
    };
    for (unsigned i = 0; i < sizeof seg / sizeof *seg; ++i)
        if (a - seg[i].base < seg[i].size) return seg[i].bytes + (a - seg[i].base);
    fprintf(stderr, "unmapped %#x\n", a); exit(2);
}
#define MSH_U8(a) (*(volatile uint8_t *)at((uint32_t)(a)))
#define MSH_U16(a) (*(volatile uint16_t *)at((uint32_t)(a)))
#define MSH_U32(a) (*(volatile uint32_t *)at((uint32_t)(a)))
#define MODWERK_FLEX_ADDR(a) ((uintptr_t)at((uint32_t)(a)))

/* Stock, as far as these tests need: START and render record the view they were shown; a render with a target
 * at +4 counts one repeat up at +8 and zeroes the target when the run ends (ot_emu, 11 December 2026). */
static uint16_t seen_main[6]; static uint8_t seen_setup[6]; static uint32_t seen_count, seen_interval;
static unsigned starts, renders;
static void seen(unsigned t)
{
    uint32_t fp = 0x80000510u + 384 * *(uint32_t *)pingw + 48 * t;   /* the lane stock reads: its ping's */
    for (unsigned i = 0; i < 6; ++i) seen_main[i] = MSH_U16(fp + 2 * i), seen_setup[i] = MSH_U8(fp + 24 + i);
    seen_count = MSH_U32(0x80004898u + 40 * t + 4), seen_interval = MSH_U32(0x80004898u + 40 * t + 24);
}
static int fake_start(unsigned t, unsigned s, unsigned f) { (void)s, (void)f; seen(t); ++starts; return 7; }
static int fake_render(unsigned t, unsigned p, unsigned s, unsigned e)
{
    (void)p, (void)s; seen(t); ++renders;
    uint32_t c = MSH_U32(0x80004898u + 40 * t + 4), done = MSH_U32(0x80004898u + 40 * t + 8);
    if (c) {
        MSH_U32(0x80004898u + 40 * t + 8) = ++done;
        if (done >= c >> 8) MSH_U32(0x80004898u + 40 * t + 4) = 0;
    }
    return (int)e;
}
#define MSH_FLEX_START(t, s, f) fake_start(t, s, f)
#define MSH_FLEX_RENDER(t, p, s, e) fake_render(t, p, s, e)
#include "glue.c"
#include "machine.c"
#include "../engine.c"
#include "stretch.c"

static unsigned failures;
#define CHECK(x) do { if (!(x)) { failures++; fprintf(stderr, "%s:%d: %s\n", __FILE__, __LINE__, #x); } } while (0)

/* MASHUP's bytes: PTCH +0, LEN 0x5500, RTRG 0x0400 (4), RTIM 0x1000 (16), SPD 0x2000 (32), GRN 0x4000 (64);
 * LOOP 1, SLIC 0, STRT 10, RATE 0x51 (backwards), STR 3, RPT 1. */
static const uint16_t MAIN[6] = {0x4000, 0x5500, 0x0400, 0x1000, 0x2000, 0x4000};
static const uint8_t SETUP[6] = {1, 0, 10, 0x51, 3, 1};
static void lane(unsigned ping, unsigned t)
{
    uint32_t fp = 0x80000510u + 384 * ping + 48 * t;
    for (unsigned i = 0; i < 6; ++i) MSH_U16(fp + 2 * i) = MAIN[i], MSH_U8(fp + 24 + i) = SETUP[i];
    *(uint32_t *)now = fp, *(uint32_t *)pingw = ping;
}
static int lane_is_mashup(unsigned ping, unsigned t)
{
    uint32_t fp = 0x80000510u + 384 * ping + 48 * t;
    for (unsigned i = 0; i < 6; ++i) if (MSH_U16(fp + 2 * i) != MAIN[i] || MSH_U8(fp + 24 + i) != SETUP[i]) return 0;
    return 1;
}

int main(void)
{
    /* H2: stock's interval is table[4 r - 48 k] << k (measured at RTIM 31, 43, 47, 63, 79, 91). */
    for (unsigned r = 0; r < 128; ++r) MSH_U32(0x400aae0cu + 4 * r) = 1000u + r;
    CHECK(msh_retrig_interval(0) == 1000u && msh_retrig_interval(31) == 1124u && msh_retrig_interval(43) == 1124u << 1);
    CHECK(msh_retrig_interval(63) == 1108u << 3 && msh_retrig_interval(91) == 1124u << 5);
    CHECK(msh_retrig_interval(127) == 1124u << 8 && msh_retrig_interval(128) == 0);
    for (unsigned r = 0; r < 128; ++r) MSH_U32(0x400aae0cu + 4 * r) = r ? 1000u + r : 0;
    for (unsigned ping = 0; ping < 2; ++ping) for (unsigned t = 0; t < 8; ++t) {
        memset(states, 0, sizeof states); memset(dsp, 0, sizeof dsp); memset(retrig, 0, sizeof retrig);
        lane(ping, t);
        MSH_U8(0x800049d8u + 168 * t + 24) = 2;                 /* a stale cached TSTR */
        /* START: stock sees plain FLEX in its own places, and MASHUP's bytes come back exactly. */
        CHECK(mashup_start(t, 3, 0x20) == 7);
        const uint16_t flex[6] = {0x4000, 10 << 8, 0x5500, 0x51 << 8, 0x0400, 0x1000};
        const uint8_t fsetup[6] = {1, 0, MSH_LEN_TIME, MSH_RATE_PITCH, 0, 0};
        CHECK(!memcmp(seen_main, flex, sizeof flex) && !memcmp(seen_setup, fsetup, sizeof fsetup));
        CHECK(lane_is_mashup(ping, t) && !MSH_U8(0x800049d8u + 168 * t + 24));
        /* Its retrigs are its own: the count from RTRG (not SPD's 0x2000, which stock latched from SRC+8),
         * the interval stock derives from RTIM 16 (table[64]), and the target stays while the run lasts. */
        MSH_U32(0x80004898u + 40 * t + 4) = 0x2000;
        CHECK(mashup_render(t, ping, 0, 8) == 8);
        CHECK(seen_count == 0x0400 && seen_interval == 1064u);
        MSH_U32(0x80004898u + 40 * t + 4) = 0x2000;              /* the builder latches SPD again: ignored */
        CHECK(mashup_render(t, ping, 8, 16) == 16);
        CHECK(seen_count == 0x0400 && seen_interval == 1064u);
        CHECK(lane_is_mashup(ping, t));
        /* The halfwords behind the lane are never written: a write there replaced RTIM (H3). */
        CHECK(MSH_U16(0x80000a50u + 64 * t + 6) == 0);
        /* The run ends after four repeats: the target is zeroed and stays so. */
        mashup_render(t, ping, 16, 24), mashup_render(t, ping, 24, 32);
        CHECK(MSH_U32(0x80004898u + 40 * t + 4) == 0 && !retrig[t].armed);
        mashup_render(t, ping, 32, 40);
        CHECK(seen_count == 0);
        /* A trig with RTRG 0: no retrigs, and the latched SPD never reaches stock as a count. */
        MSH_U16(*(uint32_t *)now + 4) = 0;
        mashup_start(t, 3, 0);
        MSH_U32(0x80004898u + 40 * t + 4) = 0x2000;
        mashup_render(t, ping, 0, 16);
        CHECK(seen_count == 0);
        /* RTIM whose interval reads 0 (#1051's case): not armed, count 0. */
        lane(ping, t); MSH_U16(*(uint32_t *)now + 6) = 0;
        mashup_start(t, 3, 0);
        MSH_U32(0x80004898u + 40 * t + 4) = 0x2000;
        mashup_render(t, ping, 0, 16);
        CHECK(seen_count == 0);
        /* A start from the UI (the audition on a pick, AED's TRIM playback): the packer's lane pointer names another
         * track's lane, or none, and stock still reads its ping's lane: it sees the FLEX view there (on the unit, 18
         * December 2026, RTRG 0 read as LEN gave a 1/128 loop). */
        const uint8_t usetup[6] = {1, 0, MSH_LEN_OFF, MSH_RATE_PITCH, 0, 0};   /* no note: LEN off, the whole sample */
        lane(ping, t); *(uint32_t *)now = 0x80000510u + 384 * ping + 48 * ((t + 1) % 8);
        CHECK(mashup_start(t, 3, 0x20) == 7);
        CHECK(!memcmp(seen_main, flex, sizeof flex) && !memcmp(seen_setup, usetup, sizeof usetup) && lane_is_mashup(ping, t));
        lane(ping, t); *(uint32_t *)now = 0;
        CHECK(mashup_start(t, 3, 0x20) == 7 && !memcmp(seen_main, flex, sizeof flex) && !memcmp(seen_setup, usetup, sizeof usetup));
        CHECK(lane_is_mashup(ping, t));
        /* A preview (AED open, or the SRC list, on this track): stock's own values stay in the lane untouched, START and
         * render run as stock's, and no retrigs arm. On another track MASHUP's view applies as usual. */
        for (unsigned k = 0; k < 2; ++k) {
            lane(ping, t); if (k) MSH_U32(0x460e70e0u) = 1; else MSH_U32(0x460e5e4cu) = 0x46c7d34cu;
            curw[0] = (uint8_t)(0x10 | t);
            uint32_t fp = 0x80000510u + 384 * ping + 48 * t;
            for (unsigned i = 0; i < 6; ++i) MSH_U16(fp + 2 * i) = flex[i], MSH_U8(fp + 24 + i) = 0;   /* stock's values */
            unsigned s0 = starts, r0 = renders;
            CHECK(mashup_start(t, 3, 0x20) == 7 && starts == s0 + 1 && !memcmp(seen_main, flex, sizeof flex) && !retrig[t].armed);
            CHECK(mashup_render(t, ping, 0, 8) == 8 && renders == r0 + 1 && !memcmp(seen_main, flex, sizeof flex));
            lane(ping, t); curw[0] = (uint8_t)((t + 1) % 8);
            CHECK(mashup_start(t, 3, 0x20) == 7 && !memcmp(seen_setup, fsetup, sizeof fsetup) && lane_is_mashup(ping, t));
            /* The sequencer playing: the trigs are MASHUP's own, with the window open or not. */
            lane(ping, t); curw[0] = (uint8_t)t; MSH_U32(0x800065b8u) = 1;
            CHECK(mashup_start(t, 3, 0x20) == 7 && !memcmp(seen_setup, fsetup, sizeof fsetup) && lane_is_mashup(ping, t));
            MSH_U32(0x800065b8u) = 0, MSH_U32(0x460e5e4cu) = 0, MSH_U32(0x460e70e0u) = 0;
        }
        /* A ping that names no lane: nothing is touched and stock is not called. */
        lane(ping, t); *(uint32_t *)pingw = 2;
        unsigned s = starts, r = renders;
        CHECK(mashup_start(t, 3, 0) == 0 && mashup_render(t, 2, 0, 16) == 0 && starts == s && renders == r);
        CHECK(lane_is_mashup(ping, t));
    }
    if (failures) fprintf(stderr, "%u failed\n", failures); else puts("glue: all checks pass");
    return failures != 0;
}
