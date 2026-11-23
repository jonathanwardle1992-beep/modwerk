# Proposal: base-owned PERSONALIZE row table

Status: **proposal only**. Nothing here changes the Modwerk base, catalogue or
Mute Modes release. Play Start stays under `sdk/drafts/play-start/` and keeps
`mute-modes` in `compatibility.conflicts` until an owner-reviewed base change
lands.

Related: [events and tables](module-guides/README.md#events),
[propose an event](module-guides/README.md#propose-an-event),
sibling LFO proposal [OCTATRACK_LFO_PMTR_EXTENSION.md](OCTATRACK_LFO_PMTR_EXTENSION.md).

## Why

Stock PERSONALIZE is three pointer arrays (labels / getters / setters) plus a
row count. Two modules that each `TableGrow` those arrays and widen ANDY restore
(`pea 0x64` → `pea 0x70`) collide:

| Module | Row | Battery word | Status |
| --- | --- | --- | --- |
| Mute Modes (catalogue) | MUTE MODE | `0x800000dc` (+ ANDY shadow) | Published |
| Play Start (draft) | PLAY START | same free word `0x800000dc` | Parked; conflicts with `mute-modes` |

They also both own the count poke at `0x40068fb2`. A remix cannot carry both
until the base owns the menu tables and assigns distinct battery words.

## What the base should own

| Piece | Role |
| --- | --- |
| `ot_personalize_rows` (name TBD) | Table of contributed rows: label, getter, setter symbols |
| Count reader | Owns `0x40068fb2` (and MKII twin if any); count = stock + contributions |
| Pointer arrays | Base grows / relocates labels, getters, setters once |
| ANDY restore width | Base widens restore to cover every contributed battery word the table admits |
| Word allocator | Distinct PERSONALIZE SRAM (+ shadow) per row; no two modules share `0x800000dc` |

### Module side after the base lands

Mute Modes and Play Start contribute one row each, drop private `TableGrow` and
count/ANDY pokes, and clear the mutual conflict once compat proves the sites are
base-owned. Play Start’s `[PLAY]` gate stays module-local.

### What this proposal does **not** claim

- No base implementation in the landing docs PR.
- No forged PERSONALIZE LCD, USB Keep/Undo of Play Start, or measured cycles.
- No catalog pin for Play Start.
