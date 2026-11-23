# LFO peer Undo — MOP-63 (DESKTOP, 23 Nov 2026)

Tip `76b204e21` · twin `b20f20f14e72a195…` · Keep-safe · **no Accept**.

Tip-matched lea-free private packages built from parked drafts. Alone on the
twin each peer is the sole `ot_lfo_pmtr_dest` extension → PMTR **index 30**
(count `0000001f`, beq nop, lea stays base). Planned catalog indices 31–38
apply when multiple extensions coexist.

| Draft | Bytes / sha256 (12) | hit30 | after+1 | Undo |
| --- | --- | --- | --- | --- |
| seq-reset | 572 / `6401f501496e` | yes | 30 | `[]` |
| slice-num | 264 / `6ff5e34e2414` | yes | 30 | `[]` |
| track-len | 264 / `e81d8015be85` | yes | 30 | `[]` |
| track-phase-offset | 256 / `282aaad515de` | yes | 30 | `[]` |
| seq-pos | 264 / `fd0fe275c060` | yes | 30 | `[]` |
| time-stretch | 264 / `83fb3c4d3888` | yes | 30 | `[]` |

**Not built this pass:** swing-lfo, track-speed-lfo — ColdFire assemble error
`move.b #1,(%a0,%d0.l)` on tip `unit.s`.

Store media: `media/mop63-trig-pattern/peers/`.
