# Base-owned LFO PMTR extension table (`ot_lfo_pmtr_dest`)

Status: **scaffold in the Modwerk base registry** (MOP-35). The table,
formatter, count and SETUP encoder beq are declared in
`sdk/machines/octatrack/events.json` and read by
`sdk/machines/octatrack/elekloader/lfo_pmtr_dest.c` / `.s`. Destination lea
is coded as a stub but **not yet claimed** as an owned site. The committed
`octatrack-base.elemod` still needs an owner OS rebuild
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
4. Nops the PMTR **beq** that skipped WAVE’s descriptor-count clamp (MOP-34).

Two such modules in one remix collide on the count poke, the shared lea, and
the beq site. The alone-sink / single-extender stopgap is therefore
**single-extender only**. Catalogue coexistence of PROB…TSTR needs the base to
own the extension.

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
| SETUP encoder beq | `own` at `0x4003923c` length 2 | Nop stock `beq.s` so PMTR uses WAVE’s clamp | Yes (source; MOP-34 twin proved) |
| Destination dispatch | `mw_lfo_pmtr_dest` (asm) | On PMTR ≥30, `a1 = words[track]`; else stock lea+cmpi | Code ready; **site not claimed** (synth overlap) |

### SETUP encoder clamp (MOP-34 twin live-patch)

Exact numbers only (do not invent others):

| Field | Value |
| --- | --- |
| Address | `0x4003923c` |
| Form | Own / Poke (**not** a Detour at `0x40038e04`) |
| Length | **2** |
| Stock | `6734` (`beq.s` → `0x40039272`) |
| Write | `4e71` (`nop`) |
| stock_guard (OS 1.40C) | `c874bc29e99f2e67290d6cdb1caa2a67a4d8ec079434fef4eaa0715e902f4ac1` |
| Rejoin | N/A (in-place). Fall-through continues at **`0x4003923e`** (`move.l d5,-(sp)`) |
| Clamp body | `0x4003923e` then `0x40039240` |

Twin USB Undo proved SETUP can reach PMTR index **30** with LCD **PROB** after
this nop plus the count poke. Jumping into `0x40039240` would skip the d5 push;
the base reader pokes the 2-byte nop instead. Function entry `0x40038e04` is the
whole page-2 encoder prologue — do not claim it for this fix.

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
wins. Guards for owned sites match trig-prob / MOP-34 filled 1.40C hashes.

### Module side after a flashed base that owns these sites

Each draft drops its private count poke, formatter detour and beq nop,
contributes one `ot_lfo_pmtr_dest` record, and keeps destination-specific
behaviour. Dest lea stays private until the base claims `0x4000d042`.
Manifests remove peer LFO entries from `compatibility.conflicts` only once
`modules:compat` proves the shared sites are base-owned. Until then the mutual
conflicts stay. Drafts remain under `sdk/drafts/` (no catalog force-list).

**trig-prob (MOP-40):** `runtime.json` contributes `tp_lfo_pmtr` (index 30,
order 10). Manifest no longer carries count/formatter/beq alone-sink sites.
USB package keeps dest lea `0x4000d042` and trig gate `0x40006844`. MOP-37
twin `2d1ac323…` proved SETUP PMTR=PROB under Undo with that contribute shape;
alone-sink packages verify-reject on a base that owns the three sites.

### What this does **not** claim

- No forged Keep, audible destination, or measured cycles on a rebuilt base
  image (MOP-34 twin was Undo-only on a private package).
- No `sdk/catalog.json` pin and no move into `sdk/octabam/modules/`.
- Index allocation 30–38 remains the Project lock.

## Migration path

1. Owner rebuilds/flashes a base from this source (`npm run octatrack:base`).
2. Owner-reviewed synth LFO-depth pad migration; claim dest lea `0x4000d042` (MOP-39).
3. Port each draft to contribute; drop private count/formatter/beq; USB Undo twin.
   (`trig-prob` source port is MOP-40; remaining peers still alone-sink.)
4. Keep-safe SETUP label capture (PROB…TSTR) and audible destination where needed.
5. Fill `evidence/performance.json` and `tests.qualification` with real numbers.
6. Only then promote folder + catalog pin + owner first-release review.

## PERSONALIZE sibling (out of band)

Play Start and Mute Modes both grow PERSONALIZE pointer arrays and poke ANDY
`pea 0x64→0x70` while claiming the free word `0x800000dc`. That needs a
**separate** base-owned PERSONALIZE row table before those two can share a
remix; see [OCTATRACK_PERSONALIZE_TABLE.md](OCTATRACK_PERSONALIZE_TABLE.md).
It is not solved by the LFO PMTR table.
