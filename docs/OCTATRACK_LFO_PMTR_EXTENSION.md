# Proposal: base-owned LFO PMTR extension table

Status: **proposal only**. Nothing here changes the Modwerk base, `events.json`,
loader ABI, catalogue pins or draft firmware. Drafts that add PMTR indexes
30–38 stay under `sdk/drafts/` and keep declaring each other in
`compatibility.conflicts` until an owner-reviewed base change lands.

Related: [events and tables](module-guides/README.md#events),
[propose an event](module-guides/README.md#propose-an-event),
hardware trap note in [OCTATRACK_HARDWARE_TRAPS.md](OCTATRACK_HARDWARE_TRAPS.md),
coordinator index lock in the Project store (`lfo-pmtr-index-allocation.md`).

## Why

Stock audio LFO PMTR destinations are indexes **0–29**. Nine parked drafts each
add one extended destination:

| Index | Label | Draft |
| ----: | ----- | ----- |
| 30 | PROB | `trig-prob` |
| 31 | RST | `seq-reset` |
| 32 | SLIC | `slice-num` |
| 33 | SWING | `swing-lfo` |
| 34 | TSPD | `track-speed-lfo` |
| 35 | TLEN | `track-len` |
| 36 | PHAS | `track-phase-offset` |
| 37 | SPOS | `seq-pos` |
| 38 | TSTR | `time-stretch` |

Alone, each draft:

1. Pokes the audio LFO page **PMTR count** (stock site around `0x400d38a8`)
   from 30 up to “stock + this one”.
2. Detours the destination **lea** (stock `0x4000d042`, pad_to=8 with the
   following `cmpi`) so its index writes that module’s live word.
3. Detours the PMTR **formatter** so the SETUP label prints for its index.

Two such modules in one remix collide on the count poke and on the shared lea
site. The alone-sink / single-extender stopgap is therefore **single-extender
only**. Catalogue coexistence of PROB…TSTR needs the base to own the extension.

FM Synth already overlaps the lea pad (`0x4000d03e` pad 8); Trig Prob lists
`synth` in `conflicts` for that reason. A base table must also leave a reviewed
path for that machine.

## What the base should own

Propose **one table** (preferred) plus the stock sites its reader detours, in a
separate owner-reviewed base PR — not inside a module release.

Suggested names (final ABI is the owner’s call):

| Piece | Kind | Role |
| --- | --- | --- |
| `ot_lfo_pmtr_dest` | table | Contributed records: index (≥30), 4-char SETUP label, destination word pointer or subscriber id, optional MIDI-side twin later |
| Count / chooser | base reader | Owns the PMTR count poke; published count = 30 + number of contributed records (clamped to a room) |
| Destination dispatch | base detour at `0x4000d042` (pad_to=8) | On PMTR ≥30, resolve the contributed record and load `a1`; else stock lea+`cmpi` |
| Label formatter | base detour at formatter site (`0x4003bf64` family) | On PMTR ≥30, print the contributed label; else stock |

### Record sketch (illustrative)

Not an ABI. A contributor would supply roughly:

- `uint16_t index` — allocated destination (30–38 reserved for the drafts above; do not reuse without a coordinator update).
- `char label[4]` — SETUP string (PROB, RST, …), NUL-padded like stock short names.
- `void *dest` or a small bind id — where the LFO engine stores the halfword for the current track.
- `uint16_t flags` — audio-only vs future MIDI PMTR, etc.
- `order` — contribution order for stable SETUP scroll.

Room: enough for the nine drafts plus headroom (for example 16 extended slots).
Loader refuses a package that contributes past the room or that reuses an index.

### Module side after the base lands

Each draft drops its private count poke, lea detour and formatter detour. It
contributes one `ot_lfo_pmtr_dest` record and keeps only destination-specific
behaviour (fire gate, length apply, slice publish, …). Manifests remove the
peer LFO entries from `compatibility.conflicts` once `modules:compat` proves
the shared sites are base-owned. Until then the mutual conflicts stay.

### What this proposal does **not** claim

- No `events.json` entry, no base rebuild, no loader capability bump in this
  document’s landing PR.
- No forged SETUP label proof, audible destination, Keep, or measured cycles.
- No `sdk/catalog.json` pin and no move into `sdk/octabam/modules/`.
- Index allocation 30–38 remains the Project lock; changing it needs a
  coordinator update, not a silent rewrite here.

## Migration path

1. Owner reviews and merges the base table + site ownership PR.
2. Rebuild / flash a base that advertises the new capability.
3. Port each draft to contribute instead of patching; USB Undo twin of the tip.
4. Keep-safe SETUP label capture (PROB…TSTR) and audible destination where the
   module modulates timing/audio.
5. Fill `evidence/performance.json` and `tests.qualification` with real numbers.
6. Only then promote folder + catalog pin + owner first-release review.

## PERSONALIZE sibling (out of band)

Play Start and Mute Modes both grow PERSONALIZE pointer arrays and poke ANDY
`pea 0x64→0x70` while claiming the free word `0x800000dc`. That needs a
**separate** base-owned PERSONALIZE row table before those two can share a
remix; see [OCTATRACK_PERSONALIZE_TABLE.md](OCTATRACK_PERSONALIZE_TABLE.md).
It is not solved by the LFO PMTR table.
