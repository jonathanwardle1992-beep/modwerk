| SPDX-License-Identifier: MIT
| SPDX-FileCopyrightText: 2026 jonathanwardle1992-beep
|
| SEQ POS -- production LFO PMTR destination SPOS (index 37).
|
| USB runtime.json contributes sp_lfo_pmtr to ot_lfo_pmtr_dest.
| Count / formatter / SETUP beq / dest lea are base-owned after
| #21/#23/#25 — do not poke them. Base mw_lfo_pmtr_dest resolves
| contributed words.
|
| MOP-73: after_store arms address mode; Detour sp_audio_step at
| 0x400a2d6a remaps the tick's step (conflicts with playmodes).
| Assembled -mcpu=54455 (ColdFire): no dbra, no movem predec, lsr.l not lsr.w.

        .text
        .global sp_dest_audio_init, sp_audio_step, sp_on_store, sp_map
        .global sp_pos_w, sp_dest_sink, sp_en, sp_len, sp_lfo_pmtr

        .equ    PLAYHEAD,    0x800064d0
        .equ    SPOS_PMTR,   37
        .equ    MAX_LEN,     64

sp_dest_audio_init:
        lea     sp_pos_w,%a0
        lea     sp_en,%a1
        lea     sp_len,%a2
        moveq   #7,%d0
1:      clr.w   (%a0)+
        clr.b   (%a1)+
        move.b  #16,(%a2)+
        subq.l  #1,%d0
        bpl.s   1b
        clr.w   sp_dest_sink
        rts

| ---- d0=track, d1=raw step -> d0 = step to play ------------------------
sp_map:
        lea     -16(%sp),%sp
        movem.l %d1-%d3/%a0,(%sp)
        move.l  %d1,%d3
        andi.l  #7,%d0
        lea     sp_en,%a0
        tst.b   (%a0,%d0.l)
        beq.s   .follow
        lea     sp_len,%a0
        move.b  (%a0,%d0.l),%d2
        andi.l  #0xff,%d2
        beq.s   .follow
        cmpi.l  #MAX_LEN,%d2
        bls.s   1f
        moveq   #MAX_LEN,%d2
1:      lea     PLAYHEAD,%a0
        move.b  (%a0,%d0.l),%d1
        andi.l  #0xff,%d1
        addq.l  #1,%d1
        cmp.l   %d2,%d1
        bls.s   2f
        cmpi.l  #MAX_LEN,%d1
        bhi.s   2f
        move.l  %d1,%d2
        lea     sp_len,%a0
        move.b  %d2,(%a0,%d0.l)
2:      lea     sp_pos_w,%a0
        move.w  (%a0,%d0.l*2),%d1
        lsr.l   #8,%d1
        andi.l  #0x7f,%d1
        mulu.w  %d2,%d1
        lsr.l   #7,%d1
        cmp.l   %d2,%d1
        blo.s   3f
        move.l  %d2,%d1
        subq.l  #1,%d1
3:      move.l  %d1,%d0
        movem.l (%sp),%d1-%d3/%a0
        lea     16(%sp),%sp
        rts
.follow:
        move.l  %d3,%d0
        movem.l (%sp),%d1-%d3/%a0
        lea     16(%sp),%sp
        rts

| ---- tick audio pass: remap the step argument --------------------------
| Detour 0x400a2d6a length 6 (playmodes pm_audio_step class). Track in d5.
| Rejoin 0x400a2d74 past stock mvzb. Card / pre-event path.
sp_audio_step:
        lea     PLAYHEAD,%a0
        mvz.b   %a0@(0,%d5:l),%d0
        move.l  %d0,%d1
        move.l  %d5,%d0
        bsr.w   sp_map
        jmp     (0x400a2d74).l

        .ifdef  MODWERK_EVENTS
| ev_audio_step order 50: int f(unsigned *step, unsigned track).
| When sp_en[t], address-remap via sp_map; else leave *step. Return 0 to chain.
        .global sp_ev_audio_step
sp_ev_audio_step:
        movea.l 4(%sp),%a0
        move.l  (%a0),%d1
        move.l  8(%sp),%d0
        bsr.w   sp_map
        movea.l 4(%sp),%a0
        move.l  %d0,(%a0)
        moveq   #0,%d0
        rts
        .endif

| ---- contribute after_store: arm address mode for that track ----------
| C ABI: word pointer on stack; rts. Do not claim 0x4000d07a.
sp_on_store:
        lea     -16(%sp),%sp
        movem.l %d0-%d1/%a0-%a1,(%sp)
        move.l  20(%sp),%a1
        lea     sp_pos_w,%a0
        cmpa.l  %a0,%a1
        blo.s   .sp_done
        lea     16(%a0),%a0
        cmpa.l  %a0,%a1
        bhs.s   .sp_done
        lea     sp_pos_w,%a0
        move.l  %a1,%d0
        sub.l   %a0,%d0
        asr.l   #1,%d0
        andi.l  #7,%d0
        lea     sp_en,%a0
        moveq   #1,%d1
        move.b  %d1,(%a0,%d0.l)
.sp_done:
        movem.l (%sp),%d0-%d1/%a0-%a1
        lea     16(%sp),%sp
        rts

        .data
        .align 2
sp_lbl_spos:
        .asciz  "SPOS"
        .align 2
sp_lfo_pmtr:
        .word   SPOS_PMTR
        .word   1
        .long   sp_lbl_spos
        .long   sp_pos_w
        .long   sp_on_store

        .bss
        .align 2
sp_pos_w:
        .space  16
sp_dest_sink:
        .space  2
sp_en:
        .space  8
sp_len:
        .space  8
