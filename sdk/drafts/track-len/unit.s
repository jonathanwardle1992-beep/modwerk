| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TRACK LEN -- production LFO PMTR destination TLEN (index 35).
|
| Live state in DRAM (.bss):
|   tl_len_w[8]   halfwords LFO writes (knob in bits 8-15)
|   tl_dirty[8]   non-zero after an LFO store to that track's TLEN word
|   tl_sink       sink halfword for reserved dials when alone
|
| Detour symbols (OS 1.40C):
|   tl_on_store    contribute after_store: map high byte -> length 1..64 and
|                  publish into pattern track length byte (tr+0x50)
|                  (base mw_lfo_pmtr_store calls this; do not claim 0x4000d07a)
|   tl_lfo_pmtr    USB contribute record for base table ot_lfo_pmtr_dest
|
| High byte 0..127 maps to length 1..64: len = 1 + (value >> 1).
| This linked path always publishes into the per-track length byte (same
| pattern-track record as swing/scale). NORMAL scale-mode shared pattern
| length remains in unit.full.s / panel path.
|
| USB runtime.json contributes tl_lfo_pmtr. Count / formatter / SETUP beq /
| dest lea / dest store are base-owned after #21/#23/#25/#43 — do not poke
| them. Base mw_lfo_pmtr_dest resolves contributed words; optional
| after_store publishes into the live track length byte (MOP-72).
|
| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w,
| no immediate-to-indexed memory (move.b #imm,(%a0,%d0.l) → moveq + move.b Dn).

        .text
        .global tl_on_store, tl_init
        .global tl_len_w, tl_dirty, tl_sink, tl_lfo_pmtr

        .equ    TLEN_PMTR,      35
        .equ    BANK_BLOB,      0x400e21e0
        .equ    BANK_STRIDE,    635712
        .equ    PATTERN_STRIDE, 36568
        .equ    TRACK_STRIDE,   2330
        .equ    SEQ_BANK,       0x800065bd
        .equ    SEQ_PATTERN,    0x800065be
        .equ    TRACK_LEN,      0x50
        .equ    MAX_LEN,        64

| ---- defaults: clear dirty + sink --------------------------------------
tl_init:
        lea     -8(%sp),%sp
        movem.l %d0/%a0,(%sp)
        lea     tl_dirty,%a0
        moveq   #7,%d0
1:      clr.b   (%a0)+
        subq.l  #1,%d0
        bpl.s   1b
        lea     tl_len_w,%a0
        moveq   #7,%d0
2:      clr.w   (%a0)+
        subq.l  #1,%d0
        bpl.s   2b
        clr.w   tl_sink
        movem.l (%sp),%d0/%a0
        lea     8(%sp),%sp
        rts

| ---- d0=track -> a0 = &pattern_track_record ----------------------------
tl_track_ptr:
        lea     -8(%sp),%sp
        movem.l %d1-%d2,(%sp)
        moveq   #0,%d1
        move.b  SEQ_BANK,%d1
        move.l  #BANK_STRIDE,%d2
        mulu.l  %d2,%d1
        add.l   #BANK_BLOB,%d1
        move.l  %d1,%a0
        moveq   #0,%d1
        move.b  SEQ_PATTERN,%d1
        move.l  #PATTERN_STRIDE,%d2
        mulu.l  %d2,%d1
        add.l   %d1,%a0
        move.l  %d0,%d1
        andi.l  #7,%d1
        move.l  #TRACK_STRIDE,%d2
        mulu.l  %d2,%d1
        add.l   %d1,%a0
        movem.l (%sp),%d1-%d2
        lea     8(%sp),%sp
        rts

| ---- d1 = high byte 0..127 -> d1 = length 1..64 ------------------------
tl_map_len:
        andi.l  #0x7f,%d1
        lsr.l   #1,%d1
        addq.l  #1,%d1
        cmpi.l  #MAX_LEN,%d1
        bls.s   1f
        moveq   #MAX_LEN,%d1
1:      rts

| ---- contribute after_store (C ABI: word pointer on stack; rts)
| Base already wrote *word. Map high byte onto length 1..64 and publish.
tl_on_store:
        lea     -16(%sp),%sp
        movem.l %d0-%d1/%a0-%a1,(%sp)
        move.l  20(%sp),%a1             | word (4 frame + 16 saved)
        lea     tl_len_w,%a0
        cmpa.l  %a0,%a1
        blo.s   .tl_done
        lea     16(%a0),%a0
        cmpa.l  %a0,%a1
        bhs.s   .tl_done
        lea     tl_len_w,%a0
        move.l  %a1,%d0
        sub.l   %a0,%d0
        asr.l   #1,%d0
        andi.l  #7,%d0
        lea     tl_dirty,%a0
        moveq   #1,%d1
        move.b  %d1,(%a0,%d0.l)
        move.w  (%a1),%d1
        lsr.l   #8,%d1
        andi.l  #0xff,%d1
        bsr.w   tl_map_len
        bsr.w   tl_track_ptr
        move.b  %d1,TRACK_LEN(%a0)
.tl_done:
        movem.l (%sp),%d0-%d1/%a0-%a1
        lea     16(%sp),%sp
        rts

        .data
        .align 2
tl_lbl_tlen:
        .asciz  "TLEN"
        .align 2
| struct modwerk_lfo_pmtr_dest { index, flags, label, words, after_store }
tl_lfo_pmtr:
        .word   TLEN_PMTR
        .word   1                       | MODWERK_LFO_PMTR_AUDIO
        .long   tl_lbl_tlen
        .long   tl_len_w
        .long   tl_on_store

        .bss
        .align 2
tl_len_w:
        .space  16
tl_dirty:
        .space  8
        .align 2
tl_sink:
        .space  2
