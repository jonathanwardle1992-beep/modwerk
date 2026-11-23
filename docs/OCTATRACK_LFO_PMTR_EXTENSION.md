# Base-owned LFO PMTR extension table (`ot_lfo_pmtr_dest`)

Status: **scaffold in the Modwerk base registry** (MOP-35). The table,
formatter site and count ownership are declared in
`sdk/machines/octatrack/events.json` and read by
`sdk/machines/octatrack/elekloader/lfo_pmtr_dest.c` / `.s`. Destination lea
and SETUP encoder seams are coded as stubs but **not yet claimed** as owned
sites. The committed `octatrack-base.elemod` still needs an owner OS rebuild
(`npm run octatrack:base -- --write`) before any unit runs this code.
Catalogue pins and `sdk/octabam/modules/` promotion remain blocked.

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

Alone, each draft still (until migrated):

1. Pokes the audio LFO page **PMTR count** (stock site around `0x400d38a8`)
   from 30 up to “stock + this one”.
2. Detours the destination **lea** (stock `0x4000d042`, pad_to=8 with the
   following `cmpi`) so its index writes that module’s live word.
3. Detours the PMTR **formatter** so the SETUP label prints for its index.

Two such modules in one remix collide on the count poke and on the shared lea
site. The alone-sink / single-extender stopgap is therefore **single-extender
only**. Catalogue coexistence of PROB…TSTR needs the base to own the extension.

FM Synth already overlaps the lea pad (`0x4000d03e` pad 8); Trig Prob lists
`synth` in `conflicts` for that reason. Owning `0x4000d042` length 8 in the
base would fail `modules:compat` against synth until that depth pad is
migrated (owner-reviewed). The reader’s `mw_lfo_pmtr_dest` stub is ready;
the events.json site list omits the lea until that lands.

## What the base owns today

| Piece | Kind | Role | Landed? |
| --- | --- | --- | --- |
| `ot_lfo_pmtr_dest` | table (index 31, room 16) | Contributed records: index (≥30), label, 8 track halfwords, flags | Yes (registry + reader) |
| Count | `own` at `0x400d38a8` | Publishes `30 + unique contributed indexes` on table change | Yes (source; needs base rebuild) |
| Label formatter | `jmp` at `0x4003bf64` → `mw_lfo_pmtr_format` | On PMTR ≥30 with a record, print contributed label; else stock | Yes (source; needs base rebuild) |
| Destination dispatch | `mw_lfo_pmtr_dest` (asm) | On PMTR ≥30, `a1 = words[track]`; else stock lea+cmpi | Code ready; **site not claimed** (synth overlap) |
| SETUP encoder | `mw_lfo_pmtr_enc` (asm) | PMTR must hit WAVE’s count clamp, not skip it | Stub ready; **site not claimed** (need guard + length) |

### SETUP encoder clamp (MOP-34 RE)

Exact addresses only (do not invent others):

| Address | Role |
| --- | --- |
| `0x40038e04` | LFO page-2 encoder decision: when **d4==0** (PMTR), stock **beq-skips** the count clamp |
| `0x40039240` | Descriptor-count clamp WAVE already uses; both paths rejoin later |

MOP-31/34 live: count word already `31` while SETUP PMTR still sticks at **29** then wraps to **0**. So poking `0x400d38a8` alone never moves the PMTR dial — PMTR never enters `0x40039240`. The base stub `mw_lfo_pmtr_enc` sends PMTR into `0x40039240` instead of taking the skip. Twin live-patch of that skip is in progress; claim `0x40038e04` in `events.json` only after that patch confirms displace length and an OS SHA-256 guard is filled (no invented guards).

### Record (ABI sketch in `modwerk_events.h`)

```c
struct modwerk_lfo_pmtr_dest {
    uint16_t index;
    uint16_t flags;       /* MODWERK_LFO_PMTR_AUDIO, … */
    const char *label;
    uint16_t *words;      /* 8 halfwords, track-indexed */
};
```

Loader room refuses a 17th contributor. Duplicate indexes: first contribution
wins. Guards for owned sites match the trig-prob draft’s filled 1.40C hashes.

### Module side after a flashed base that owns these sites

Each draft drops its private count poke and formatter detour, contributes one
`ot_lfo_pmtr_dest` record, and keeps destination-specific behaviour. Dest lea
and encoder detours stay private (or unused) until the base claims
`0x4000d042` / `0x40038e04`. Manifests remove peer LFO entries from
`compatibility.conflicts` only once `modules:compat` proves the shared sites
are base-owned. Until then the mutual conflicts stay. Drafts remain under
`sdk/drafts/` (no catalog force-list).

### What this does **not** claim

- No forged SETUP label proof, audible destination, Keep, or measured cycles.
- No `sdk/catalog.json` pin and no move into `sdk/octabam/modules/`.
- No claim that PROB is selectable on LFO SETUP on hardware yet: encoder
  claim + flashed base + twin confirmation still outstanding.
- Index allocation 30–38 remains the Project lock.

## Migration path

1. Owner rebuilds/flashes a base from this source (`npm run octatrack:base`).
2. Finish twin live-patch of the `0x40038e04` PMTR skip → fill guard → claim encoder site.
3. Owner-reviewed synth LFO-depth pad migration; claim dest lea `0x4000d042`.
4. Port each draft to contribute; USB Undo twin of the tip.
5. Keep-safe SETUP label capture (PROB…TSTR) and audible destination where needed.
6. Fill `evidence/performance.json` and `tests.qualification` with real numbers.
7. Only then promote folder + catalog pin + owner first-release review.

## PERSONALIZE sibling (out of band)

Play Start and Mute Modes both grow PERSONALIZE pointer arrays and poke ANDY
`pea 0x64→0x70` while claiming the free word `0x800000dc`. That needs a
**separate** base-owned PERSONALIZE row table before those two can share a
remix; see [OCTATRACK_PERSONALIZE_TABLE.md](OCTATRACK_PERSONALIZE_TABLE.md).
It is not solved by the LFO PMTR table.
