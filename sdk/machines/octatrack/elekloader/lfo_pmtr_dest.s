| SPDX-License-Identifier: MIT
| ot_lfo_pmtr_dest stock seams (events.json; lfo_pmtr_dest.c). Formatter is owned
| at 0x4003bf64. Dest lea stub at 0x4000d042 is assembled for when the base can
| claim that site (blocked today by FM Synth's overlapping LFO-depth pad at
| 0x4000d03e). Encoder stub at 0x40038e04 (MOP-34 RE): PMTR beq-skips WAVE's
| count clamp at 0x40039240 — not yet claimed (need OS guard + displace length
| from the twin live-patch). Displaced stock bytes are zero placeholders the
| base build fills from the user's own OS: no stock byte is carried.
        .text
        .global mw_lfo_pmtr_format, mw_lfo_pmtr_dest, mw_lfo_pmtr_enc
        .equ    SPRINTF, 0x40013a08
        .equ    VOICE_BASE, 0x80000110
        .equ    PMTR_COUNT_CLAMP, 0x40039240

| ---- PMTR formatter @ 0x4003bf64 (pad_to=8) --------------------------------
| fmt(buf, value) with value at 8(sp). On a contributed index, replace value with
| the label pointer and jmp sprintf (repitch / trig-prob ABI). Else replay stock.
mw_lfo_pmtr_format:
        move.l  8(%sp),%d0
        move.l  %d0,-(%sp)
        jsr     mw_lfo_pmtr_label
        addq.l  #4,%sp
        tst.l   %d0
        beq.s   .stock_fmt
        move.l  %d0,8(%sp)
        jmp     (SPRINTF).l
.stock_fmt:
        .globl  modwerk_stock_4003bf64_8
modwerk_stock_4003bf64_8:
        .space  8
        jmp     0x4003bf6c

| ---- destination lea @ 0x4000d042 (lea + cmpi; pad_to=8) -------------------
| Not yet an events.json owned site (synth overlap). When claimed, build_core
| patches a jmp here. d4 = PMTR index, a5 = voice base, a0 = stock staging.
mw_lfo_pmtr_dest:
        lea     -20(%sp),%sp
        movem.l %d0-%d1/%a0,4(%sp)
        move.l  %a5,%d1
        subi.l  #VOICE_BASE,%d1
        asr.l   #6,%d1
        andi.l  #7,%d1
        move.l  %d1,-(%sp)
        move.l  %d4,-(%sp)
        jsr     mw_lfo_pmtr_resolve
        addq.l  #8,%sp
        tst.l   %d0
        beq.s   .stock_lea
        movea.l %d0,%a1
        movem.l 4(%sp),%d0-%d1/%a0
        lea     20(%sp),%sp
        cmpi.w  #0x7f00,%d0
        jmp     0x4000d04a
.stock_lea:
        movem.l 4(%sp),%d0-%d1/%a0
        lea     20(%sp),%sp
        .globl  modwerk_stock_4000d042_8
modwerk_stock_4000d042_8:
        .space  8
        jmp     0x4000d04a

| ---- LFO page-2 encoder @ 0x40038e04 (MOP-34 RE; not yet owned) ------------
| Stock: when d4==0 (PMTR) a beq skips the descriptor-count clamp WAVE uses at
| 0x40039240; both paths rejoin later. Live peek: count word already 31 while
| PMTR still sticks at 29 then wraps to 0 — so count poke alone never moves the
| dial. Base fix: on PMTR, enter 0x40039240 instead of taking the skip; else
| replay stock at 0x40038e04. Only those two addresses are named (MOP-34); do
| not invent a rejoin or guard. Claim in events.json after the twin live-patch
| confirms displace length + OS SHA-256; until then this symbol is unused.
mw_lfo_pmtr_enc:
        tst.l   %d4
        bne.s   .stock_enc
        jmp     (PMTR_COUNT_CLAMP).l
.stock_enc:
        | Placeholder: build fills displaced stock + rejoin when the site is claimed.
        .globl  modwerk_stock_40038e04
modwerk_stock_40038e04:
        .space  8
        rts
