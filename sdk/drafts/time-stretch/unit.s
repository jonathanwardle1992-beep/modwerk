| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| TIME STRETCH -- production LFO PMTR destination TSTR (index 38).
|
| Live state in DRAM (.bss):
|   xs_tstr_w[8]  halfwords LFO writes (TSTR amount in bits 8-15)
|   xs_dirty[8]   non-zero after an LFO store to that track's TSTR word
|   xs_sink       sink halfword for reserved dials when alone
|
| Detour symbols (OS 1.40C):
|   xs_on_store    contribute after_store: map high byte -> mode 0..3 and
|                  publish into live SRC SETUP TSTR at 0x80000830+72*t+4
|                  (base mw_lfo_pmtr_store calls this; do not claim 0x4000d07a)
|   xs_lfo_pmtr    USB contribute record for base table ot_lfo_pmtr_dest
|
| Stock modes: 0 OFF, 1 AUTO, 2 NORM, 3 BEAT. RPCH=4 is not selected by the
| LFO map in v0.1 (clamp 0..3).
|
| USB runtime.json contributes xs_lfo_pmtr. Count / formatter / SETUP beq /
| dest lea / dest store are base-owned after #21/#23/#25/#43 — do not poke
| them. Base mw_lfo_pmtr_dest resolves contributed words; optional
| after_store publishes into the live TSTR byte (MOP-72).
|
| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w,
| no immediate-to-indexed memory (move.b #imm,(%a0,%d0.l) → moveq + move.b Dn).

        .text
        .global xs_on_store, xs_init
        .global xs_tstr_w, xs_dirty, xs_sink, xs_lfo_pmtr

        .equ    TSTR_PMTR,      38
        .equ    TSTR_LIVE,      0x80000830
        .equ    TSTR_STRIDE,    72
        .equ    TSTR_OFF,       4
        .equ    TSTR_MAX,       3

| ---- defaults: clear dirty + sink --------------------------------------
xs_init:
        lea     -8(%sp),%sp
        movem.l %d0/%a0,(%sp)
        lea     xs_dirty,%a0
        moveq   #7,%d0
1:      clr.b   (%a0)+
        subq.l  #1,%d0
        bpl.s   1b
        lea     xs_tstr_w,%a0
        moveq   #7,%d0
2:      clr.w   (%a0)+
        subq.l  #1,%d0
        bpl.s   2b
        clr.w   xs_sink
        movem.l (%sp),%d0/%a0
        lea     8(%sp),%sp
        rts

| ---- d0=track -> a0 = &live TSTR byte (preserves d0) -------------------
xs_live_ptr:
        lea     -8(%sp),%sp
        movem.l %d0-%d1,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d1
        move.l  #TSTR_STRIDE,%d0
        mulu.l  %d0,%d1
        add.l   #TSTR_LIVE+TSTR_OFF,%d1
        move.l  %d1,%a0
        movem.l (%sp),%d0-%d1
        lea     8(%sp),%sp
        rts

| ---- d1 = high byte 0..127 -> d1 = TSTR mode 0..3 ----------------------
xs_map_mode:
        mulu.w  #4,%d1
        lsr.l   #7,%d1
        cmpi.l  #TSTR_MAX,%d1
        bls.s   1f
        moveq   #TSTR_MAX,%d1
1:      rts

| ---- contribute after_store (C ABI: word pointer on stack; rts)
| Base already wrote *word. Map high byte onto mode 0..3 and publish.
xs_on_store:
        lea     -16(%sp),%sp
        movem.l %d0-%d1/%a0-%a1,(%sp)
        move.l  20(%sp),%a1             | word (4 frame + 16 saved)
        lea     xs_tstr_w,%a0
        cmpa.l  %a0,%a1
        blo.s   .xs_done
        lea     16(%a0),%a0
        cmpa.l  %a0,%a1
        bhs.s   .xs_done
        lea     xs_tstr_w,%a0
        move.l  %a1,%d0
        sub.l   %a0,%d0
        asr.l   #1,%d0
        andi.l  #7,%d0
        lea     xs_dirty,%a0
        moveq   #1,%d1
        move.b  %d1,(%a0,%d0.l)
        move.w  (%a1),%d1
        lsr.l   #8,%d1
        andi.l  #0xff,%d1
        bsr.w   xs_map_mode
        bsr.w   xs_live_ptr
        move.b  %d1,(%a0)
.xs_done:
        movem.l (%sp),%d0-%d1/%a0-%a1
        lea     16(%sp),%sp
        rts

        .data
        .align 2
xs_lbl_tstr:
        .asciz  "TSTR"
        .align 2
| struct modwerk_lfo_pmtr_dest { index, flags, label, words, after_store }
xs_lfo_pmtr:
        .word   TSTR_PMTR
        .word   1                       | MODWERK_LFO_PMTR_AUDIO
        .long   xs_lbl_tstr
        .long   xs_tstr_w
        .long   xs_on_store

        .bss
        .align 2
xs_tstr_w:
        .space  16
xs_dirty:
        .space  8
        .align 2
xs_sink:
        .space  2
