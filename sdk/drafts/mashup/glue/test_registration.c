/* SPDX-License-Identifier: MIT
 * Host check of MASHUP's page (registration.c) over a synthetic stock FLEX page: every control lands in
 * MASHUP's place with stock's range and drawing, ours with theirs, and the records name each other. */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static uint8_t flex[0x1ca];
static uint8_t *at(uint32_t a)
{
    if (a - 0x400d3176u < sizeof flex) return flex + (a - 0x400d3176u);
    fprintf(stderr, "unmapped %#x\n", a); exit(2);
}
#define MSH_U8(a) (*(volatile uint8_t *)at((uint32_t)(a)))
#define MSH_U16(a) (*(volatile uint16_t *)at((uint32_t)(a)))
#define MSH_U32(a) (*(volatile uint32_t *)at((uint32_t)(a)))
int mashup_start(unsigned t, unsigned s, unsigned f) { (void)t, (void)s, (void)f; return 0; }
int mashup_render(unsigned t, unsigned p, unsigned s, unsigned e) { (void)t, (void)p, (void)s, (void)e; return 0; }
#include "registration.c"

static unsigned failures;
#define CHECK(x) do { if (!(x)) { failures++; fprintf(stderr, "%s:%d: %s\n", __FILE__, __LINE__, #x); } } while (0)
static uint32_t be(const uint8_t *d, unsigned o) { return (uint32_t)d[o] << 24 | d[o + 1] << 16 | d[o + 2] << 8 | d[o + 3]; }
static void put(uint8_t *d, unsigned o, uint32_t v) { for (int i = 0; i < 4; ++i) d[o + i] = (uint8_t)(v >> (24 - 8 * i)); }

int main(void)
{
    static const char *names[12] = {"PTCH", "STRT", "LEN", "RATE", "RTRG", "RTIM", "LOOP", "SLIC", "LEN", "RATE", "TSTR", "TSNS"};
    for (unsigned s = 0; s < 12; ++s) {
        memcpy(flex + 0x4e + 6 * s, names[s], strlen(names[s]));
        flex[0x96 + s] = (uint8_t)(10 + s);
        for (unsigned f = 0xa2; f <= 0x162; f += 0x30) put(flex, f + 4 * s, 0x1000u * f + s); /* each field names its slot */
    }
    put(flex, 0x1c6, 0x11112211u); put(flex, 0x1c2, 0x1111u);      /* stock joins RTRG and RTIM: nibbles 2 */
    CHECK(mashup_machine.track_page(0) == (uint32_t)(uintptr_t)(page + 0x38)); /* 32-bit on the unit */
    const uint8_t *p = page;
    static const int from[12] = {0, 2, 4, 5, -1, -1, 6, 7, 1, 3, -1, -1};
    static const char *ours[12] = {"PTCH", "LEN", "RTRG", "RTIM", "SPD", "GRN", "LOOP", "SLIC", "STRT", "RATE", "STR", "RPT"};
    for (unsigned s = 0; s < 12; ++s) {
        CHECK(!strncmp((const char *)p + 0x4e + 6 * s, ours[s], 6));
        if (from[s] >= 0)
            for (unsigned f = 0xa2; f < 0x162; f += 0x30) CHECK(be(p, f + 4 * s) == 0x1000u * f + (unsigned)from[s]);
    }
    /* FUNC + turn: every knob jumps to its ends; PTCH keeps stock's handler, the switches keep theirs (0 here). */
    for (unsigned s = 0; s < 12; ++s) {
        unsigned knob = s >= 1 && s <= 5 ? 1 : s == 8 || s == 9;
        CHECK(be(p, 0x162 + 4 * s) == (knob ? 0x40032814u : s == 0 ? 0x1000u * 0x162 : s == 6 || s == 7 ? 0x1000u * 0x162 + (unsigned)from[s] : 0u));
    }
    CHECK(be(p, 0xd2 + 4 * 4) == 128 && be(p, 0xd2 + 4 * 5) == 128 && p[0x96 + 4] == 64 && p[0x96 + 5] == 64);
    CHECK(be(p, 0xd2 + 4 * 10) == 5 && p[0x96 + 10] == 2 && mashup_defaults[10] == 2 && be(p, 0x102 + 4 * 10) == (uint32_t)(uintptr_t)str_text);
    CHECK(be(p, 0xd2 + 4 * 11) == 2 && be(p, 0x102 + 4 * 11) == (uint32_t)(uintptr_t)rpt_text);
    CHECK(be(p, 0x1c6) == 0x11112211u && be(p, 0x1c2) == 0x1111u); /* C and D drawn joined, as stock's RTRG/RTIM */
    char w[8];
    str_text(w, 0); CHECK(!strcmp(w, "OFF ")); str_text(w, 2); CHECK(!strcmp(w, "SYNC")); str_text(w, 4); CHECK(!strcmp(w, "ZERO"));
    rpt_text(w, 1); CHECK(!strcmp(w, "ROLL"));
    CHECK(mashup_machine_start.machine == &mashup_machine && mashup_machine_start.start == mashup_start);
    CHECK(mashup_machine.flags & MODWERK_MACHINE_OWN_RETRIG && mashup_machine.flags & MODWERK_MACHINE_NATIVE_FLEX);
    CHECK(mashup_machine.sig[0] == 'M' && mashup_machine.sig[1] == 'U' && mashup_machine.defaults[10] == 2);
    CHECK(mashup_machine.defaults[3] == 91 && mashup_machine.flags & MODWERK_MACHINE_POOL && !mashup_machine.pool_open);
    if (failures) fprintf(stderr, "%u failed\n", failures); else puts("registration: all checks pass");
    return failures != 0;
}
