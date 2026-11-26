# Octatrack hardware traps

Things that work in the emulator or on paper and fail on a real Octatrack
MKII (OS 1.40C), found while bringing up the Modwerk base, its USB link and
the DSP loader on the owner's unit in October 2026. Read this before
changing the base (`sdk/machines/octatrack/elekloader/`), the upload
transport (`sdk/runtime/upload/`) or the DSP loader. Octabam's own traps are
in [sdk/octabam/AGENTS.md](../sdk/octabam/AGENTS.md); the long record with
every run is [OCTATRACK_ELEKLOADER_MIGRATION.md](OCTATRACK_ELEKLOADER_MIGRATION.md).

Each entry: what you see, why, the rule, and the build it was observed on.
Entries reported from other units, rather than seen on the owner's, say so.

## USB and EP0

**No EP0 IN reply may be a whole multiple of 64 bytes.** The unit froze
once: a stale zero-length packet made the next IN return 0 bytes and stock's
ISR looped until the next SETUP. Pad or size replies (IDENTIFY 72, DIAG 68,
the screen 1028, the loader report 4 × words with words not a multiple of
16). Observed on `usbtest2`; rule kept since.

**No EP0 OUT data stage may be a whole multiple of 64 bytes either, unless
ZLT is off.** Stock leaves zero-length termination on in the EP0 OUT queue
head, so a 128- or 192-byte SUBMIT never completed and the base abandoned
it (127, 191 and 255 worked). The base clears ZLT (dQH word 0, bit 29) when
it primes its data stage, and the client never sends such a frame (it
shortens that chunk by a byte), so older bases work too. `usbtest9`,
`508b0e52`.

**An EP0 OUT data stage can go unanswered two ways, and the tick
covers both.** Measured on the owner's MKII, 11 October 2026, about one
SUBMIT in 50–100 (502 primes: 29 of the first kind, 2 of the second). (1) The
stage completes inside the ISR after the poll at the start of the transfer
path, and stock's completion loop takes the bit: no new interrupt, no status
stage. (2) The stage stops part way: 64 bytes of a 120-byte frame arrived (the
queue head's overlay token `0x00388080`), the endpoint is still primed, and
the host waits on a status stage that never comes. libusb gives up after its
timeout; a browser may wait for ever. `modwerk_ep0_tick` (60 Hz, USB held off
with the level-4 lock) finishes a stage that has completed and, after half a
second without completion, refuses the frame and stalls EP0. The host then
sees a stall and a REFUSED result for its sequence, and submits again (a
refused frame never ran). Counters: `caught`, `stalled`, `stuck_overlay` in
ep0.c (read with `mem:`). The cause of (2) on the wire is not known.

**Host frames wait for the boot restore.** The saved module set is
reinstalled about 3 s after boot and its DSP code loads afterwards. An
install in that window was refused as busy (the loader refuses to replace a
module while DSP code is publishing), and a change accepted before the
restore would be overwritten by it. The engine hook holds a queued frame
(the host reads it as pending) until the restore has run and the DSP manager
is idle, never past 10 s after boot. The engine runs only when something
posts to its queue, so the tick wakes it while it holds (a hold without that
left a RAM-booted base answering nothing until a power cycle). Bus resets
are still handled while it holds, unless a frame waits (`mv_service_held`).
The dev tool first reaches a RAM-booted base about 11 s in, so it cannot
exercise the hold.

**A fresh session can take over a half-staged transaction.** When a reply
goes missing mid-transfer, the base is left `receiving`. `UploadSession.adopt()`
takes its transaction number from the status so `cancel()` can undo it; the
site's clean-up and `npm run device -- recover` both do this. A published
candidate cannot be adopted (its previous set is unknown); the base rolls it
back after 10 s of USB quiet. The `serve` session's request every 4 s keeps
the base from ever seeing that quiet.

**Windows binds WinUSB only to a USB 2.10 device that answers BOS and the
Microsoft OS 2.0 set.** Both requests reach the base through stock's
unknown-request STALL tail; the device descriptor needs a copy (stock's sits
in the protected bootloader range). macOS and USB disk mode are unaffected.
`usbtest8`. On Windows 11 the vendor interface came up as a WinUSB device with
no driver install, next to the card's mass storage (flashed base `19d37e25`
and `ee76c36f` (S54), 12 October 2026), and libusb drives it.

**Another Elektron box on the same host can shadow the Octatrack in a plain
`idVendor=0x1935` libusb find.** Analog Heat +FX (`0x1935:0xb53`) enumerates
first on DESKTOP-JH92J0W and has no Modwerk vendor interface
`(0xff, 0x4d, 1)`. `scripts/octatrack-usb-bridge.py` must walk every Elektron
device and claim the one that exposes that interface (observed 23 November
2026, MOP-28).

**WinUSB refuses a control transfer longer than 4,096 bytes** ("Invalid
parameter", before anything reaches the wire); macOS and Linux take the
protocol's 4,148-byte frames. Every frame must fit 4 KiB: the client sends
chunks of `UPLOAD_CHUNK` (4,044 bytes, 4,043 after the 64-byte rule above),
and the base accepts any chunk length. WebUSB on Windows uses WinUSB, so the
site has the same limit. Seen as a RAM boot failing on its first chunk
("chunk was not confirmed", no device refusal), S54, 12 October 2026.

**The flashed `usbtest9` times out on 4,095-byte frames; RAM boots from it need `--chunk 4096`.** It predates
the tick that answers stuck EP0 stages (S43). On the owner's MKII from macOS, 12 October 2026, staging a RAM-boot
image in the client's default frames (4,043-byte chunks, the WinUSB limit) failed five times in five, at chunks
4-60: a data stage timed out after 2 s and the session stopped ("chunk was not confirmed"). With 4,148-byte
frames (`device boot DIR --chunk 4096`; serve: `boot DIR 4096`) the same 1.3 MB staged in about 1.3 s, twice,
the base refusing some SUBMITs with a stall that the client retries. Bases from S43 on are not affected. Windows
cannot send those frames, so a unit flashed with `usbtest9` RAM-boots from macOS or Linux only. The next RAM boot
after those failures (4,148-byte frames, staged and armed) hung at the logo until a power cycle; whether the failed
stages, or a DSP left stalled by the restart that had put the unit on `usbtest9` before them, caused it was not found.
After the power cycle one RAM boot with `--chunk 4096` came back in 15 s.

**macOS keeps stale device entries after the unit disappears abruptly**
(`ioreg` shows inactive IOUSBHostDevice nodes held by `configd` or
`systemstats`). They are harmless; a power-cycled unit enumerates beside
them. If a unit does not come back at all, the cause is on the unit.

**The bench must serialize whole control transfers.** Its socket's `setup`,
data and status commands form one transaction. Serializing individual commands
does not prevent the site's keepalive IDENTIFY (72 bytes) from overlapping a
pending SELFTEST (96 bytes). On the owner's MKII, the ABI 8 candidate at source
`e86283a6` produced a short self-test record through the unqueued host adapter;
the device remained responsive. A deterministic host fixture reproduces the
overlap, and six separate trial/self-test/Undo runs passed with the transaction
queue. Keep strict response lengths; this host evidence does not establish
combined-set audio or reboot persistence.

**Extracted 1.40C MAIN starts at `0x40000400`.** Map stock addresses to file
offsets from that section's load address, not the `0x40000000` vector base.
After a runtime install, compare every declared relocation with an independent
fresh link, including words beyond any leading-code sample. The private CC Map
and Recorder Loop Fix envelopes prepared from `e86283a6` passed sequential
emulator install/remove with these checks; that does not establish hardware,
coexistence, MIDI, audio or reboot behavior.

**A source-linked base's DDR symbol is not a MAIN file offset.** Elekloader
places `.run` in appended flash and copies it to its DDR execution address at
boot. To inspect an authored identity or arena binding in a private build,
translate through that build's native `.run` load/execution map, after checking
the saved MAIN length and hash and bounding the translated span. The frozen
`e86283a6` base's identity binding was checked this way; subtracting MAIN's
load address from its DDR symbol would read the wrong place.

**A reconnect failure need not mean the RAM image failed to boot.** The host
bridge must catch transient enumeration/claim failures while the device returns,
dispose partially opened handles and keep listening for the next explicit
request. Never replay a write, reset USB or select a configuration as recovery.
The same `e86283a6` candidate identified successfully after this host fix on the
owner's MKII; the earlier dead bridge could not establish a device boot failure.

**Snapshot StockCopy sources before activation.** A source span can overlap a
site the package replaces. Reading it after Keep compares the loader's correctly
replayed original bytes against the new detour. The CC Map private runtime
adapter exposed this verifier error in the emulator on 13 October 2026. Capture
and hash-check the original spans before install, then compare the installed
copies and removal against those snapshots.

## RAM boot

**Private resident DSP packing needs an execution oracle.** In preparation
`2f66d5d6`, each original upload stream was extended with source-pinned authored
initialization records, preserving its stock prefix, terminator and trailer.
An independent ColdFire execution check verified both complete streams,
linked blob/scratch bounds and saved registers. Share initialization storage only
when complete typed-record bytes are equal, then verify each core independently.
This proves the packing shim, not a complete base boot, audio, timing or
persistence.

That preparation reserves the core 1 wait/meter counter at X:$7fff, outside
Analog BD's initialization and reset ranges. Preserve that ownership boundary
and exclude the counter from X probes; the older X:$2840 location overlaps
Analog BD's authored tables. This is a private native proof, not hardware
qualification of resident modules.

**Only the flashed base's gate decides a RAM boot.** After the soft reset
the bootloader always unpacks the flashed image, so its gate reads the
mailbox. Each build puts its stage at another address, so a boot armed by a
RAM-booted base fell back to the flashed one. The gate (`usbtest9`) scans
the platform reserve for exactly one valid mailbox and spends every one it
finds; the build refuses a stage outside that range.

**A soft reset leaves the USB controller and its PHY as they were.** One RAM
boot in about six came back with the screen working and no USB until a power
cycle. The base now stops the controller (USBCMD.RS = 0) and waits about
50 ms before the reset; with that, 20 of 20 boots came back
(`usbtest9`, 12–16 s each).

**REMIX SWITCH's DSP park works for RAM boot.** Audio, sequencing and the
card were normal after RAM boots, including into bases with edited DSP
payloads.

**`npm run device -- boot` must wait for the unit to go away.** With the
same base before and after, its identity answers before the reset fires.
Wait for a failed request, then for HELLO (the engine refuses SUBMIT for a
moment after the restart).

## Writing NOR over USB

**Stock's OS UPGRADE reads the whole card file into RAM, then erases and programs NOR from there** (1.40C:
the sector erase at `0x40020628`, the 256-byte page program at `0x400206f4`, the 37 sector starts at `0x400a95c0`,
8 KB boot sectors from `0x4000` then 64 KB to `0x1f0000`). Both routines unlock, command and poll the chip
themselves and mask interrupts only around the command bytes, so calling them from the engine task keeps the
frame interrupt within its limit. The file buffer stock uses (`0x46147b2c`, its length at `0x46147b28`) is not
free in normal operation (a 28-byte-record list lives there too): the base copies the container into its own
reserve instead (`flash.c`). The bootloader depacks NOR from `0x4012`, the section header, and checks nothing: an
image that does not boot is recovered over DIN MIDI only, so the base writes only a container that depacks to the
base it is itself running (`sdk/machines/octatrack/elekloader/README.md`, "Updating the base over USB").

**Not yet seen on a unit (20 October 2026):** the USB write is host-tested against a NOR model and the stock
routines are read, not run; the first hardware run is the owner's call, with a MIDI interface at hand. Qualify
the written base after a sustained power-off too, not only the soft restart that follows the write (a tester reported a base stalling at the logo only after minutes
powered off, 18 October 2026).

## Simulating the user

**Never post key event records to stock's queues directly.** It crashed the
unit twice, minutes later, and a remote STOP made a brief distortion instead
of stopping: stock's handlers also read the panel parser's held-key rows.
Feed the parser the panel's own bytes through its byte ringer instead (row
report `0x20 | row` with the row's held keys, `0x30 | encoder` with a signed
delta, `0x40` with the fader position), masked as the UART interrupt does.
This is what octemu's emulated panel sends too. Remote PLAY, STOP and
auto-stop work this way (development base `54f2ce5c`).

**Moving the cursor in an FX chooser does not pick; YES does.**

**A script's YES can land somewhere else.**
- *The MODWERK CONNECTED popup.* It shows when a host connects after a
  quiet spell, and seemed to swallow a YES sent about 2.9 s after the
  connection (one try, 11 October 2026). Wait 3.5 s after connecting before
  sending YES or NO.
- *A PROJ menu left open under a page.* If page keys open another window
  while the PROJ menu is still open, the menu's input layer stays
  registered. YES then reaches the menu's focused row, unseen: a pick on
  the FX2 list opened SYSTEM > MODWERK's hint. The menu also keeps its
  focus after closing (`0x400cbda8`).
- *Check.* The input layers are a list at `0x460d165c` (`npm run device
  -- mem`). With no menu open there are two: the base layer and the open
  window's. To clear a stale menu, open PROJ, press LEFT, then NO.

**Auto-stop never stops a recording, and never for a disconnect's
rollback.** The controller answers `unsafe` while the unit plays (the
backend's "not stopped") and the host retries.

## DSP loader (dynamic DSP code)

**eDMA source buffers must match the inherited transfer size.** The loader
reuses stock's TCD0 and inherits its 16-byte bursts. Its packet buffer sat
4 bytes off a 16-byte boundary: the chip raised a source address error
(`ES` 0x80000080), the frame engine stopped, and nothing played until a
power cycle. The emulator does not check alignment. The buffers are now
aligned and the build refuses a misaligned one.

**When frames stop, everything stops.** Core 0 writes a word per frame and
waits for the ColdFire to take it; if the ColdFire's frame chain stops, the
sequencer sticks on its first step and USB audio has nothing to send. Read
the loader report (`npm run device -- report`): frames, job state, eDMA
`ES`, the TCD CSRs, stalls and drained words show where it stopped.

**A watchdog on the tick runs but cannot revive a dead frame chain.** Its
heartbeat kept climbing after every freeze, it detected the stall and
drained the frame words, but frames never resumed: a corrupted DSP needs
both cores stopped, parked and re-uploaded, as RAM boot does. Prevent the
collision instead of relying on the watchdog.

**Never hold off the frame interrupt for more than about 200 µs.** The DSP frame interrupt is level 5 and the eDMA
frame transfer level 6 (Octabam's KERNEL.md).

Measured on the owner's MKII, 11 October 2026 (development request 20):
- **Up to 200 µs:** masking every interrupt for 100, 150 and 200 µs, 25 times each while playing, left frames running.
- **300 µs:** frames stopped within the first few masks.
- **What dies:** core 0 stops for good and does not wait for the host (its HSR's RXDF is clear). That fits its audio
  DMA dying when the bank word is taken past a ring half (16 samples, 363 µs).

How it hit the loader:
- **The masked work.** The loader masked everything for a module switch and a reclaim: stack scans, the DSP switch,
  the chooser page. That lasted up to about 760 µs on an install and 70–200 µs on a removal.
- **The stalls.** About one install or removal in ten stalled the DSPs (Euclid at cycles 7, 7 and 10; E-Verb at
  about 12).
- **The fix.** It now locks at level 4: no task switch, no USB, no storage, but frames run. Only the stock-code bytes
  are written fully masked; the longest such span measured 3,219 timer counts (24 µs).
- **The result.** 20 Euclid and 20 E-Verb install/remove cycles while playing, no stall.

Any other code that masks at level 5 or above must stay well under 200 µs.

**A switch's masked span grows with the module's stock-code sites.** The loader used to check, write and read back
every site byte through the uncached alias inside the mask, about 6.5 µs a site: Play Modes (35 sites) held frames
229 µs, FM Synth (24) 203 µs, Euclid (3) 25 µs (development twins of `99336d35`, 16 October 2026). With both in a set,
a sync's self-test and a power-on restore each stopped the DSPs once ([finding 46](OCTATRACK_BETA_TEST_PLAN.md#findings-log)).
Now only the writes are masked, a word at a time, and the checks run under the lock: 69 µs for the same set. To
measure, read `modwerk_masked_max` with `mem` on a development base (the outermost masked span since boot, in
132 MHz counts); recording `__builtin_return_address(0)` in `modwerk_machine_unmask` beside it names the caller.

**The DSP watchdog only sees stopped frames while a loader job waits.** `modwerk_dsp_stalled` counts only while a
transfer or a job (a meter PEEK, a pick) is in flight, so the record is taken at the next such job, not when the
frames stopped.

**A RAM boot does not rescue a stalled DSP; it hangs at the logo.** The soft reset parks both DSP cores first, and a
hung core does not park. After a DSP stall only a power cycle helps.

**After a crash restart, power-cycle before the next RAM boot** (rule from 12 October 2026, until disproved). A crash
restart (`crash.c`, or `crashtest`) lands on the flashed base without a power cycle, and its DSPs may be left as the
crash found them. That day the unit was found on the flashed `usbtest9` after an unknown restart, and the first RAM
boot from there hung at the logo (above, under USB and EP0). So after any restart that was not a power cycle, ask the
owner for one before arming a RAM boot.

**Never select core 1 at state 7, not even to read its host flags.** The
loader read each core's answer flags by setting the DSP select byte
(`0xfc0a400c`) to the core and back, from state 7. For core 0 that wrote the
value already there; for core 1 it switched, and the frames stopped: with
a packet sent there, and with nothing sent at all (`dsp2-AB2`, `core1Sent`
0). Stock switches cores only early in the frame (state 2 selects core 1,
state 3 core 0). Core 1's packet now goes right after stock's state-2 push,
and its flags are read at state 3's entry, while state 2 still has it
selected. With that (`dsp2-AB3`, `35b48eb4`) core 1 answered a probe and
took E-Verb's 68 packets with frames running.

**Clean a host word before a 56-bit compare.** E-Verb's upload to core 0
was refused at its fifth packet every time: a WRITE whose opcode, count and
offset, masked to 16 bits, were all in range (record `$020003`, count 24,
offset 136, `dsp2-AB2`), with a good checksum and no overrun. The receiver
masked each word with `and #$ffff` and then used `cmp` and `do`, which read
all of A, and `and` leaves A2 stale (Octabam's own trap). The receiver now
rewrites the header words masked once, after the magic check, and tests the
magic with `eor` then `and`, whose Z flag looks only at A1. All 68 packets
then went through on the unit (`dsp2-AB3`). The fix confirms that some header
words reach the DSP with junk in bits 16 to 23. Which bits and why was not
measured.

**The project's working state survives a RAM boot.** Picks made under one
test base were still there after booting the next (stock keeps a working
copy of the project on the card): a chooser opened on E-Verb, the last row,
so a scripted DOWN did nothing. Read the screen before scripting a chooser.

**A project that used a static module triggers its load at install.**
Static E-Verb and dynamic E-Verb share effect id 27, so installing E-Verb
started an upload at once on a project that already used it. Test the loader
on a blank project first.

**dsp_asm writes a `brclr` label target absolute, forward or back.** The chip reads that word as a displacement
(stock's self-wait at P:$57 is `0cd341 000000`); dsp_asm emitted `0cd341 001000` for a branch back to $1000, and
the label's address for a forward branch too (a branch four words ahead at P:$1098 went to P:$2134 and core 0
ran off the end of P memory, reported 16 October 2026). An assemble-and-decode roundtrip does not catch it: a
decoded label matches any number. Loop with `do forever` and `brkcs` instead (core 1's counted wait), or write
the displacement as a number and check it against the listing. Keep labels from being parts of other labels
(dsp_asm substitutes label text anywhere: `c1wait` inside `c1waited` stopped the build).

**Don't use `rep` in DSP code that runs every frame; use a DO loop.**
A calibration build spending 2,000 more cycles a frame with `rep` on both cores
hung the unit at its logo (`dsp3-B2`); the emulator ran it. The same amount in
an interruptible DO loop on core 0 alone was fine. A developer's report from an
MKI (11 October 2026, measured on the unit) gives the mechanism. Stock P code has
no `rep` at all, on either payload, and a REP is not interruptible (56300 FM
§2.3.2). The host-port handlers (P:$588/$597 on payload A) arm DMA0/1 from
M_HORX and must answer at once. Answered late, the ColdFire's transfer slips by
a word:
- each sample's read-back is torn, its halves from different moments, with L and
  R offset by a word;
- at worst ColdFire RAM is written out of place: a garbage project name, "never
  saved", "set not mounted", until a power cycle.

A per-sample `rep #21` did this on both cores, and the same loop as DO fixed it.
In this repository Spectrum (4), Character (5) and Modulation (1) still use
`rep`; the report also names busdelay, character-txtr, testgen and vocoder (at
init only). The base and the modules in today's runs (E-Verb, Mini Verb,
TapeHead, Euclid, Air Chorus, Tape Echo) have none. Not checked against "Junk on
main R" yet.

**Dense DSP work in a memory block a DMA uses stalls that DMA (reported, not
reproduced here).** When the core and a DMA channel contend for the same
internal memory partition, the core wins and the DMA waits (56300 FM §10.3.2).
The partitions are 8K words ($0000, $2000, $4000, $6000, $8000). On the same
MKI, dense work at X:$3224 failed, while X:$6400 and X:$7b24 were clean. Core 0's
DMA lives in:
- ESAI TX X:$8000-$80ff and RX X:$8100-$833f (DMA2/3, armed at boot P:$3001d,
  payload A only);
- the host ping-pong X:$2400-$28ff and X:$4400-$48ff;
- the records at X:$000-$1cf.

Dense X work in the $8000 block, and later the $2000 block, slipped the
ColdFire-core 0 handoff into states that held until the next disturbance:
- the track's output left only, right only, silent or stereo;
- a muted track leaking into MAIN on about 29 % of frames, mostly every other
  frame;
- at worst the sequencer stuck on step 1-2 until a power cycle.

It depended on where in core 0's frame the work landed (T5 and T8 clean until
disturbed, T6 and T7 dirty from the start). Core 1 never showed it, and Y has no
DMA on either core. Moving the 216-word working set to X:$7b24, inside stock's
unreferenced X:$7a92-$7fff (the $6000 block of tables and FX state), made it
clean on every track and both cores, with two instances, through a 10-minute
soak.

Possibly affected:
- Analog BD's DSP voice keeps its tables at X:$2840-$30ff and its voice blocks
  at $3100-$31ff, in the $2000 block.
- Any plan to put base tables in X:$8d98-$8fff (`OCTATRACK_MORE_EFFECT_IDS.md`):
  that is ESAI's block on core 0. Prefer the $6000 block.

To check: run the module on T5-T8 with the track muted and listen to MAIN, or
record MAIN with SRC3 = MAIN; leaked frames are the muted audio. Sweeping a knob
through a heavy mode and back flipped the stuck states. The emulator models
neither contention nor interrupt latency, so neither shows there.

*The data cache and module memory (cached modules):* the pool is cached copy-back, so code written through the
cached alias sits dirty in the data cache until CPUSHL pushes each line. CPUSHL names a line by set and way, and this
cache has more sets than address bits 12:4 name: a push that walked `0x2000` bytes of sets "once for the whole cache"
left half of a 17 KB extent in the cache while memory still held the BSS zeros, and the first call into it hit an
illegal instruction (`ori.b`, beta finding 60). Push every line of a range by its own address. The crash record
reads the PC's bytes both cached and through the uncached alias so this is visible: equal bytes mean a wrong jump or
a stale instruction cache, zeros or other bytes uncached mean the push did not happen.

## Patching stock code

**A detour returns after the whole span it displaced, never into it.** The
map's writer detour at `0x400888c8` displaced `lea` (4 bytes) and `tstl` (2)
and jumped back to `0x400888cc`, the second half of its own `jmp`. SYNC TO
CARD then stopped on stock's exception screen (`VEC:04`, illegal
instruction, `ADDR:400888CC`) and USB went away until a power cycle, with the
project file half-written (`dsp3-R4`). The build now refuses any absolute
jump in the base's assembly that lands strictly inside a patched site.

**Audio LFO destination lea at `0x4000d042` needs pad_to=8 on hardware.**
Stock is `lea (0,a0,d4.l*2),a1` then `cmpi.w #0x7f00,d0` at `0x4000d046`.
A 4-byte lea-only detour that rejoins at `0x4000d046` reboots an MKII on
OS 1.40C. Match trig-prob: displace eight bytes, emit the `cmpi` in the
replacement, and rejoin at `0x4000d04a`. Observed 22 November 2026 on base
`6d23e888…` while USB-trying LFO PMTR draft stubs (MOP-16).

**Growing LFO PMTR past stock needs a base-owned destination table before
several extension modules can share a catalogue build.** Alone-sink drafts
that each poke the PMTR count and the shared lea collide in one remix.
The base now owns table `ot_lfo_pmtr_dest` (formatter `0x4003bf64`, count
`0x400d38a8`, encoder beq own/poke `0x4003923c` length 2: stock `6734` →
`4e71` nop, fall-through `0x4003923e`; dest lea jmp `0x4000d042` length 8 →
`mw_lfo_pmtr_dest`, rejoin `0x4000d04a`). **Upstream draft indexes differ
from the fork tip:** open `repeat98/modwerk` Base PRs remap
`ot_lfo_pmtr_dest` and `ev_audio_step` past `ot_midi_generators` to hook
index **63**, and those two drafts clash with each other — second land
rebases to **64** (see
[MOP-276/277](OCTATRACK_LFO_PMTR_EXTENSION.md#upstream-pr-body-paste-pack-and-index-63-clash-mop-276277)).
Fork tip keeps table index **31** / remapper **32**. FM Synth’s
frame-builder LFO3 mute (`po_lfo3b`): **live published**
`0.1.5-experimental` still sits at `0x4000d03e` pad 8 and overlaps the
lea — that is why upstream Base
[#2261](https://github.com/repeat98/modwerk/pull/2261) leaves dest lea
unclaimed ([MOP-279](OCTATRACK_LFO_PMTR_EXTENSION.md#fm-synth-polfo3b-lea-migrate-plan-mop-279);
leftover checklist
[MOP-292](OCTATRACK_LFO_PMTR_EXTENSION.md#fm-synth-lea-leftover-checklist-mop-292)
— stop for Jon authorize).
Fork tip source (MOP-39) already moved to `0x4000d03a` pad 8 (stock
`blt.s`+`movea.l`+depth; not `0x4000d03c` alone — that leaves `blt.s`
landing mid-jmp) and rejoins at the lea; owner-approved publish onto the
live lineage is still required before Base claims `0x4000d042`. MOP-34/43
proved alone SETUP PMTR=30 LCD PROB; MOP-68 Undo
MWMS of all nine lea-free contributors on twin `b20f20f1…` reached planned
indexes **30–38** with count `0x27` (alone still dial-max 30). MOP-69: with
PMTR equal to a contributed index and a moving LFO window, contributed
destination words still stayed zero under Undo — do not treat SETUP dial
proof as behavioural store proof; alone peers also mismatch dial 30 vs
planned record index so `mw_lfo_pmtr_resolve(30,…)` misses. MOP-121/122:
alone `swing-lfo` after_store non-NULL yet dial-max 30 (count = 30+N) never
reaches record **33** — tip diagnosis in
[swing-lfo dial-max mop122](../sdk/drafts/swing-lfo/evidence/dial-max-diagnosis-mop122-2026-11-24.md).
Same trap for alone `track-speed-lfo` dest **34** (MOP-67/69); queue #2
Keep-safe Undo prefers coexist MWMS —
[MOP-126 TSPD trial](OCTATRACK_LFO_PMTR_EXTENSION.md#queue-2-undo-trial-tspd-after-swing-peeks-mop-126).
Same for alone `slice-num` dest **32**; queue #3 prefers coexist —
[MOP-141 SLIC peeks](OCTATRACK_LFO_PMTR_EXTENSION.md#queue-3-slic-coexist-peeks-cheat-mop-141) →
[MOP-128 SLIC trial](OCTATRACK_LFO_PMTR_EXTENSION.md#queue-3-undo-trial-slic-after-tspd-tip-mop-128).
Same trap for alone `track-len` dest **35**; queue #4 Keep-safe Undo
prefers coexist MWMS — after SLIC
[MOP-142 handoff](OCTATRACK_LFO_PMTR_EXTENSION.md#post-slic-handoff-to-queue-4-tlen-mop-142) →
[MOP-129 TLEN trial](OCTATRACK_LFO_PMTR_EXTENSION.md#queue-4-undo-trial-tlen-after-slic-peeks-mop-129).
Alone `time-stretch` dest **38** is the same count miss (MOP-63/68); queue
#5 Keep-safe Undo prefers coexist MWMS — after TLEN
[MOP-146 handoff](OCTATRACK_LFO_PMTR_EXTENSION.md#post-tlen-handoff-to-queue-5-tstr-mop-146) →
[MOP-130 TSTR trial](OCTATRACK_LFO_PMTR_EXTENSION.md#queue-5-undo-trial-tstr-after-tlen-tip-mop-130).
Same for alone `seq-reset` dest **31** (MOP-63/68); queue #6 prefers
coexist MWMS — after TSTR
[MOP-149 handoff](OCTATRACK_LFO_PMTR_EXTENSION.md#post-tstr-handoff-to-queue-6-rst-mop-149) →
[MOP-131 RST trial](OCTATRACK_LFO_PMTR_EXTENSION.md#queue-6-undo-trial-rst-after-tstr-peeks-mop-131).
Same for alone `track-phase-offset` dest **36**; queue #7 Keep-safe Undo
prefers coexist MWMS — after RST
[MOP-144 handoff](OCTATRACK_LFO_PMTR_EXTENSION.md#post-rst-handoff-to-queue-7-phas-mop-144) →
[MOP-132 PHAS trial](OCTATRACK_LFO_PMTR_EXTENSION.md#queue-7-undo-trial-phas-after-rst-tip-mop-132).
Same for alone `seq-pos` dest **37**; queue #8 Keep-safe Undo prefers
coexist MWMS — after PHAS
[MOP-150 handoff](OCTATRACK_LFO_PMTR_EXTENSION.md#post-phas-handoff-to-queue-8-spos-mop-150) →
[MOP-133 SPOS trial](OCTATRACK_LFO_PMTR_EXTENSION.md#queue-8-undo-trial-spos-after-phas-tip-mop-133)
(claim [#130](https://github.com/jonathanwardle1992-beep/modwerk/pull/130) /
mop157; tip strengthen
[MOP-166](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-tip-strengthen-mop157-honesty-and-dual-install-mop-166)
— mop157 Detour-on-twin honesty; dual-install inventory+remapper
**Proven** mop167 / words frozen tip remapper mop169; qualification /
cycles tip paths
[MOP-168](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-qualification-stub-fill-path-mop-168) /
[MOP-176](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-qualification-stub-fill-recipe-mop-176) /
[MOP-170](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-coldfire-cycles-performance-plan-mop-170);
SETUP recipe
[MOP-171](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-setup-pmtr-monochrome-capturejson-plan-mop-171);
hardware SETUP label capture
[MOP-172](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-setup-pmtr-hardware-capture-mop-172);
hub sync after tip fan-out
[MOP-173](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-tip-fan-out-mop-173);
hub sync after SETUP capture
[MOP-174](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-setup-capture-mop-174);
FUNC+TRACK toast USB miss
[MOP-175](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-functrack-toast-usb-miss-mop-175);
TRACK-held toast re-probe miss
[MOP-185](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-functrack-toast-usb-reprobe-miss-mop-185);
toast alt source stall
[MOP-194](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-functrack-toast-alt-stall-mop-194);
toast tip wire (USB re-prove pending)
[MOP-195](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-toast-tip-wire-mop-195);
hub sync after toast miss + qual recipe
[MOP-177](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-toast-miss-and-qual-recipe-mop-177);
ColdFire cycles USB dig (static **752**)
[MOP-178](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-coldfire-cycles-usb-dig-mop-178);
measured/load dig
[MOP-179](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-coldfire-cycles-measured-load-stress-dig-mop-179);
≥60 s stress **REACHED** (no Part)
[MOP-181](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-coldfire-stress-reached-mop-181);
words-move **Proven**
[MOP-184](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dual-install-words-move-mop-184);
hub sync after cycles static
[MOP-180](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-cycles-static-mop-180);
hub sync after cycles measured
[MOP-182](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-cycles-measured-mop-182);
Play Modes Detours → `runtime.json` tip-wire
[MOP-183](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-play-modes-detours-runtime-mop-183);
qualification stub fill (cycles into example; object absent; pending owner)
[MOP-186](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-qualification-stub-fill-mop-186);
hub sync after toast re-probe miss + qual stub
[MOP-187](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-toast-reprobe-miss-and-qual-stub-mop-187);
Play Modes Detours → `runtime.json` tip land
[MOP-188](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-play-modes-detours-runtime-mop-188);
Play Modes 0.2.1 dual-install USB
[MOP-189](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-play-modes-021-dual-install-usb-mop-189);
hub sync after Play Modes tip + USB prove
[MOP-190](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-playmodes-prove-mop-190);
qualification owner fill (cycles + functional hardware in example; memory
null then)
[MOP-191](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-qualification-owner-fill-mop-191);
measured memory **372** sharedBytes
[MOP-192](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-qualification-memory-mop-192);
hub sync after memory measure
[MOP-193](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-memory-measure-mop-193);
toast USB Proven
[MOP-196](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-functrack-toast-usb-prove-mop-196);
`tests.qualification` place
[MOP-197](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-tests-qualification-place-mop-197);
hub sync after qualification place
[MOP-198](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-qualification-place-mop-198);
jump-colour USB Open
[MOP-199](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-jump-colour-usb-open-mop-199);
jump-colour tip dig (fixture stall)
[MOP-200](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-jump-colour-tip-dig-mop-200);
jump-colour USB fixture Open (`sp_len=0` → remapper follow)
[MOP-201](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-jump-colour-usb-fixture-open-mop-201);
`sp_len` `.data` default 16 tip
[MOP-202](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-sp-len-usb-init-tip-mop-202);
jump-colour USB re-prove Open (`sp_len=16` + toast bound; C≈D)
[MOP-203](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-jump-colour-usb-reprove-open-mop-203);
jump-colour stronger SAMPLE/PTCH fixture tip
[MOP-209](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-jump-colour-stronger-fixture-tip-mop-209);
jump-colour PTCH mute-isolation Open (S0≈S15)
[MOP-211](../sdk/octabam/modules/seq-pos/evidence/usb-jump-colour-open-mop211-2026-11-25.md);
jump-colour fixture dead-end tip (`shared-Flex-attr-lock`)
[MOP-216](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-jump-colour-fixture-deadend-tip-mop-216);
jump-colour fixture dead-end tip (`shared-Flex-attr-lock`)
[MOP-216](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-jump-colour-fixture-deadend-tip-mop-216);
jump-colour SLICE/STRT fixture tip (Open)
[MOP-223](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-jump-colour-slice-fixture-tip-mop-223);
hub honesty after jump dead-end (toast/`sp_len` Proven; jump-colour Open)
[MOP-224](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-jump-deadend-mop-224);
jump-colour SLICE/STRT mute-isolation Open (S0≈S15; protocol consumed)
[MOP-219](../sdk/octabam/modules/seq-pos/evidence/usb-jump-colour-open-mop219-2026-11-25.md);
hub honesty after SLICE/STRT consumed (no next USB lever; decision unblock)
[MOP-227](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-slice-consumed-mop-227);
hub honesty after MT resume (park vs Jon decision; catalog SHUT)
[MOP-242](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-mt-resume-mop-242);
hub honesty after jump-colour owner waive (Unproven/waived; Keep/qual/pin still SHUT)
[MOP-243](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-jump-colour-waive-mop-243);
Keep of Seq Pos publish tip (Accept+reboot PASS mop245/247)
[MOP-244](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-keep-publish-tip-mop-244);
tip closeout honesty (pending-USB limitation fixed)
[MOP-241](../sdk/octabam/modules/seq-pos/evidence/publish-closeout-honesty-mop241-2026-11-25.md);
catalog **PINNED** (MOP-248 Jon auth; cite Keep mop245/247 + jump-colour
Unproven/waived mop243 + qual place mop197) —
[`catalog-pin-mop248-2026-11-25.md`](../sdk/octabam/modules/seq-pos/evidence/catalog-pin-mop248-2026-11-25.md).
Jump-colour remains **Unproven/waived** — do not invent Proven).
Address-mode playhead dens A/B **Open** then **parked** as a **0.1.x
firmware gap**
[MOP-260](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-playhead-remapper-firmware-gap-mop-260)
after
[MOP-258](../sdk/octabam/modules/seq-pos/evidence/usb-playhead-ab-open-mop258-2026-11-26.md)
/
[MOP-259](../sdk/octabam/modules/seq-pos/evidence/usb-playhead-sparse-trig1-open-mop259-2026-11-26.md)
(toast/step-map observed; dens null; stock PLAYHEAD marches; tip remapper
does **not** own audible/LED playhead; no dens re-dig; full
ratchet/reverse blocked until firmware LED/playhead remap under address
mode; catalog already PINNED — honesty only). Call-site dig
[MOP-261](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-playhead-led-firmware-dig-mop-261)
pins UI/LED hook `0x4009b2b0` (Play Modes `pm_step_getter`);
[MOP-262](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-ev-ui-step-impl-mop-262)
lands base `ev_ui_step` (PM 40 → SPOS 50 via `sp_map`; reject PLAYHEAD
write-back); [MOP-265](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-led-stick-tip-dig-mop-265)
remaps master `-1` via `CUR_TRACK`; [MOP-266](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-panel-led--getter-peeks-mop-266)
Keep-safe Undo — toast PASS, panel/getter stick **Open** (`0x800065b5`
not a stick metric); [MOP-267](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-panel-led-surface-tip-mop-267)
latches remapped UI step into `sp_ui_shown` (USB-readable module DRAM;
master `-1` via live `0x80000000`);
[MOP-268](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-sp_ui_shown-keep-safe-peeks-mop-268)
Keep-safe Undo — `sp_ui_shown[0]` stick 0 then 15 **PASS** (resolve
`wordsPtr-0x28`; sample STOPPED so `sp_map` PLAYHEAD length-learn does not
grow `sp_len`);
[MOP-269](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-ab-reopen-mop-269)
dens reopen Open/null (5.5/s A=B=C) with latch reconfirmed;
[MOP-270](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-ab-fixture-tip-mop-270)
tip dens fixture — mop258/269 both-ends-loud cannot separate dens B vs C;
asymmetric silent-end recipe;
[MOP-271](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-asymmetric-fixture-usb-open-mop-271)
Keep-safe Undo dens Open/null (0/0/0) after empty-end ok; latch-only
stamped; dens playhead not Proven;
[MOP-281](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-refixture-tip-mop-281)
tip dens re-fixture — mop271 class B total silence / false empty-end
(densS0=0); latch-only stands; audible-body asymmetric next; no dens
PASS invent;
[MOP-282](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-audible-body-usb-open-mop-282)
Keep-safe Undo audible-body dens — hard-gate FAIL; densA/B/C null
(skipped); `sp_ui_shown` stick PASS; dens not Proven; ASK JON PC;
[MOP-283](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-loud-proof-tip-mop-283)
tip dens loud-proof → sparsify — mop269-class Flex peak gate before
clear; latch-only stands; dens not Proven; ASK JON if loud-proof fails;
[MOP-284](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-latch-only-mop-284)
tip publishability hub — mop260 dens-park/ratchet-block superseded for
tip digs; latch-only peer tip digs; dens optional under loud-proof;
LED/PLAYHEAD gap stands; no dens/ratchet Proven invent;
[MOP-285](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-loud-proof-undo-protocol-mop-285)
tip dens loud-proof Keep-safe Undo protocol — consumes mop283; ASK JON
PC/sample; dens not Proven; no Accept;
[MOP-286](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-peer-ratchet-undo-protocol-mop-286)
tip peer ratchet Keep-safe Undo protocol under latch-only — consumes
mop278; dens not required; ratchet not Proven; ASK JON PC; no Accept;
[MOP-287](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-usb-resume-order-tip-mop-287)
tip USB resume order — prefer ratchet mop286 first; dens mop285 optional
second; ASK JON PC/sample; no dens/ratchet Proven invent; no Accept;
[MOP-294](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-usb-resume-mop287-ratchet-then-dens-mop-294)
Keep-safe USB resume on unit — ratchet overall Open (stage/ratchet PASS;
reverse Open; TEMPO isolation Open at dial-max 37; TSPD isolation PASS);
dens optional Open (hard-gate FAIL; dens null/null/null; latch PASS);
Undo `[]`; ASK JON PC + sample; no Accept / Proven invent;
[MOP-302](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dial-39-same-set-closeout-usb-open-mop-302)
Keep-safe dial-39 same-set closeout — stage/ratchet/isolation PASS;
reverse A Open this dig; overall Open; dens parked; Undo `[]`; ASK JON
PC; no Accept / Proven invent;
[MOP-303](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-sample-mixer-recipe-tip-mop-303)
tip dens sample/mixer recipe after mop302 dens park + mop294 loud-proof
FAIL — ASK JON Flex + audible sample + mixer/MAIN peak ≥ ~0.01 before
mop285 dens Undo; dens stays parked; latch-only stands; no USB/Accept /
dens Proven invent;
[MOP-306](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-loud-proof-usb-open-mop-306)
Keep-safe dens loud-proof with Jon samples — Flex peak FAIL (noise on 4
candidates); dens null; latch PASS; capture not dead; Undo `[]`; ASK JON
sample/mixer + PC; no Accept / dens PASS invent;
[MOP-307](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-usb-capture-mute-main-routing-tip-mop-307)
tip dens USB capture / mute / MAIN routing after mop306 FAIL — SRC/AMP
panel insufficient alone; ASK JON mute + MAIN/AB/LEVEL + host bus map so
peak ≥ ~0.01 before mop285; dens stays parked; no USB/Accept / dens
Proven invent;
[MOP-309](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-unmute-main-routing-recipe-tip-mop-309)
tip dens unmute / MAIN routing recipe after mop307 — ordered unmute
(pad≠AMP VOL, solo, scene/AB, LEVEL, MAIN/CUE, host bus) then peak ≥
~0.01 before mop285; dens stays parked; no USB/Accept / dens Proven
invent;
[MOP-308](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-latch--dial-39-rising-ratchet-reconfirm-usb-mop-308)
Keep-safe non-dens latch + dial-39 rising ratchet reconfirm — stage
PASS; rising ratchet PASS (highUnique 18); reverse/iso skipped; dens
parked; overall Proven No; Undo `[]`; ASK JON PC; no Accept / Proven
invent;
[MOP-310](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-publishability-gates-after-mop309-unmute--mop308-latch-usb-mop-310)
tip publishability/latch hub after mop309 unmute + mop308 latch USB —
dens parked until unmute peak ≥ ~0.01; latch/ratchet PASS reconfirm;
reverse still Open; overall Open (not Proven); tip-named next dens USB
only after ASK JON unmute (then mop285); no USB/Accept / Proven invent;
[MOP-313](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-twin-live-main-unmute-loud-proof-usb-open-mop-313)
Keep-safe dens twin-first + Jon live-twin MAIN unmute — peak FAIL
(~8.3e-7) after hear-T1; dens null; latch PASS; Undo `[]`; ASK JON PC;
no Accept / dens PASS invent;
[MOP-314](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-dens-host-usb-capture-path-tip-mop-314)
tip dens host USB capture path after mop313 FAIL — ear MAIN ≠ dens
pairs (MAIN=0/1 T1=2/3 HOT=12/13); ASK JON multichannel/WASAPI/map so
peak ≥ ~0.01 before mop285; dens stays parked; no USB/Accept / dens
Proven invent;
[MOP-288](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-catalog-gate-honesty-mop-288)
tip catalog-gate honesty — dens optional; latch-only ratchet tip digs;
LED gap stands; catalog PINNED; no Proven invent;
[MOP-275](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-peer-lfo-ratchet-tip-gates-mop-275)
peer LFO ratchet tip-gate matrix — latch PASS done; latch-only stamped
(mop271); tip dig unblocked via latch-only; stock PLAYHEAD march
expected; no dens/ratchet Proven invent;
[MOP-278](OCTATRACK_LFO_PMTR_EXTENSION.md#spos-peer-tempo-tspd--spos-ratchet-tip-dig-mop-278)
peer TEMPO/TSPD → SPOS ratchet/reverse tip dig under latch-only —
ownership split landed; dens playhead still not Proven; ratchet USB
deferred; no dens/ratchet Proven invent;
[MOP-280](OCTATRACK_LFO_PMTR_EXTENSION.md#play-modes-published-standalone-mwrm-follow-up-tip-dig-mop-280)
Play Modes published standalone `.mwrm` follow-up after #2271 —
machine-ports tip/USB coexist; published 0.1.1 still Detours
(`lagsBehind`); owner-approved `runtime.json` + recipe rebuild Open; no
USB/Accept/upstream merge;
[MOP-290](OCTATRACK_LFO_PMTR_EXTENSION.md#play-modes-published-mwrm-leftover-checklist-mop-290)
published `.mwrm` leftover checklist (authorize → recipe → drop
`lagsBehind`) — stop for Jon; no USB/Accept/Proven invent.
Alone `trig-prob` dest **30** matches alone dial-max **30**, so queue #9
may run alone (histogram + stuck-sample + WAV; coexist dial only if peers
needed) — after SPOS
[MOP-151 handoff](OCTATRACK_LFO_PMTR_EXTENSION.md#post-spos-handoff-to-queue-9-prob-mop-151) →
[MOP-134 PROB trial](OCTATRACK_LFO_PMTR_EXTENSION.md#queue-9-undo-trial-prob-after-spos-tip-mop-134)
(**MOP-143** stick-abort honesty from mop91/mop98; Keep-safe Undo + ASK JON
PC; no invented audible claims). Historical: USB dig
[MOP-160](OCTATRACK_LFO_PMTR_EXTENSION.md#queue-9-prob-undo-ran-mop-160)
dead-end; current tip honesty
[MOP-291](OCTATRACK_LFO_PMTR_EXTENSION.md#trig-prob-catalog-gate-honesty-mop-291)
— catalog **SHUT** still current; tip audible digs exhausted; ASK JON;
no force-list.
MOP-70: dest
resolve must reload frame-builder MACSR (`0x20`) and ACC1/ACC2 clamp
constants after any C call; take track from a4 (LFO state at `0x80004858`),
not a5−voice; claim store `0x4000d07a` length 6 → `mw_lfo_pmtr_store` and
replay the budget `subq.l #1,4(sp)`; restore bipolar centre `0x4000` into
contributed words each hit (stock param pages keep the unmodulated base;
contribute BSS does not, so in-place MAC rails without it). MOP-71: peers
must not claim store `0x4000d07a`; publish via contribute ABI 2
`after_store(word)` that `mw_lfo_pmtr_store` calls when `a1` matches the
resolved contrib words (swing → `tr+0x52`, track-speed → `tr+0x51` proven
under Keep-safe Undo).
(`--resident-on-demand` already widens `--dev` MEM through `0x46000000` for
pool peeks.) Do not claim function entry `0x40038e04` for the encoder fix,
and do not jmp to `0x40039240` (skips `move.l d5,-(sp)`). Do not invent
other addresses.
Drafts stay under `sdk/drafts/` until catalog/`modules:compat` and the other
publication gates are met. Honest catalog-eligibility (MOP-113 / MOP-152 /
MOP-155 / MOP-156 / MOP-158 / MOP-161 / MOP-162 / **MOP-173** / **MOP-226** /
**MOP-250**):
SWING / TSPD / SLIC / TLEN / TSTR / RST / PHAS / SPOS Keep-safe Undo
**audibleProven** (8/9 after #130 / #131); #9 PROB USB ran (mop160 / #132)
— toast LCD OK, T1 words stuck `4000`, WAV peaks null → **audibleProven
false** (**not** 9/9); **TEMPO** (index 39, outside the nine) has USB smoke
PASS + static cycles **624** + qual hooks + audible/Keep protocol tips —
**audibleProven** on Keep-safe Undo ([mop252](../sdk/octabam/modules/tempo-lfo/evidence/usb-audible-mop252-2026-11-25.md)
onset Δ +764), Keep Accept inventory **PASS**
([mop253](../sdk/octabam/modules/tempo-lfo/evidence/usb-hw-mop253-keep-2026-11-25.md)),
reboot persistence **PASS**
([mop254](../sdk/octabam/modules/tempo-lfo/evidence/usb-hw-mop254-reboot-2026-11-25.md)),
measured **624** ([mop255](../sdk/octabam/modules/tempo-lfo/evidence/otemu-cycles-mop255-2026-11-25.md)),
and first catalog release **PINNED**
([mop257](../sdk/octabam/modules/tempo-lfo/evidence/catalog-pin-mop257-2026-11-25.md))
with `tests.qualification` placed under Jon owner review (G); mop256
catalog-gate **SHUT** stamp is historical
([mop289](../sdk/octabam/modules/tempo-lfo/evidence/catalog-gate-honesty-mop289-2026-11-26.md)).
Never use `device lifecycle` accident paths; coexist dial-max for dest
31–39, Keep-safe Undo + power-cycle, and Screen Off `UP+NO` soft under
empty twin inventory still apply. See
[Catalog gate checklist (MOP-113)](OCTATRACK_LFO_PMTR_EXTENSION.md#catalog-gate-checklist-mop-113)
and
[Tempo LFO audible and Keep tip (MOP-250)](OCTATRACK_LFO_PMTR_EXTENSION.md#tempo-lfo-audible-and-keep-tip-mop-250).
PERSONALIZE row growth has the same class of problem for Mute Modes vs Play
Start: [OCTATRACK_PERSONALIZE_TABLE.md](OCTATRACK_PERSONALIZE_TABLE.md).

**TRACK TRIG EDIT extra rows must keep a four-row window and one MIDI
side.** Adding a row (Micro Timing's MICRO T under TRIGS) needs matching
label and grid limits so REC.TRG still scrolls inside the border; listing
both counts at five left REC.TRG outside it on early private cards. LEVEL
must write only the side the MIDI button selects (audio or MIDI), and the
lane cursor must sit on the centre mark when the value is on grid. Reported
from private MICRO T card iterations (pass on MICRO T9,
`be88f199…`). USB Undo of the `sdk/octabam/modules/micro-timing` private package
`53a3e55d…` (MOP-25) showed mid-trial MICRO T / `MT1:ON GRID` on a twin;
LEVEL ±offset PASS (MOP-207); MIDI Shape A LEVEL− PASS (MOP-210); Shape B
MIDI LEVEL+ PASS (MOP-215); audio stock MICRO TIMING open PASS (MOP-220);
`cycles.static` **12720** (MOP-214); MIDI stock open + field 0 vs 2 **PASS**
(MOP-222; tip
[`protocol-mop221-midi-stock-usb-2026-11-25.md`](../sdk/octabam/modules/micro-timing/evidence/protocol-mop221-midi-stock-usb-2026-11-25.md)
— MIDI home must not already be MIDI NOTE; GRID RECORDING + hold written
TRIG + LEFT=`0x34`/RIGHT=`0x21`; bare hold is SRC FLEX / MIDI NOTE; LEFT
without REC opens ARR). Keep Accept + reboot persistence **PASS** (MOP-230;
[`usb-hw-mop230-keep-2026-11-25.md`](../sdk/octabam/modules/micro-timing/evidence/usb-hw-mop230-keep-2026-11-25.md);
[`keep-publish-gate-mop228-2026-11-25.md`](../sdk/octabam/modules/micro-timing/evidence/keep-publish-gate-mop228-2026-11-25.md)
— never Accept during Keep-safe Undo AFK; mop230 Accept was one-shot Jon
auth). Measured **12688** + load/stress **PASS** (MOP-234;
[`otemu-cycles-mop234-2026-11-25.md`](../sdk/octabam/modules/micro-timing/evidence/otemu-cycles-mop234-2026-11-25.md)).
`tests.qualification` **placed** (MOP-237 Jon owner-review G;
[`qualification-place-mop237-2026-11-25.md`](../sdk/octabam/modules/micro-timing/evidence/qualification-place-mop237-2026-11-25.md)).
Catalog **PINNED** (MOP-238 Jon auth; cite Keep mop230 + measured mop234 + qual place mop237) —
[`catalog-pin-mop238-2026-11-25.md`](../sdk/octabam/modules/micro-timing/evidence/catalog-pin-mop238-2026-11-25.md);
published USB `.mwrm` (MOP-240);
tip closeout honesty after #207/#208 (MOP-241) —
[`publish-closeout-honesty-mop241-2026-11-25.md`](../sdk/octabam/modules/micro-timing/evidence/publish-closeout-honesty-mop241-2026-11-25.md);
prior shut stamps
[`qualification-gate-mop235-2026-11-25.md`](../sdk/octabam/modules/micro-timing/evidence/qualification-gate-mop235-2026-11-25.md)
/
[`measured-qual-publish-gate-mop232-2026-11-25.md`](../sdk/octabam/modules/micro-timing/evidence/measured-qual-publish-gate-mop232-2026-11-25.md)
/
[`catalog-gate-mop225-2026-11-25.md`](../sdk/octabam/modules/micro-timing/evidence/catalog-gate-mop225-2026-11-25.md).

**`--accept` on an empty `--dev` twin can rewrite the card module set.**
Observed 23 November 2026 (MOP-20): after twin Accept / Accept-remove cycles
with an empty twin inventory, production later showed inventory `[]` (Kept
Mute Modes / Screen Off gone until re-Kept). Prefer Undo-only load proofs on
twins when the card set must be preserved; restore Keep separately on
production when needed. Live-panel Accept on a twin is only safe when the
card impact is understood or the Keep set is reinventoried first.

**A RAM `--dev` twin with empty (or Screen-Off-free) inventory softens
Screen Off `UP+NO` until Keep returns.** Observed 24 November 2026
(MOP-76 / MOP-116 lineage): on twin `5dc7059c…` with inventory TRIG PROB
only, USB `UP+NO` left the LCD lit; after a **physical** power-cycle to
Keep `eb667962…` (inventory **24**, Screen Off `66166c56` beside Mute
Modes `73bab3b1`), the physical chord worked again. Mute Modes does not
claim `key:UP+NO`, and Screen Off's blank flag is RAM-only by design
(forgotten at power-on while the module stays Kept) — soft means the
hooks/module are absent from the live twin inventory, not a Keep-resident
clash. Before calling Screen Off soft after a reboot, confirm Identify
base is Keep and inventory still names `screen-off`; do not diagnose Keep
soft while a twin digest is still in RAM.

**Keep tip24 carries Mute Modes + Screen Off; empty `--dev` twins make both
soft until power-cycle.** Observed across MOP-21 Keep restore and later
twin sessions (MOP-118): healthy Keep `eb667962…` inventory **24** names
Mute Modes `73bab3b1` and Screen Off `66166c56` together. A fresh RAM
`--dev` twin boots with **empty** live inventory, so Mute Modes mute
behaviour and the Screen Off chord are both absent (soft) until Jon
power-cycles back to Keep — tip24 restores **only** after that physical
PC, same path as the MOP-76 Screen Off trap.

**A `--dev` twin built before `ev_audio_step` still shows stock `lea` at
`0x400a2d6a` and refuses tip-matched subscribe packages as malformed
(refusal 1).** Observed MOP-167 (24 November 2026): mop71 twin
`5dc7059c…` remapper bytes `41f9800064d0…` (stock); tip-matched Play Modes /
SPOS `.mwrm` verify-rejected. Rebuild a tip-matched `--dev` twin that
exports `modwerk_site_400a2d6a` (e.g. `775d9322…`) before dual-install
subscribe peeks. Detour packages can still load on the old twin — that is
**not** tip-matched remapper proof (mop157 honesty / MOP-166).

**Tip-matched remapper twin refuses Detour SPOS packages (refusal 9) and
tip-subscribe dual can fire `after_store` while `sp_pos_w` stays `0x4000`.**
Observed MOP-169 (24 November 2026) on twin `775d9322…`: mop157 Detour
620 B verify-rejected (owned remapper site); tip dual remapper
`4ef940ac7942`, PMTR **37**, enArmed, afterStore Δ **7543**, words unique=1
at `0x4000`. Do not treat mop157 Detour words-move as tip-matched remapper
proof; same twin cannot A/B the two paths.

**Keep-safe twin leave (MOP-76 / MOP-116 / MOP-118).** After any RAM
`--dev` twin session: **Undo → inventory `[]`**, leave the unit on that
empty twin, then **ASK JON power-cycle** before the next twin **or**
before judging Keep soft. **Never** Accept / lifecycle / `device
lifecycle` during Keep-safe work (MOP-20 emptied Keep via `--accept` on
an empty twin; accidental Accept also MOP-67 / MOP-74). Do **not** invent
audible claims, force-list `sdk/catalog.json`, or treat this note as USB
authorization. Hub after Jon PC: coexist dial-max for dest **31–38**
(alone dial-max stays **30** —
[MOP-122](OCTATRACK_LFO_PMTR_EXTENSION.md#alone-dial-max-30-vs-dest-33-mop-122);
[ordered queue / MOP-161](OCTATRACK_LFO_PMTR_EXTENSION.md#ordered-remaining-audible-levers)
canonicalizes [MOP-159](OCTATRACK_LFO_PMTR_EXTENSION.md#final-prob-undo-tip-ready-mop-159) /
[MOP-158](OCTATRACK_LFO_PMTR_EXTENSION.md#ordered-remaining-audible-levers)
eight-proven))
and **next USB = #9 PROB**
([MOP-159](OCTATRACK_LFO_PMTR_EXTENSION.md#final-prob-undo-tip-ready-mop-159) /
[MOP-151 handoff](OCTATRACK_LFO_PMTR_EXTENSION.md#post-spos-handoff-to-queue-9-prob-mop-151) →
[MOP-134](OCTATRACK_LFO_PMTR_EXTENSION.md#queue-9-undo-trial-prob-after-spos-tip-mop-134),
**MOP-143** stuck-sample abort honesty; alone dest **30** OK; tip-ready
only — no invented audible). #1–#8
**SWING / TSPD / SLIC / TLEN / TSTR / RST / PHAS / SPOS** already
**audibleProven**
([#97](https://github.com/jonathanwardle1992-beep/modwerk/pull/97) /
[#101](https://github.com/jonathanwardle1992-beep/modwerk/pull/101) /
[#114](https://github.com/jonathanwardle1992-beep/modwerk/pull/114) /
[#116](https://github.com/jonathanwardle1992-beep/modwerk/pull/116) /
[#119](https://github.com/jonathanwardle1992-beep/modwerk/pull/119) /
[#123](https://github.com/jonathanwardle1992-beep/modwerk/pull/123) /
[#126](https://github.com/jonathanwardle1992-beep/modwerk/pull/126) /
[#130](https://github.com/jonathanwardle1992-beep/modwerk/pull/130)); catalog
still **SHUT**. Operator /
resume / peeks:
[Screen Off soft after RAM twins (MOP-116)](OCTATRACK_LFO_PMTR_EXTENSION.md#screen-off-soft-after-ram-twins-mop-76),
[MOP-118 tip24 inventory](OCTATRACK_LFO_PMTR_EXTENSION.md#tip24-inventory-mop-118),
[MOP-114 resume](OCTATRACK_LFO_PMTR_EXTENSION.md#keep-safe-twin-resume-after-power-cycle-mop-114),
[MOP-117 peeks](OCTATRACK_LFO_PMTR_EXTENSION.md#keep-safe-undo-peeks-sheet-mop-117),
[MOP-141 SLIC coexist peeks](OCTATRACK_LFO_PMTR_EXTENSION.md#queue-3-slic-coexist-peeks-cheat-mop-141).

**MWMS whole-set baseline is the MWS1 journal digest, not the base hash.**
On an empty `--dev` twin, `status` / Identify may show `active` equal to the
base identity, but `encodeModuleSet` baseline must be
`transport.setIdentity()` (empty MWS1 digest, e.g. `87f28e38…`). Using the
base hash as baseline → verify `rejected`. Observed 24 November 2026
(MOP-68) before a nine-package LFO coexist Undo that then reached SETUP
PMTR 30–38 with count `0x27`.

**Stock can branch into the middle of a span a detour displaced.** That
build check covers the base's own jumps, not stock's. A scale quantizer's
eight-byte detour at `0x400449b8` displaced a stack push that a second
stock path (MIDI TRACK > CHROMATIC) enters directly at `0x400449be`. Audio
CHROMATIC worked through the detour; the MIDI path skipped the push, the
formatter popped four bytes too many and returned into the LCD surface
(`VEC:04` at `0x400bf10a`). Reported from a tester's MKII, 15 October 2026,
and reproduced on the ColdFire emulator. Before taking a span, look for
stock branches to every instruction after its first; shorten the detour
and keep a shared target stock (Quantizer 0.1.3, its TESTING.md).

**One copy of the arena base literal is not the arena.** The sample arena's
stock base address is the operand of 23 instructions. 22 of them are the
arena. The 23rd, at `0x400254f8`, ends PURGE SAMPLES' walk over the 16
sample banks, and holds the same value only because the banks end where the
arena starts. Moved with the base, the walk runs past the banks, reads off
the end of RAM and the unit freezes on PURGE SAMPLES. Reported from a
tester's MKII, 16 October 2026, and reproduced on the ColdFire emulator.
Anything that moves the arena base leaves that operand (`0x400254fa`)
stock. Elekloader's core-ot does from 0.3.1; check every other list of
arena writes, such as `src/engine/assets/platform-writes.json` and
`sdk/octabam/tools/remix/arena.py`, the same way.

**`movem.l …,(%sp)` writes over the caller's frame.** `(%sp)` is plain
indirect (mode 2): it stores at sp and leaves sp where it was, so a
register save without a reserved frame overwrites the return address and
whatever lies above it, and the restore reads it back. The ColdFire has no
predecrement `movem`, so reserve first: `lea -N(%sp),%sp`, `movem.l
…,(%sp)`, and the reverse on the way out, as `hooks.s` and `rom_gate.s` do.
GCC's own output always reserves; hand-written saves are the risk. Reported
from a USB module's control-transfer handler, 19 October 2026.

**Immediate-to-indexed memory is not a ColdFire form.**
`move.b #1,(%a0,%d0.l)` assembles on classic 68k but
`m68k-*-as -mcpu=54455` rejects it (`operands mismatch`). Load the
immediate into a data register first (`moveq #1,%d1` then
`move.b %d1,(%a0,%d0.l)`). Register-to-indexed and post-increment
immediate stores remain fine. Caught on tip `swing-lfo` /
`track-speed-lfo` `unit.s` (MOP-65), 23 November 2026.

**Archive `unit.full.s` peers need the same ColdFire ISA subset as
linked `unit.s`.** Classic `dbra`, predecrement/postincrement `movem`,
`lsr.w` / `addi.b`, and An displacements outside ±32K all fail
`-mcpu=54455`. Use `subq.l`/`bpl`, `lea -N(%sp)` + `movem …,(%sp)`,
`lsr.l` / `addi.l`, and `adda.l #off` for large pattern offsets
(`PAT_LENGTH` / `PAT_SCALE_MODE` at `+0x8e53`/`+0x8e55`). Preserve a
live scratch register when replacing immediate-to-indexed (do not
clobber an encoder delta still needed for the next add). MOP-82 ported
`seq-pos`, `track-phase-offset`, `slice-num`, `track-len`, and
`time-stretch` archives; linked production units were already green
(MOP-65/66).

**A non-zero popup pointer does not mean FX SETUP is open.** `0x460d175c`
points at a popup object shared by MIXER, TEMPO and other dialogs. Check its
open flag and SETUP's geometry before calling the FX window's draw. A
lock-byte or memory check can pass while the screen stays stale: stock's
trig-down redraws the main page only, and that redraw does not repaint the
SETUP popup, so refresh the FX window yourself after an edit. Reported 16
October 2026; verify page edits on the decoded LCD, not in memory alone.

**Base seams must leave catalogue modules' sites alone.** The runtime loader
patches only over the exact stock bytes a package expects, so a base site on
a module's site refuses that module on the base. The project map once took
PLAY MODES' three project-file seams; it now sits beside them and SCALE
QUANTIZER's, and the build fails when a base site meets the stock bytes any
catalogue module patches or keeps (`catalogue_overlaps`).

**GCC 16.2 at -O2 can store one byte late.** Its late-combine pass turned
the controller board's byte copy into `move.b (%a0)+,(0,%a0,%d0.l)`. The
ColdFire computes the destination from the register it has just
incremented, so the whole COMPRESSOR descriptor landed one byte high. The
FX1 SETUP page then saw the wrong slots enabled and jumped through an odd
widget pointer: vector 3 (address error) at `0x40037c2a`, on a dev twin
built from base 9d5aa74d. Host builds never show it. The base now compiles
with `-fno-late-combine-instructions`. `sdk/runtime/m68k_codegen.py`
refuses any C object, in the base and elemod builds, where an instruction
steps an address register in its source and reuses it in its destination.

**Stock copies a table entry; restoring the table is not enough.** A track
bind (`0x4000bff0`, in the frame builder, on a trig that asks for it) copies
its machine type's renderer (`0x400d6434[type]`) into the track's
next-renderer slot (`0x400d61f0`); every frame copies that into the
current-renderer slot (`0x400d61d0`) and calls both (`0x4000d43c`). Start
routines are called from their table (`0x400d6454[type]`) and never copied. A machine package patches the type table, so
after it played, removing it put the table back but left the slots on its
freed code: the unit kept running the removed module until the next install
was copied over it, then crashed (vector 4 in pool code, beta run 2,
finding 30, twin `025b3559`). The loader now calls
`modwerk_machine_site_restored` whenever a site goes back to stock, and the
Octatrack runtime puts slots that hold the removed entry back to the stock
one. Any new site whose stock data is copied elsewhere needs the same
follow-up; fill freed memory with illegal instructions on a dev twin to see
such a leftover call at once instead of on a later install.

**The boot validates the bank before any module is back.** At power-up and
RAM boot stock restores the current bank from its battery-backed Part copies
(`0x40025770`) and runs the Part validator on each first; the saved module set
reinstalls modules only about 3 s later. One value the validator has to fix
refuses the whole restore: the bank is never copied in or applied, every Part
reads STATIC with stock defaults, no track is ever bound (renderer slots stay
`0x400047f0`) and the unit is silent, while the fix is already written into
the battery copy. A module whose Part bytes stock would reject must be kept
from the validator by the base itself, before the module is installed (beta
finding 24: Analog BD; reproduced on `ot_emu` with `--cs1-in --no-post`, twin
`43fe3fc4`). That includes a module that gives a stock effect's slots new
meanings: Sidechain Compressor's KEY, KFLT and KGN in COMPRESSOR's page-2 slots
8-11 wiped testers' current banks at every power-on (finding 47; a RAM boot of
the owner's MKII twin of `a1471aeb` did the same). The restore also runs a
pattern validator (`0x4009a670`, not hooked) on all 16 patterns, so pattern
bytes a module writes need the same care. To test a module for this, set it up
in a scratch project's current bank and RAM-boot: the restore and both
validators run as at power-up. A refused restore has already written its fixes
into the battery copy, so the next boot restores the bank with those values
changed (Sidechain's KFLT 64 became 1). To recover a bank lost this way, do not
save or edit: power-cycle once more, or PROJECT > RELOAD the last save from the
card.

**Stock redraws a page only on its own events.** A module that patches how stock
draws a page shows only at the next key that redraws it. On the Output Matrix
author's MKII (20 October 2026, RAM-booted `b5fae2ae` and `3e3e3de1`), installing
Output Matrix over USB with OUT CFG on MATRIX left the LEV box with stock's LEV
label and split bars until CUE was pressed (audio was right). After a power cycle
on flashed `3e3e3de1` (16 October) the restored set looked the same. A RAM-boot
restore did not reproduce it on either base: the screen redrew as the module
loaded and the MODULES LOADED dialog appeared. The track screen's drawer is
`0x4004d948(-1)`. CUE's handler (`0x4004e978`) does nothing more, and the drawer
marks the display for the UI loop's flush (`0x46c7c72c`). It writes the screen's
plane and globals, so call it only from the UI task (`ev_tick`, key and encoder
handlers), never from the engine task that installs or from an interrupt. The
base calls it on the UI tick once the live modules change (`runtime.c`). On the
same MKII the fix base `2f575d3e` showed Output Matrix's own label right after the
install. That build was made before a rebase onto newer main code; the same
`runtime.c` is now in base `6650236a`. After a RAM-boot restore `2f575d3e` showed MNL with a solid bar that CUE left
unchanged. A PROJECT menu stayed intact through an install and a removal. Flashed
`6650236a` (same MKII, 20 October 2026): an install, the first boot's restore and a
power cycle with six modules kept each left MNL with a solid bar, no key pressed.

**A RAM boot can come back without USB.** On 19 October 2026 one RAM boot of a
dev twin (`82b9bef4`) ran for over 15 minutes (its log has loads) but never
enumerated on the Mac: no Elektron device at all, not a dead bridge handle.
Only a power cycle brought USB back. The same image had RAM-booted cleanly
before and did again after.

## ColdFire and DSP load

Measured with `stats` on the owner's MKII, dev twin `82b9bef4`, 19 October
2026, in a scratch project (trigs on T1-T5). The ColdFire figure moves by
several points with the page on screen, so compare only readings taken on the
same page.

- **Bare base:** about 42-47 % CPU, nothing installed. No stock-OS reference
  has been measured on this unit yet.
- **ColdFire cost of an installed module**, from removing modules one at a time
  with nothing in use:
  - FM Synth: about 8 points while installed, even when no track uses it, and
    about 5 more while a track plays it.
  - Repitch: about 2 points.
  - BBD, Tape Echo, TapeHead, E-Verb, Mini Verb: 0.5 points or less each.
  - Air Chorus: within noise.
- **DSP cost of a module effect** is on its core: BBD picked on T6 took core
  T5-8 from about 44 % to 54 %, with no ColdFire change.
- **DSP FULL:** with FM Synth on T1 and Mini Verb, E-Verb and Tape Echo on
  T2/T3/T5, TapeHead on T4 and Air Chorus on T8 were refused.
- **Testers' layout** (FM Synth plus four module effects, a tester's
  "sluggish knobs" report): about 65 % CPU stopped, about 73 % playing. The
  unit's own log shows a 100 % peak in every five-minute window, as testers'
  logs do even on the bare base.

**The base's own CPU cost, measured** (owner's MKII, 20 October 2026, development twins with the profile below;
stopped, nothing installed, no page of ours open): the tick hooks 843 µs a tick (5.1 % of the CPU), the draw hooks
28 µs a composition (0.2 %), `dl_frame` 1.1 µs a frame (0.3 %), `mw_ui_tick` 18 µs (0.1 %): about 5.7 % in all. Of
the tick, `modwerk_fxmap_generation` took 410-446 µs on its own: the fx map's 3 KB checksum in battery RAM, every
tick (fixed: 8 µs, the whole sum once in 60 calls). With that and the Part-union scan every fourth tick, the tick
hooks cost 311 µs (1.9 %) and the base about 2.5 %. With FM Synth and five effects installed the tick hooks cost
530-550 µs: `controller_tick` 170-180 µs (it derives every installed module's trust binding each tick) and
`dsp_tick` 240-250 µs (the compaction planner plans both cores each idle tick); both fixed: the binding is derived
again only when the runtime's owners change (or one waits), the planner holds off until a commit, a rollback or an
arena change. Then: 175 µs a tick idle (1.1 %), 280 µs with that layout (1.7 %); the base about 1.7 % in all. A page
of ours that is open costs
its drawing on every composition: MISSING MODULES 818 µs (4.9 %), the STATUS page about 1 ms. No stock-OS baseline
exists yet: the meter's 41 % idle is stock's own tasks.

*The profile* (development bases only): `modwerk_cost[24]` (diag.h) accumulates DTIM3 counts between stamps at
each hook's entry and some exits; read it over `mem` twice some seconds apart and divide by 132 for µs (`modwerk_cost[15]`
counts ticks, `[13]` compositions, `[11]` frames, `[19]` fx map checks). A tester base has none of it.

*Reading the battery-RAM log (diag.c):* an OS upgrade leaves the same trace as a hang. Stock halts the DSPs for the
upgrade while the loader may still have a job open, so the next boot logs a `stall` (reason 1, frames stopped) after a
`hot` record at 100 % CPU whose last keys are the PROJECT > SYSTEM > OS UPGRADE walk (PROJ, arrows, YES). Seen on the
owner's MKII flashing `a0dd21c4` (20 October 2026) and in every tester stall of the 16-20 October pull. Until the start
record carries the base id, read a stall followed by a start on another base as an upgrade.

*The DSP peak meter:* a core's peak (status.c, the diag log's five-minute windows) is the busiest single frame of a
1,024-frame receiver window. A self-test that runs DSP modules, or a sync, leaves the window at 99.7-99.8 % although
the mean stays flat and the audio is fine; a stock effect load does not. Read the self-test's longest frame for
overload, not the peak (finding 59 in the beta test plan).

## Cold starts and card writes

**A cold start can stall at the logo where a quick restart does not.** An
early-startup change passed emulator boots and quick power cycles on a
tester's MKII, then stalled at the logo after several minutes powered off
(reported 18 October 2026). Moving the small activation helper into the
resident OS image fixed repeated cold starts on that unit; the module itself
still runs from RAM. The mechanism is not known: it does not show a defect
in RAM execution, the loader or the cache. Keep startup gates and activation
helpers resident where you can, publish a callback only once its runtime is
ready, and qualify a startup change after a sustained power-off as well as
a quick restart. The emulator models neither cache, reset settling nor RAM
retention.

**A card-write completion interrupt can run before the bookkeeping it
reads.** Stock's first-sector PIO write lowers the interrupt mask again
before it sends the 256 data words and before it advances the buffer pointer
and the remaining-sector count. If the engine task is preempted after the
last word, the completion interrupt sees the old count, polls for a data
request the card has already finished, and spins for ever; the engine never
resumes to fix the count. Seen only on the ColdFire emulator, as a gate hang
(15 October 2026); whether real card timing opens the window is not
measured. When a hang follows card writes, ask what an interrupt handler
reads while the producer is mid-update before chasing parsers, names or
card latency.

## The emulator and the tools

What `ot_emu` does not show:
- DMA finishes instantly, so races between transfers and stock's frame
  machine never appear.
- Unaligned eDMA addresses are accepted.
- Host reads wait for the DSP's word, so host-read traps never appear.
- It never restarts from RAM, so the park-and-upload path is not covered.
- `--dsp` dies with a bus error in Docker unless `--shm-size=128m`;
  `--frame` is needed for the audio producer (USB audio) to run.
- It boots as an MKI unless given `--mkii`, and the MKI panel has no PROJ,
  PART, AED or ARR key: remote PROJ does nothing. Card writes stay in memory
  unless given `--card-rw`. Hold remote keys for unit ticks, not wall time:
  under `--dsp` it runs far slower than the clock.

**Keep one link open and drive it by name** (the full how-to: [OCTATRACK_DRIVING.md](OCTATRACK_DRIVING.md)).
- *The session.* Each `npm run device` call opens the bridge again (one to
  two seconds) and, after a quiet spell, brings up MODWERK CONNECTED.
  Instead run `while :; do npm run device -- serve; sleep 1; done` in a
  terminal. It starts the bridge, keeps the link open, sends a request every
  4 s so the popup shows once, and comes back after a RAM boot (`boot DIR`).
- *Windows `serve` socket.* `MODWERK_DEV_SOCKET` is a Unix path or a TCP port
  (digits), same as the bridge and `--share`. Windows Node `listen` on a Unix
  path often returns `EACCES` (observed before 26 November 2026); set e.g.
  `MODWERK_DEV_SOCKET=47812` and run bridge + serve on Windows. A WSL→host
  TCP timeout to the bridge is a separate networking failure — mirrored
  networking or native Windows clients, not a Unix-path workaround.
- *Sending.* `scripts/device-send.py 'part2 pick:T1:FX2:E-Verb stats'`
  replies in well under a second: `pick` by name (scrolled with LEVEL, done
  once the track runs it, about 1.4 s), `part1`-`part4`, `ui` (effects,
  current track, Part, transport), `stats`, `png:FILE`, `try`/`remove`.
- *Looking.* A screenshot at `--scale 2` (`png:FILE`) is cheaper to read
  than the text rendering. Take one only for screens `ui` cannot name.

Tools that work on this Mac:
- Development bases (`build_core.py --dev`): `npm run device -- key`,
  `enc`, `fader`, `state`, `screen [--png FILE]`, `loader`, `report`,
  `probe`, plus USB audio (MAIN and CUE).
- Recording: the repaired `rec.swift` (`sdk/machines/octatrack/hw/prepare_tools.py`,
  then `swiftc -O rec.swift -o rec; rec SECONDS OUT.wav Octatrack`).
  Homebrew's ffmpeg was broken (missing libx265).
- `dsp_asm` for `--dsp-loader` builds: build `source/dsp_host/dsp_asm` from
  Octabam's vendored `dsp56300` with CMake and set `ELEKLOADER_DSP_ASM`.
- Read device state in one USB connection when timing matters: separate
  `npm run device` calls each take most of a second.

## How to debug on the unit

1. RAM-boot a development base (`npm run device -- boot DIR`); a power
   cycle always returns to the flashed base.
2. Bisect with probe bases that differ in exactly one aspect, and read the
   report before and right after the step.
3. Watch the sequencer (two screen captures a second apart while playing)
   and USB audio; the loader's own counter freezes once it is switched off.
4. Keep the owner's projects out of it: a blank project avoids loads
   triggered by modules a project already uses.
5. Which admission refused a pick: every cause (code arena, transition,
   Y buffers, cycles) shows DSP MEMORY FULL. Read the manager's
   `allocator` (`core:allocator` in the twin's `symbols.json`) right after
   the refusal: with 128 effect ids a placement is 6 bytes (offset, words,
   present), `live[2][128]` at +24 and `target[2][128]` at +1560; a failed
   plan leaves its partial target, so the last id placed shows where it
   ran out. `capacity[2]` at +4, `keep[2]` (the Parts' union) at +3132.
