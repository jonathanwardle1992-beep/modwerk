/* SPDX-License-Identifier: MIT
 * Host check of MASHUP's stretch wiring (stretch.c over engine.c) against a synthetic stock FLEX reader that packs
 * source frames the way ot_emu showed (stretch.c's header). Not stock code: a model of what the glue sees. */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define LEN 48000
static uint8_t lanes[2 * 384], states[8 * 40], voices[8 * 168], dsp[8 * 64], table[128 * 4], now[4], cursor[4], pingw[4], aedw[4], curw[1], listw[4], transw[4];
static uint8_t packets[4096], slot[44], settings[0x118], bpm24[4];
static int16_t pcm_mem[LEN * 2];
static uint8_t *at(uint32_t a)
{
    struct { uint32_t base, size; uint8_t *bytes; } seg[] = {
        {0x80000510u, sizeof lanes, lanes}, {0x80004898u, sizeof states, states}, {0x800049d8u, sizeof voices, voices},
        {0x80000a50u, sizeof dsp, dsp}, {0x400aae0cu, sizeof table, table}, {0x800062a8u, 4, now}, {0x800000e0u, 4, pingw}, {0x460e5e4cu, 4, aedw}, {0x100b14ccu, 1, curw}, {0x460e70e0u, 4, listw}, {0x800065b8u, 4, transw},
        {0x80001c80u, 4, cursor}, {0x80001ca0u, sizeof packets, packets}, {0x46c922c4u, sizeof slot, slot},
        {0x41100000u, sizeof pcm_mem, (uint8_t *)pcm_mem}, {0x100b14f0u, sizeof settings, settings},
        {0x8000181cu, 4, bpm24},
    };
    for (unsigned i = 0; i < sizeof seg / sizeof *seg; ++i)
        if (a - seg[i].base < seg[i].size) return seg[i].bytes + (a - seg[i].base);
    fprintf(stderr, "unmapped %#x\n", a); exit(2);
}
#define MSH_U8(a) (*(volatile uint8_t *)at((uint32_t)(a)))
#define MSH_U16(a) (*(volatile uint16_t *)at((uint32_t)(a)))
#define MSH_U32(a) (*(volatile uint32_t *)at((uint32_t)(a)))
#define MODWERK_FLEX_ADDR(a) ((uintptr_t)at((uint32_t)(a)))

#define VOICE 0x800049d8u
#define PACKET 0x80001ca0u
/* The sample: a ramp per 40 frames crossing zero upwards at every 20 + 40 k. */
static int16_t sample(int32_t f) { return f < 0 || f >= LEN ? 0 : (int16_t)(((f % 40) - 20) * 1500); }
static unsigned lookups;
static uint64_t frame_at(uintptr_t v, int32_t f)
{
    (void)v; ++lookups;
    int32_t run = 1536 - f % 1536;                    /* pages of 1536 frames, as stock's */
    if (run > LEN - f) run = LEN - f;
    return (uint64_t)(0x41100000u + 4u * (uint32_t)f) << 32 | (uint32_t)run;
}
#define MSH_FRAME_AT(v, f) frame_at(v, f)
#define MODWERK_FLEX_FRAME_AT(v, f) frame_at(v, f)
#define MSH_PTR(a) ((void *)at((uint32_t)(a)))

/* Stock's FLEX reader, modelled: START puts the reader at the note's first frame; each render packs the frames it
 * reads (pitch Q16, signed) and moves on, stopping at the note's end unless it loops. */
static int32_t pitch = 65536, first = 0, end_ = LEN;
static uint32_t frac, silent;
static int32_t last;   /* the reader after the last call, 0 after a trig */
static int fake_start(unsigned t, unsigned s, unsigned f)
{
    (void)s, (void)f;
    uint32_t v = VOICE + 168 * t;
    MSH_U8(v) = 0xff, MSH_U32(v + 4) = 0x46c922c4u, MSH_U32(v + 8) = 0x100b14f0u, MSH_U32(v + 0x10) = 11, MSH_U8(v + 0x14) = 1;
    MSH_U16(v + 0x24) = pitch < 0 ? (uint16_t)0xc000 : 0x4000;
    MSH_U32(v + 0x28) = (uint32_t)first, MSH_U32(v + 0x2c) = (uint32_t)end_;
    MSH_U32(v + 0x44) = MSH_U32(v + 0x48) = (uint32_t)(pitch < 0 ? end_ - 1 : first);
    frac = 0;
    return 7;
}
static int fake_render(unsigned t, unsigned p, unsigned s, unsigned e)
{
    (void)p;
    uint32_t v = VOICE + 168 * t, n = e - s, cur = *(uint32_t *)cursor;
    if (!MSH_U8(v) || silent) return (int)e;
    uint32_t mag = (uint32_t)(pitch < 0 ? -pitch : pitch), total = frac + mag * n, in = total >> 16;
    frac = total & 0xffffu;
    MSH_U32(cur) = n << 8 | in, MSH_U32(cur + 4) = 0, MSH_U32(cur + 8) = mag << 10, MSH_U32(cur + 12) = 0;
    int32_t r = (int32_t)MSH_U32(v + 0x44), step = pitch < 0 ? -1 : 1;
    for (uint32_t i = 0; i < in; ++i, r += step)
        MSH_U32(cur + 16 + 8 * i) = MSH_U32(cur + 20 + 8 * i) = (uint32_t)sample(r) << 16;
    if (r >= end_ || r < first) MSH_U8(v) = 0;
    MSH_U32(v + 0x44) = MSH_U32(v + 0x48) = (uint32_t)r;
    *(uint32_t *)cursor = cur + 16 + 8 * in;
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

/* MAIN PTCH LEN RTRG RTIM SPD GRN (value << 8); SETUP LOOP SLIC STRT RATE STR RPT. */
static void setup(unsigned spd, unsigned grn, unsigned loop, unsigned rate, unsigned str, unsigned rpt)
{
    uint16_t main[6] = {64 << 8, 127 << 8, 0, 43 << 8, (uint16_t)(spd << 8), (uint16_t)(grn << 8)};
    uint8_t set[6] = {(uint8_t)loop, 0, 0, (uint8_t)rate, (uint8_t)str, (uint8_t)rpt};
    memset(lanes, 0, sizeof lanes), memset(states, 0, sizeof states), memset(voices, 0, sizeof voices);
    for (unsigned ping = 0; ping < 2; ++ping) {
        uint32_t fp = 0x80000510u + 384 * ping;
        for (unsigned i = 0; i < 6; ++i) MSH_U16(fp + 2 * i) = main[i], MSH_U8(fp + 24 + i) = set[i];
    }
    *(uint32_t *)now = 0x80000510u;
    memset(slot, 0, sizeof slot), MSH_U32(0x46c922c4u + 0x10) = LEN, MSH_U32(0x46c922c4u + 0x14) = 11;
    (void)mashup_start(0, 0, 0);
    last = 0;
}
/* One render call of 16 output samples; returns the reader after it, and whether the glue moved it. */
static int32_t call(int *moved)
{
    *(uint32_t *)cursor = PACKET;
    (void)mashup_render(0, 0, 0, 16);
    uint32_t head = MSH_U32(PACKET), in = head & 0xff;
    int32_t r = (int32_t)MSH_U32(VOICE + 0x44);
    int32_t natural = (int32_t)MSH_U32(PACKET + 16) >> 16;    /* not used: frames are checked by the fade tests */
    (void)natural;
    *moved = last && r != last + (pitch < 0 ? -(int32_t)in : (int32_t)in) && MSH_U8(VOICE);
    last = r;
    return r;
}
static int32_t run(unsigned calls, unsigned *restarts)
{
    int moved; int32_t r = 0; *restarts = 0;
    for (unsigned i = 0; i < calls && MSH_U8(VOICE); ++i) { r = call(&moved); *restarts += (unsigned)moved; }
    return r;
}

int main(void)
{
    for (unsigned i = 0; i < 128; ++i) *(uint32_t *)(table + 4 * i) = 1000 + i;
    for (int32_t f = 0; f < LEN; ++f) pcm_mem[2 * f] = pcm_mem[2 * f + 1] = sample(f);   /* Flex RAM */
    unsigned restarts;
    int32_t r;

    /* SPD 64 at PTCH 0, STR ON: FLEX, no restarts. */
    pitch = 65536, first = 0, end_ = LEN;
    setup(64, 64, 0, 127, MSH_ON, MSH_ANCH);
    CHECK(live[0]);
    r = run(1000, &restarts);
    CHECK(restarts == 0);
    CHECK(r > 15900 && r <= 16000);   /* 1000 calls of 16 frames, from 0 */

    /* SPD 32 at PTCH 0: half speed, the same pitch (the reader keeps moving a frame a sample between restarts). */
    setup(32, 64, 0, 127, MSH_ON, MSH_ANCH);
    r = run(1000, &restarts);
    CHECK(restarts > 10);   /* a restart a cycle (GRN 64: 1120 samples) */
    CHECK(r > 8000 - 1200 && r < 8000 + 1200);   /* 16000 samples at half speed: 8000, within a cycle */
    CHECK(engine[0].place >= 7900 && engine[0].place <= 8100);

    /* PTCH +12 at SPD 64: the reader runs twice as fast, the place keeps the length. */
    pitch = 131072;
    setup(64, 64, 0, 127, MSH_ON, MSH_ANCH);
    r = run(1000, &restarts);
    CHECK(restarts > 10);   /* a restart a cycle (GRN 64: 1120 samples) */
    CHECK(engine[0].place >= 15900 && engine[0].place <= 16100);
    CHECK(r > 16000 - 2600 && r < 16000 + 2600);
    pitch = 65536;

    /* GRN sweep at SPD 32: a longer cycle, fewer restarts. */
    unsigned by_grn[3], k = 0;
    for (unsigned grn = 0; grn <= 127; grn += 63) {
        setup(32, grn, 0, 127, MSH_ON, MSH_ANCH);
        (void)run(1000, &by_grn[k++]);
    }
    CHECK(by_grn[0] > by_grn[1] && by_grn[1] > by_grn[2]);

    /* ON fades the packet after a restart; HARD leaves it as stock packed it. */
    for (unsigned str = MSH_ON; str <= MSH_HARD; str += MSH_HARD - MSH_ON) {
        setup(32, 0, 0, 127, str, MSH_ANCH);
        int moved = 0; unsigned guard = 0;
        while (!moved && guard++ < 1000) (void)call(&moved);
        int32_t out = engine[0].out_at;   /* the outgoing reader, before the next packet */
        (void)call(&moved);
        int16_t got = (int16_t)(MSH_U32(PACKET + 16) >> 16), incoming = sample(engine[0].target);
        (void)incoming;
        if (str == MSH_ON) CHECK(got > sample(out) - 400 && got < sample(out) + 400);   /* 1/96 of the way in */
        else CHECK(engine[0].fading == 0);
    }

    /* ZERO restarts on an upward zero crossing of the sample, near the place. */
    setup(32, 64, 0, 127, MSH_ZERO, MSH_ANCH);
    { int moved = 0; unsigned guard = 0, seen = 0;
      while (seen < 5 && guard++ < 2000) { (void)call(&moved); if (moved) { CHECK(engine[0].target % 40 == 20); ++seen; } }
      CHECK(seen == 5); }

    /* A repeat from stock's retrig: ANCH goes back to the anchor, ROLL to the place. */
    for (unsigned rpt = MSH_ANCH; rpt <= MSH_ROLL; ++rpt) {
        setup(32, 64, 0, 127, MSH_ON, rpt);
        (void)run(300, &restarts);
        int32_t place = engine[0].place;
        MSH_U32(0x80004898u + 8) = 1;     /* stock counted a repeat */
        int moved; r = call(&moved);
        if (rpt == MSH_ANCH) CHECK(engine[0].target == 0 && r == 0);
        else CHECK(engine[0].target >= place - 8 && engine[0].target <= place + 16 && r == engine[0].target);
    }

    /* A slice (first..end): every restart lands inside it, and the note ends there without LOOP. */
    first = 10000, end_ = 12000;
    setup(32, 64, 0, 127, MSH_ON, MSH_ANCH);
    { int moved; unsigned guard = 0;
      while (MSH_U8(VOICE) && guard++ < 5000) { (void)call(&moved); if (moved) CHECK(engine[0].target >= 10000 && engine[0].target < 12000); }
      CHECK(!MSH_U8(VOICE) && !live[0]); }
    /* With LOOP the place wraps inside the slice. */
    setup(32, 64, 1, 127, MSH_ON, MSH_ANCH);
    (void)run(3000, &restarts);
    CHECK(engine[0].place >= 10000 && engine[0].place < 12000);
    first = 0, end_ = LEN;

    /* RATE backwards: the reader runs down, and so does the place. */
    pitch = -65536;
    setup(32, 64, 0, 0, MSH_ON, MSH_ANCH);
    r = run(1000, &restarts);
    CHECK(engine[0].back && engine[0].speed < 0);
    CHECK(engine[0].place < LEN - 7000 && engine[0].place > LEN - 9000);
    pitch = 65536;

    /* SYNC: the place follows project / ORIGINAL TEMPO; the pitch stays. 60 BPM against a 120 BPM sample: half. */
    MSH_U32(0x100b14f0u + 0x114) = 120 * 24, MSH_U32(0x8000181cu) = 60 * 24;
    setup(64, 64, 0, 127, MSH_SYNC, MSH_ANCH);
    (void)run(1000, &restarts);
    CHECK(engine[0].place >= 7900 && engine[0].place <= 8100 && restarts > 10);
    MSH_U32(0x8000181cu) = 180 * 24;      /* 180 BPM: one and a half */
    setup(64, 64, 0, 127, MSH_SYNC, MSH_ANCH);
    (void)run(1000, &restarts);
    CHECK(engine[0].place >= 23900 && engine[0].place <= 24100);
    MSH_U32(0x100b14f0u + 0x114) = 0;     /* no ORIGINAL TEMPO: as ON */
    setup(64, 64, 0, 127, MSH_SYNC, MSH_ANCH);
    (void)run(1000, &restarts);
    CHECK(restarts == 0 && engine[0].place >= 15900 && engine[0].place <= 16100);
    MSH_U32(0x8000181cu) = 120 * 24, MSH_U32(0x100b14f0u + 0x114) = 120 * 24;   /* SYNC at the sample's tempo: as ON */
    setup(64, 64, 0, 127, MSH_SYNC, MSH_ANCH);
    (void)run(1000, &restarts);
    CHECK(restarts == 0);

    /* STR OFF: plain FLEX, never touched. */
    setup(32, 64, 0, 127, MSH_OFF, MSH_ANCH);
    r = run(1000, &restarts);
    CHECK(restarts == 0 && r > 15900);

    /* A sample still loading: no note, no reads. */
    setup(32, 64, 0, 127, MSH_ZERO, MSH_ANCH);
    MSH_U32(0x46c922c4u + 8) = 1;
    lookups = 0;
    (void)run(200, &restarts);
    CHECK(restarts == 0 && lookups == 0 && !live[0]);

    /* A packet of another shape (stock wrote none): the reader is left alone. */
    setup(32, 64, 0, 127, MSH_ON, MSH_ANCH);
    { int32_t before = (int32_t)MSH_U32(VOICE + 0x44);
      (void)run(100, &restarts); before = (int32_t)MSH_U32(VOICE + 0x44);
      *(uint32_t *)cursor = PACKET; silent = 1;
      for (unsigned i = 0; i < 200; ++i) (void)mashup_render(0, 0, 0, 16);
      silent = 0;
      CHECK((int32_t)MSH_U32(VOICE + 0x44) == before); }

    if (failures) { fprintf(stderr, "%u failed\n", failures); return 1; }
    puts("test_stretch: all passed");
    return 0;
}
