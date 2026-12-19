# MASHUP testing

Record what you ran, on which build and which unit, and what you saw. "Not tested" is a valid answer; never write a result you did not observe, and keep emulator runs apart from hardware ones.

## Host

8 December 2026, WSL (Ubuntu, gcc 15.2, m68k-elf-gcc): `python3 -B verify.py`, all 26 checks passed. These are the engine in `mashup.c` compiled for the host, `mashup_core.s` against its source, and `test_mashup.py` (the cycle scheduler model, 10 tests). The engine covers the cycle and RTIM clamp, the stretch, ANCH and ROLL repeats, the 96-frame crossfade, HARD and ZERO. It does not cover the START and render glue, the lane layout, the page, the machine list or the sample pool: those need the base.

## Build

8 December 2026: `node scripts/module-dev.mjs mashup --build-only --out …` in WSL, from the source on branch `module/timestrx`.

- Package: module `19fda536`, 12,944 bytes on disk. It has 12,176 bytes of code and data (the Octatrack base allows 256 KiB), 1,868 of bss (14,044 in all, of 512 KiB), 135 relocations (of 2,048), 2 hooks (`ot_machines` and `ot_machine_starts`, order 72) and no stock-code sites.
- It is kept outside the checkout, at `C:\Users\Roy Walker\modwerk-builds\mashup-private\mashup-0.1.0-dev.mwrm`. Never commit it. The older `timestrx-private` package uses the old layout and signature: don't use it.
- On Windows, build in WSL with WSL's own Node (`node scripts/module-dev.mjs …`). WSL's `npm` is the Windows one: it runs Windows Python, which has no ColdFire tools and fails with a `charmap` error.

## Before the first trial: what is known or assumed

- **(8 December build; the render glue's base keeps retrigs: `glue/README.md`.) Today's base clears the retrig count on this kind of track.** On every render call of a NATIVE_FLEX machine, the base sets the track's RTRG count to 0 (`sdk/machines/octatrack/elekloader/machine_registry.c`, `mw_source_render_impl`). It does that to stop a stale-retrig DSP crash (#1051). So on today's base RTRG should do nothing on a MASHUP track. Step 5 checks that. Making retrigs work needs an owner-reviewed base change.
- **LEN mode is assumed.** The machine shows stock its length mode as value 1, taken to be TIME, so that SRC LEN acts. Step 3 checks that LEN shortens the note.
- **RATE backwards may crawl.** Between the machine's calls, stock finds RTIM where RATE was. Step 7 checks it.
- **The page is built from stock's at run time, with stock's controls moved.** Step 2 checks that every knob reads its name and values.

## First unit trial (not run yet)

You need the Octatrack connected over USB, on a Modwerk base that AMIGA runs on (it has the machine table, START dispatch and NATIVE_FLEX). Run the commands in PowerShell from the repository folder. The trial loads into RAM only, and a power cycle undoes it.

1. **Check the unit and load the module for 30 minutes:**
   ```
   npm run unit -- status
   npm run device -- try "C:\Users\Roy Walker\modwerk-builds\mashup-private\mashup-0.1.0-dev.mwrm" --seconds 1800
   ```
   Note the verdict line it prints. A crash or stall there ends the trial: write it down and stop.
2. **Make a MASHUP track and check the pages.**
   - Make a new Part, or use a spare one.
   - On T1, open SRC SETUP and choose MASHUP in the machine list. Press YES.
   - Double-tap T1 and pick a Flex sample: a drum loop of one or two bars, with LOOP off. (Needs a base with `base/machine-flex-pool`; on an older base the window lists no slots and loads only into FLEX slot 1, so load the sample with T1 as FLEX first. See `glue/README.md`.)
   - Put a trig on step 1 of a 16-step pattern at 120 BPM. Press PLAY.
   - SRC should read PTCH, LEN, RTRG, RTIM, SPD (64), GRN (64). RTRG and RTIM should show stock's values and be drawn joined, as stock joins them.
   - SRC SETUP should read LOOP, SLIC, STRT, RATE, STR (SYNC), RPT (ANCH). STRT should read 0 and RATE full forwards.
   - Turn every knob once and note any that shows a wrong word, number or range.
3. **Plain playback, LEN and STRT.**
   - Set STR to ON, SPD 64, PTCH 0. It should sound exactly like plain FLEX at normal speed. If it plays slower, stalls or crawls, stop here and note it: that is the RATE-slot risk going forwards.
   - Turn LEN down on SRC B: the note should get shorter. If LEN does nothing, the TIME value is wrong. Note it.
   - Turn STRT up on SETUP C: the note should start later in the sample.
4. **The stretch, and locks.** Listen at each setting and note what you hear.
   - SPD 32: half speed at the same pitch, with a flutter at the cycle.
   - SPD 64 with PTCH +12: an octave up at the same length.
   - Sweep GRN from 0 to 127 with SPD 32: from a buzz at GRN 0 to a stutter at 127.
   - Put trigs on steps 1, 5, 9 and 13, and lock different SPD, GRN and LEN values on each. Each step should play with its own values.
   - Assign an LFO to SPD (SRC E): the speed should sweep.
   - Try STR HARD and then ZERO against ON, at GRN 0 and at GRN 64. HARD should be brighter and clickier. ZERO should be softer, with fewer clicks.
   - Try STR SYNC on a sample whose ORIGINAL TEMPO is set in the audio editor: change the project tempo, and the loop should follow it.
5. **The retrig check: RTRG is silent on today's base.**
   - On the step-1 trig, set SPD 32, RPT ANCH, RTRG 4 (SRC C) and RTIM 1.0 (SRC D, a new track's default: one step). RTIM counts fractions of a step: in ot_emu 1/16 repeated every 7.8 ms at 120 BPM, 1/2 every 62 ms and 1.0 every step (125 ms).
   - On today's base, expect no repeats at all: one stretched note per trig. Write down whether you hear repeats.
   - If you do hear repeats, the base keeps the retrig count after all. Then check:
     - ANCH: four identical half-speed repeats, each starting from the trig's start.
     - Set RPT (SETUP F) to ROLL: each repeat goes on from where the last one got to, so the four are different.
     - Set GRN 127 (94 ms) and RTIM 1/32 (about 4 ms at 120 BPM in ot_emu; 1/2 is about 62 ms). MASHUP clamps the cycle to the time between repeats, so every repeat still flutters. The alternative, a "GRN sync" mode that follows the tempo, is not built. Note which you would rather have.
6. **A slice.** Turn SLIC on (SETUP B) with a sliced sample and play SPD 32: the stretch should stay inside the slice.
7. **RATE backwards.** Set RATE below 0 on SETUP D. The note should play backwards at its normal speed, and the stretch should follow. A crawl here is the known risk: note it.
8. **Undo it.** Let the trial end, or power-cycle the unit. Then check that T1 opens as FLEX and the project plays as before.

Write here, for each step: the date, the base build, package `19fda536`, and what you heard or saw.

## Render glue rc2 in ot_emu (11 December 2026, emulator only)

Package `mashup-glue-rc2.mwrm` (sha256 `bcfaffe2…429de9c`, from `runtime-build.json`) and the same source built with `MSH_DEBUG` for the probe; development twin of OS 1.40C, synthetic 120 BPM drum loop on T1, trig on step 1. Not hardware evidence, and nothing here was listened to.

| Check | Result in ot_emu |
| --- | --- |
| SPD 64, PTCH 0 (STR SYNC, played as ON) | no restarts; the reader moves at 1.000 frames a sample, as FLEX |
| SPD 32 | the note moves at 0.497 frames a sample, reader pitch 1.000 |
| PTCH about +11 semitones, SPD 64 and 32 | reader pitch 1.91; the note still moves at 0.497 (SPD 32) and 1.000 (SPD 64): length kept |
| GRN 0 / 64 / 127 at SPD 32 | 359 / 31 / 9 restarts in 0.78 s (cycles of 96, 1120 and 4128 samples) |
| ON against HARD at GRN 64 | mean jump at a splice 49 (ON) and 1919 (HARD); between ordinary packets 46 |
| ZERO | as HARD on this loop (1905): its ±32-frame window rarely holds a crossing of the kick |
| ANCH / ROLL, RTRG 4, RTIM 43 | ANCH restarts each repeat at the note's start; ROLL goes on from the place (351, 543, …) |
| STRT 64, LEN 7, LOOP on | the reader stays in frames 88200..99225 and wraps there |
| RATE full backwards | the note moves at −0.497 (SPD 32) and −1.000 (SPD 64) frames a sample |

Not checked there: slices (the synthetic sample has none), audio as heard, and the frame interrupt's cost (no profiled run).

## On the unit

18 December 2026, owner's MKII, RAM-booted development twin `4b45c1a0` (built with `build_core.py --dev` and the beta flags without controller rows, from `module/mashup-glue` with `base/machine-flex-pool`), package `5b433d14` (glue on `modwerk_flex.h`). `npm run device:price` without `--curve`, 3 readings of 8 s on the owner's Part 2 as it was, trial rolled back:

| | before | MASHUP installed, on no track | adds |
| --- | --- | --- | --- |
| frame interrupt, mean | 65.1 % | 65.2 % | +0.1 |
| longest frame | 94.8 % | 94.9 % | +0.1 |
| CPU meter | 74.9 % | 74.9 % | 0 |
| skipped renders | 0 | 0 | 0 |

In use, the same day and twin: `npm run device:price -- --curve T1,T3,T6,T7 --limit 115`, a scratch project the owner loaded, pattern A01 grid-recorded by the tool (trigs on T1-T6 on steps 1, 5, 9, 13, unsaved), samples on T2 and T5 only, so MASHUP's tracks trig with no sample (the test bank's medium pattern). Longest frame gained, 1 to 4 MASHUP tracks:

| package | run | 1 | 2 | 3 | 4 | fit |
| --- | --- | --- | --- | --- | --- | --- |
| `04faea0c`, glue before `modwerk_flex.h` | 1 | +10.2 | +17.6 | +21.2 | +23.9 | first 14, each 3.6 |
| `5b433d14`, glue on `modwerk_flex.h` | 1 | +19.3 | +25 | +27 | +26.5 | first 23, each 2 |
| `5b433d14` | 2 | +13.6 | +21.5 | +26.5 | +25.6 | first 16.5, each 5 |

Every run: admission held on the empty and medium patterns, 0 dropped renders, 0 stalls; at rest 0 to +0.1. Every run is **NOT RELEASABLE**: the first instance takes the medium pattern to 101.5-106.3 % of a frame. The two builds differ by two loads a render on these sampleless tracks (the stretch returns at `live`), so the gap at one track is within the readings' scatter as far as three runs show; it is not settled. On tracks that play a sample, the same day: `--curve T2,T5` (the two tracks with samples), so each step compares FLEX playing the sample with MASHUP playing it, at MASHUP's defaults (SPD 64: the stretch follows the sample, no restarts). `5b433d14`: longest frame 91.9 % with stock, 99.7 % with MASHUP on T2, 103.3 % on T2 and T5, so +7.8 and +11.4, fit first 7.8, each 3.6; both patterns admitted, 0 dropped, 0 stalls; this run passed the release-cost check. The same curve on `04faea0c` stopped twice before measuring (A01 read 72.8 % and 71 % with stock alone, under the tool's 75 % floor), so there is no before-and-after pair for sampled tracks. Not measured: SPD away from 64 (restarts, fades, ZERO's search). Nothing was listened to.

## Stock flows

Not tested. List the stock flows you compared with and without the module (docs/module-guides/README.md, Leave stock flows alone).

## Performance

Not measured. Listing it needs evidence/performance.json: `npm run perf:audit -- template coldfire` (docs/MODULE_PERFORMANCE.md). Measure the price once it plays: `npm run device:price -- --curve T1,T3,T6,T7 <package>`.

## Render glue rc4 in ot_emu (11-12 December 2026, emulator only)

The source of rc4 built with `MSH_DEBUG`, on a development twin of OS 1.40C whose base has `base/machine-flex-pool`. Two synthetic drum loops. Not hardware evidence, and nothing here was listened to. rc4 replaces rc2's SYNC, ZERO and STR rows above: STR is now OFF, ON, SYNC, HARD, ZERO.

| Check | Result |
| --- | --- |
| ORIGINAL TEMPO | AED > ATTR from 105.83 to 106.75 moved the word at +0x114 of the sample's settings from 2540 to 2562 (106.75 x 24) |
| SYNC, sample at 106.75 | place speed 1.125 at project 120.0, 1.220 at 130.2, 0.560 at 60.2 (expected 1.124, 1.220, 0.564); the pitch did not move |
| ON at project 60.2 | 0.999: only SYNC follows the tempo |
| Mean jump at a splice, SPD 32, GRN 64 | ON 49, HARD 1919, ZERO 583 (1905 in rc2); the loop itself moves 46 a frame |
| Mean jump at a splice, SPD 32, GRN 0 | ON 61, HARD 343, ZERO 150 (333 in rc2) |
| STR | draws as a five-position switch and steps OFF, ON, SYNC, HARD, ZERO |
| Sample window on MASHUP | lists the Flex slots; LOOPB loaded into slot 2 and was picked, slot 1 kept LOOPA for a FLEX track 2, and the track stayed MASHUP; FLEX from the machine list still leaves MASHUP |

### AED on a MASHUP track (18 December 2026)

On the owner's MKII, twin `4b45c1a0`, AED did nothing on a MASHUP track and worked on other machines. Cause, read from the OS image: the audio editor takes its sample from SRC SETUP's machine-list row (STATIC, FLEX or a recorder) and ignores the AED key for any other row, and MASHUP's row is 5. The base on `base/machine-flex-pool` now reports FLEX there for a machine whose pool is stock's Flex list. In ot_emu (MKII panel, no card, package `75ffdb52`): MASHUP picked on T1, SRC SETUP's list moved off and back to MASHUP's row, then AED. Twin `4b45c1a0`: the editor's type 5, slot -1, AED did nothing, as on the unit. Twin `f5fd8cd7` (with the fix): type FLEX, AED opened. Not yet run on a unit, and with no card no sample was in the editor.

### Previews on a MASHUP track (19 December 2026)

Owner's MKII, RAM-booted development twin `a4116d46` (from `module/mashup-glue` with `base/machine-flex-pool`), 30-minute trials through a shared session, T1's voice record read every 2 s. Hardware results, by ear and by reading memory; nothing measured beyond that.

- **AED straight after a pick:** opens with the new base (`mw_aed_type` decides from the picked row's machine). Before, it stayed on "no sample" until a double tap on T1 reopened the Flex list.
- **SRC double tap from AED:** does not open SRC SETUP on a stock FLEX track either: stock behaviour, left as it is.
- **The Flex list's audition and AED's TRIM playback:** while a preview plays, stock writes plain FLEX values into the track's lane in place of MASHUP's and writes MASHUP's back after. MASHUP's view had read those as its own: LEN mode TIME with LEN 0 ended the voice at 0x632 of 0x31951 (a quarter-step loop), then RATE 0 ran it backwards (voice +0x24 0xc000). Package `09a757bd` leaves the lane and stock's START and render alone during a preview on its track (AED or the SRC list window open on it): both previews played the whole sample forwards (end 0x31951, +0x24 0x4000), as on stock FLEX.
- Not checked: a preview while the sequencer plays the same track, and sequenced trigs while AED is open on the track (they now play as stock's, without MASHUP's retrigs or stretch).
- **DSP stopped (open):** later in the same trial (`09a757bd`, transport playing at 160 BPM, MASHUP on T1 with retrigs and stretch active), the unit showed stock's DSP-stopped message. The base's log for that boot shows a load shed and a late entry at +1125 s, CPU up to 77.6 % in that minute (T1-4 up to 42.5 %), 26 skipped renders, and a stall record (reason 1) in the same moment. T1's voice just before it: reader restarts every few hundred milliseconds and once a speed halfword of 0xffff (barely moving backwards). Cause not found yet.
- **Worst-case cost after the DSP stop (19 December 2026):** same twin `a4116d46`, package `09a757bd`, the owner's project at 160 BPM, MASHUP on T1 with a sample, about 30 s per state, guard and stats read every 2 s. Frame interrupt peak / mean, share of one frame: stopped 33 / 25 %; stock FLEX on T1 73-79 / 38.8 %; MASHUP at defaults 82-91 / about 51 %; RTRG at the top with the shortest RTIM 86-90 / about 57 %; plus the shortest GRN and SPD swept top to bottom 88-98 / 55-60 %; RATE moved through 64 83-91 %; STRT 64 with LEN 8 up to 90 %. No skipped render in any state, so no setting tried overloads the frame; the DSP stop is still unexplained.
- **Sample list open while playing (fixed in `73f0ec3b`):** with `09a757bd`, opening T1's sample list while the pattern played made MASHUP's own trigs take the preview path, and stock played MASHUP's bytes as FLEX's: full speed backwards (speed halfword 0xc000, the whole sample). Previews now apply only while the transport is stopped. With `73f0ec3b` on the same unit and twin, the same case plays forwards (0x4000) with MASHUP's own note ends, frame peak 89-91 %, no skips. A stopped-transport preview was not re-checked by ear with `73f0ec3b`; its path is unchanged.
