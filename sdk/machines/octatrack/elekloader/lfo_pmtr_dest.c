/* SPDX-License-Identifier: MIT
 * Reader of the ot_lfo_pmtr_dest table (events.json): audio LFO SETUP labels past
 * stock 0–29, the page PMTR count poke, and destination resolve for the lea stub
 * in lfo_pmtr_dest.s. Formatter site 0x4003bf64 and count word 0x400d38a8 are
 * owned by the table. Dest lea at 0x4000d042 is implemented here but not yet an
 * owned site: FM Synth’s LFO-depth pad at 0x4000d03e length 8 overlaps it. */
#include <stdint.h>
#include "loader.h"
#include "modwerk_events.h"

#define LFO_PMTR (MODWERK_OT_LFO_PMTR_DEST - RUNTIME_EVENTS)
#define STOCK_COUNT 30u
#define COUNT_ADDR 0x400d38a8u
#define ROOM 16u

typedef struct modwerk_lfo_pmtr_dest Dest;

extern void modwerk_machine_flush_data(uint32_t at, uint32_t n);
extern uint8_t *modwerk_machine_code(uint32_t at);
extern void modwerk_machine_invalidate_code(void);

static unsigned published;

/* Caller must already hold the machine mask (tables_changed) or take it (resolve/label). */
static unsigned collect(const Dest **out, unsigned max)
{
    unsigned n = 0;
    for (uintptr_t volatile *row = modwerk_runtime_event_row[LFO_PMTR]; *row && n < max; ++row) {
        const Dest *d = (const Dest *)*row;
        if (!d->label || !d->words || d->index < STOCK_COUNT) continue;
        unsigned k = 0;
        while (k < n && out[k]->index != d->index) ++k;
        if (k < n) continue; /* first contribution for an index wins */
        out[n++] = d;
    }
    return n;
}

static uint32_t get32(uint32_t at)
{
    const uint8_t *p = modwerk_machine_code(at);
    return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) | ((uint32_t)p[2] << 8) | p[3];
}

static void put32(uint32_t at, uint32_t v)
{
    modwerk_machine_flush_data(at, 4);
    uint8_t *p = modwerk_machine_code(at);
    p[0] = (uint8_t)(v >> 24);
    p[1] = (uint8_t)(v >> 16);
    p[2] = (uint8_t)(v >> 8);
    p[3] = (uint8_t)v;
}

/* Masked, after the loader rewrote table rows (same moment as machine/sequencer). */
void modwerk_lfo_pmtr_tables_changed(void)
{
    const Dest *d[ROOM];
    unsigned n = collect(d, ROOM);
    uint32_t count = STOCK_COUNT + n;
    if (published == (n | 1u << 16) && get32(COUNT_ADDR) == count) return;
    put32(COUNT_ADDR, count);
    modwerk_machine_invalidate_code();
    published = n | 1u << 16;
}

/* Halfword the LFO engine should store into for this PMTR index and track, or 0 for stock. */
uint16_t *mw_lfo_pmtr_resolve(unsigned index, unsigned track)
{
    if (index < STOCK_COUNT || track >= 8u) return 0;
    const Dest *d[ROOM];
    uint32_t mask = modwerk_machine_mask();
    unsigned n = collect(d, ROOM);
    uint16_t *word = 0;
    for (unsigned i = 0; i < n; ++i)
        if (d[i]->index == index) { word = d[i]->words + track; break; }
    modwerk_machine_unmask(mask);
    return word;
}

/* SETUP label for an extended PMTR index, or 0 to keep stock formatting. */
const char *mw_lfo_pmtr_label(unsigned index)
{
    if (index < STOCK_COUNT) return 0;
    const Dest *d[ROOM];
    uint32_t mask = modwerk_machine_mask();
    unsigned n = collect(d, ROOM);
    const char *label = 0;
    for (unsigned i = 0; i < n; ++i)
        if (d[i]->index == index) { label = d[i]->label; break; }
    modwerk_machine_unmask(mask);
    return label;
}
