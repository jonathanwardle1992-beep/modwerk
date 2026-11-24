| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| SLICE NUM -- production LFO PMTR destination SLIC (index 32).
|
| Live state in DRAM (.bss):
|   sn_slic_w[8]  halfwords LFO writes (slice index in bits 8-15)
|   sn_dirty[8]   non-zero after an LFO store to that track's SLIC word
|   sn_sink       sink halfword for reserved dials when alone
|
| Detour symbols (OS 1.40C):
|   sn_on_store    contribute after_store: publish high byte into live
|                  SRC SETUP SLIC at 0x80000830 + 72*t + 1
|                  (base mw_lfo_pmtr_store calls this; do not claim 0x4000d07a)
|   sn_lfo_pmtr    USB contribute record for base table ot_lfo_pmtr_dest
|
| USB runtime.json contributes sn_lfo_pmtr. Count / formatter / SETUP beq /
| dest lea / dest store are base-owned after #21/#23/#25/#43 — do not poke
| them. Base mw_lfo_pmtr_dest resolves contributed words; optional
| after_store publishes into the live SLIC byte (MOP-72).
|
| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w,
| no immediate-to-indexed memory (move.b #imm,(%a0,%d0.l) → moveq + move.b Dn).

        .text
        .global sn_on_store, sn_init
        .global sn_slic_w, sn_dirty, sn_sink, sn_lfo_pmtr

        .equ    SLIC_PMTR,      32
        .equ    SLIC_LIVE,      0x80000830
        .equ    SLIC_STRIDE,    72
        .equ    SLIC_OFF,       1
        .equ    SLIC_MAX,       63

| ---- defaults: clear dirty + sink --------------------------------------
sn_init:
        lea     -8(%sp),%sp
        movem.l %d0/%a0,(%sp)
        lea     sn_dirty,%a0
        moveq   #7,%d0
1:      clr.b   (%a0)+
        subq.l  #1,%d0
        bpl.s   1b
        lea     sn_slic_w,%a0
        moveq   #7,%d0
2:      clr.w   (%a0)+
        subq.l  #1,%d0
        bpl.s   2b
        clr.w   sn_sink
        movem.l (%sp),%d0/%a0
        lea     8(%sp),%sp
        rts

| ---- d0=track -> a0 = &live SLIC byte (preserves d0) -------------------
sn_live_ptr:
        lea     -8(%sp),%sp
        movem.l %d0-%d1,(%sp)
        andi.l  #7,%d0
        move.l  %d0,%d1
        move.l  #SLIC_STRIDE,%d0
        mulu.l  %d0,%d1
        add.l   #SLIC_LIVE+SLIC_OFF,%d1
        move.l  %d1,%a0
        movem.l (%sp),%d0-%d1
        lea     8(%sp),%sp
        rts

| ---- contribute after_store (C ABI: word pointer on stack; rts)
| Base already wrote *word. Publish high byte into that track's SLIC byte.
sn_on_store:
        lea     -16(%sp),%sp
        movem.l %d0-%d1/%a0-%a1,(%sp)
        move.l  20(%sp),%a1             | word (4 frame + 16 saved)
        lea     sn_slic_w,%a0
        cmpa.l  %a0,%a1
        blo.s   .sn_done
        lea     16(%a0),%a0
        cmpa.l  %a0,%a1
        bhs.s   .sn_done
        lea     sn_slic_w,%a0
        move.l  %a1,%d0
        sub.l   %a0,%d0
        asr.l   #1,%d0
        andi.l  #7,%d0
        lea     sn_dirty,%a0
        moveq   #1,%d1
        move.b  %d1,(%a0,%d0.l)
        move.w  (%a1),%d1
        lsr.l   #8,%d1
        andi.l  #0xff,%d1
        cmpi.l  #SLIC_MAX,%d1
        bls.s   1f
        moveq   #SLIC_MAX,%d1
1:      bsr.w   sn_live_ptr
        move.b  %d1,(%a0)
.sn_done:
        movem.l (%sp),%d0-%d1/%a0-%a1
        lea     16(%sp),%sp
        rts

        .data
        .align 2
sn_lbl_slic:
        .asciz  "SLIC"
        .align 2
| struct modwerk_lfo_pmtr_dest { index, flags, label, words, after_store }
sn_lfo_pmtr:
        .word   SLIC_PMTR
        .word   1                       | MODWERK_LFO_PMTR_AUDIO
        .long   sn_lbl_slic
        .long   sn_slic_w
        .long   sn_on_store

        .bss
        .align 2
sn_slic_w:
        .space  16
sn_dirty:
        .space  8
        .align 2
sn_sink:
        .space  2
