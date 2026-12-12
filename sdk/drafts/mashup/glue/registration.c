/* SPDX-License-Identifier: MIT
 * SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
 *
 * MASHUP's entries in the base's machine list and START dispatch (runtime.json: ot_machines, ot_machine_starts),
 * and its SRC and SRC SETUP page. Clean-room (glue.h).
 *
 * The page is stock's FLEX page cloned from the unit's own OS at run time (no stock bytes are stored here), with
 * stock's own controls moved to MASHUP's places and SPD, GRN, STR and RPT written with modwerk_page_control().
 */
#include "glue.h"
#include "modwerk_events.h"
#include "modwerk_page.h"

#ifndef MODWERK_MACHINE_OWN_RETRIG
#error "MASHUP needs a base with MODWERK_MACHINE_OWN_RETRIG (base/native-flex-own-retrig)"
#endif

#define FLEX_PAGE 0x400d3176u   /* stock's FLEX page descriptor, read at run time */
#define PAGE_SHOWN_LO 0x1c6u    /* a nibble a slot: slots 0-7, lowest first */
#define PAGE_SHOWN_HI 0x1c2u    /* slots 8-11 */

int mashup_start(unsigned track, unsigned sample, unsigned flags);
int mashup_render(unsigned track, unsigned ping, unsigned start, unsigned end);

/* A new MASHUP track: MAIN PTCH 0, LEN full, RTRG 0, RTIM 91 (one step, 125 ms at 120 BPM; 43 is 1/16 of a step, measured in ot_emu), SPD 64, GRN 64; SETUP LOOP off, SLIC off,
 * STRT 0, RATE full forwards, STR SYNC (2 of OFF ON SYNC HARD ZERO), RPT ANCH. LEN 127 is a guess at "the whole note" under TIME (H1). */
const uint8_t mashup_defaults[12] = {64, 127, 0, 91, 64, 64, 0, 0, 0, 127, 2, 0};

static uint8_t page[MODWERK_PAGE_BYTES] __attribute__((aligned(4)));
static unsigned page_ready;

static void title(unsigned at, const char *s, unsigned room)
{
    unsigned i = 0;
    for (; i + 1u < room && s[i]; ++i) page[at + i] = (uint8_t)s[i];
    for (; i < room; ++i) page[at + i] = 0;
}
/* Stock's control `from` (name, start, range, text, widget, editor) into MASHUP's slot `to`. */
static void move_slot(unsigned to, unsigned from)
{
    for (unsigned i = 0; i < 6u; ++i) page[0x4eu + 6u * to + i] = MSH_U8(FLEX_PAGE + 0x4eu + 6u * from + i);
    page[0x96u + to] = MSH_U8(FLEX_PAGE + 0x96u + from);
    for (unsigned field = 0xa2u; field <= 0x162u; field += 0x30u)
        for (unsigned i = 0; i < 4u; ++i) page[field + 4u * to + i] = MSH_U8(FLEX_PAGE + field + 4u * from + i);
}
static unsigned stock_nibble(unsigned slot)
{
    uint32_t lo = MSH_U32(FLEX_PAGE + PAGE_SHOWN_LO), hi = MSH_U32(FLEX_PAGE + PAGE_SHOWN_HI);
    return (slot < 8u ? lo >> 4u * slot : hi >> 4u * (slot - 8u)) & 0xfu;
}
static void words(char *out, const char *list, int value)
{
    /* list: four-letter words back to back */
    const char *w = list + 4 * (value < 0 ? 0 : value);
    for (unsigned i = 0; i < 4u; ++i) out[i] = w[i];
    out[4] = 0;
}
static void str_text(char *out, int value) { words(out, "OFF ON  SYNCHARDZERO", value > 4 ? 4 : value); }
static void rpt_text(char *out, int value) { words(out, "ANCHROLL", value ? 1 : 0); }

static uint32_t mashup_page(const volatile uint8_t *slot)
{
    (void)slot;
    if (!page_ready) {
        for (unsigned i = 0; i < sizeof page; ++i) page[i] = MSH_U8(FLEX_PAGE + i);
        /* stock FLEX: 0 PTCH 1 STRT 2 LEN 3 RATE 4 RTRG 5 RTIM | 6 LOOP 7 SLIC 8 LEN mode 9 RATE mode 10 TSTR 11 TSNS */
        title(0x3cu, "MASH", 5), title(0x41u, "MASHUP", 13);           /* the page's short and long names */
        move_slot(1, 2), move_slot(2, 4), move_slot(3, 5);            /* LEN, RTRG, RTIM to B, C, D */
        move_slot(8, 1), move_slot(9, 3);                              /* STRT, RATE to SETUP C, D (from the clone) */
        modwerk_page_control(page, 4, "SPD", 64, 128, 0);
        modwerk_page_control(page, 5, "GRN", 64, 128, 0);
        modwerk_page_control(page, 10, "STR", 2, 5, str_text);   /* OFF ON SYNC HARD ZERO, default SYNC: the five-position switch */
        modwerk_page_control(page, 11, "RPT", 0, 2, rpt_text);
        /* Shown: stock's drawing of each moved control (RTRG and RTIM joined, as stock joins them), 1 for ours. */
        static const uint8_t from[12] = {0, 2, 4, 5, 0xff, 0xff, 6, 7, 1, 3, 0xff, 0xff};
        uint32_t lo = 0, hi = 0;
        for (unsigned s = 0; s < 12u; ++s) {
            unsigned n = from[s] == 0xff ? 1u : stock_nibble(from[s]);
            if (s < 8u) lo |= (uint32_t)n << 4u * s; else hi |= (uint32_t)n << 4u * (s - 8u);
        }
        modwerk_page_put32(page, PAGE_SHOWN_LO, lo);
        modwerk_page_put32(page, PAGE_SHOWN_HI, hi);
        page_ready = 1;
    }
    return (uint32_t)(uintptr_t)(page + 0x38u);
}

const struct modwerk_machine mashup_machine = {
    .abi = MODWERK_MACHINE_ABI, .sig = {'M', 'U'}, .sig_lo = 1, .sig_hi = 1,
    .label = "MASHUP",
    /* POOL with no pool_open: RIGHT on its row, like a TRACK double tap, opens stock's sample pool window. In ot_emu
     * (11 December 2026) that window, with or without POOL, listed one empty row instead of the FLEX slots (the base
     * hands stock's list the machine's row as the type) and its RIGHT opened LOAD FILE TO FLEX 1: a load there kept
     * MASHUP and played, but replaced slot 1's sample for every track using it. A fix is the base's, or FRACT's own
     * chooser_type and assign (README, Still not done). */
    .flags = MODWERK_MACHINE_PROTECT | MODWERK_MACHINE_POOL | MODWERK_MACHINE_SETUP_ALL | MODWERK_MACHINE_START |
             MODWERK_MACHINE_NATIVE_FLEX | MODWERK_MACHINE_OWN_RETRIG,
    .defaults = mashup_defaults,
    .track_page = mashup_page,
    .render = mashup_render,
};

const struct modwerk_machine_start mashup_machine_start = {
    .abi = MODWERK_MACHINE_START_ABI, .bytes = sizeof(struct modwerk_machine_start),
    .machine = &mashup_machine, .start = mashup_start,
};
