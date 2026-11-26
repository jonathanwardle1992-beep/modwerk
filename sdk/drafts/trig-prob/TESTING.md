# Trig Prob testing

### MOP-291 catalog-gate honesty (docs-only, no twin)

After mop160 dig dead-end: catalog **SHUT** remains **current** (no pin
superseded it). Tip “next fixture” schedule from mop90 is exhausted; tip
audible digs on this USB path are complete. **ASK JON** before alternate
path / waive / park. Never force-list. Hub:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#trig-prob-catalog-gate-honesty-mop-291).
Evidence:
[`evidence/catalog-gate-honesty-mop291-2026-11-26.md`](evidence/catalog-gate-honesty-mop291-2026-11-26.md).

### MOP-162 catalog gate (docs-only, no twin)

After SPOS audible [#130](https://github.com/jonathanwardle1992-beep/modwerk/pull/130),
hub sync [#131](https://github.com/jonathanwardle1992-beep/modwerk/pull/131),
and PROB USB miss [#132](https://github.com/jonathanwardle1992-beep/modwerk/pull/132)
/ mop160: **8/9** peers are Keep-safe Undo **audibleProven**; #9 PROB USB
ran (toast LCD OK; T1 words stuck `4000`; WAV peaks null) →
**audibleProven false** (**not** 9/9). Catalog pin still **SHUT**
(MOP-162 / MOP-113); never force-list `sdk/catalog.json`. Checklist:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#catalog-gate-checklist-mop-113).
**No twin / Accept** in this tip; no invented audible claims.

### MOP-111 next audible fixture (pointer, tip-only)

Concrete Keep-safe Undo audible protocol for lever **#9 PROB**: consolidates
MOP-91/#67 stuck-sample + MOP-97/#69 histogram + MOP-86/87 drop-preflight into
one executable fixture (preflight peeks, WAV A/B compare plan, twin-trap /
Screen Off notes). See
[`evidence/next-audible-fixture-mop111-2026-11-24.md`](evidence/next-audible-fixture-mop111-2026-11-24.md).
Links MOP-100 queue + MOP-81/86/90 catalog gates. **No twin / Accept /
force-list** in this tip; cites mop98 stick-abort honesty (do not re-run).

### MOP-151 post-SPOS handoff (pointer, tip-only)

After SPOS Undo peeks/WAV + Undo `[]` + Jon PC, **next USB = #9 PROB**
(this tip / MOP-134 + **MOP-143**; alone dest **30** OK). Hub handoff:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-spos-handoff-to-queue-9-prob-mop-151).
Executable trial remains MOP-134. **No twin / Accept / force-list**; no
invented audible claims; leave mop98 twin alone.

### MOP-134 queue #9 Undo trial (pointer, tip-only)

Executable Keep-safe Undo sheet for PROB — **next USB after the SPOS tip**
(mop110 / #78; handoff
[MOP-151](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#post-spos-handoff-to-queue-9-prob-mop-151)).
Stitches mop111 peeks + MOP-97 histogram + MOP-91 stuck-sample + mop98
stick-abort honesty + drop-preflight + WAV plan; alone dest **30** OK
(coexist dial only if peers needed). **MOP-143** strengthens abort honesty
on that sheet. Hub:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#queue-9-undo-trial-prob-after-spos-tip-mop-134).
**No twin / Accept / force-list** in this tip; Keep-safe Undo + ASK JON PC.

### MOP-100 audible USB queue (pointer)

Ordered Keep-safe Undo queue after MOP-96: **PROB is lever #9** (last —
histogram + stuck-sample). Concrete fixture: [MOP-111](evidence/next-audible-fixture-mop111-2026-11-24.md).
**Link only (lineage):** [MOP-97 / #69 histogram](evidence/tp-trig-histogram-plan-mop97-2026-11-24.md);
[MOP-91 / #67 stuck-sample](evidence/protocol-mop91-stuck-sample-2026-11-24.md)
→ [MOP-98 / #92 stick abort](evidence/usb-audible-mop98-2026-11-24.md) (cite;
do not re-run). Catalog gates MOP-81/86/90 stay closed. Shared note:
[`docs/OCTATRACK_LFO_PMTR_EXTENSION.md`](../../../docs/OCTATRACK_LFO_PMTR_EXTENSION.md#audible-usb-queue-after-store-wire-tip-mop-100).
No twin / Accept / force-list in this tip pass.

## Publish ceiling (2026-11-22 / 23)

Parked under `sdk/drafts/trig-prob/` (same pattern as #12 / Play Start) so `modules:check` skips publication evidence for this folder. Honest stop line for this draft. **Do not** force-list into
`sdk/catalog.json`, build public packages, or forge
`sdk/trig-prob-build-approval.json`.

### MOP-40 / MOP-49 contribute shape (docs note on 0.1.0-experimental)

USB packages declare `runtime.json` → contribute `ot_lfo_pmtr_dest`. Alone-sink
formatter / count / beq / dest lea are removed from the manifest (base-owned
after #21/#23/#25). Trig gate stays in the package. Rebuild the private
lea-free package on a host with Elekloader + OS before each twin trial. No
catalog pin.

| Gate | Status |
| --- | --- |
| Source draft (`unit.s`, docs, thumbnail) | In PR #3 under `sdk/drafts/trig-prob/` |
| `fill_guards.py` against original 1.40C + wired `manifest.py` | Done (self-hosted) |
| Private ABI7 USB package | Done (872 B, sha `934ed0cee55dc6cc…`) — not published |
| USB RAM trial + Undo | Done on base `6d23e888…` (10 s + 50 s; see Hardware) |
| Publication-tree CI / PR mergeability | Green on `7ea91317f` (rebased onto main `#12` / `356762794`); mergeable `CLEAN` |
| Owner merge of drafts-only PR | **Allowed** — lands `sdk/drafts/trig-prob/` on main without catalog/configurator listing |
| Audible PROB / LFO→PROB / panel key path | Panel toast **proven**. **MOP-74/75/78/80/87**: `tp_drops` 00%/100% gate **proven on FLEX**. **MOP-85 STATIC**: drops stayed 0. **MOP-87** drop-preflight passed (+14239→0) then WAV: T1/hot peaks still identical on FLEX/`RECORDING1` (non-recorder assign did not stick) — **audible not proven** (`evidence/usb-audible-mop87-2026-11-24.md`). **MOP-88**: STATIC miss is site coverage (T1 never entered `tp_trig`), not a roll/toast bug — see `evidence/static-drop-mop88-2026-11-24.md`. **MOP-160**: LFO park → gate pass; **dig** five fixtures (LOOP OFF / live TRIG / stick attempt) all gate-pass + peaks null — **dead end** for audible on this USB path (`evidence/usb-audible-mop160-dig-2026-11-24.md`). No catalog pin. |
| Coexist PMTR indexes with peers | **MOP-68** Undo MWMS of all nine tip-matched private packages on twin `b20f20f1…`: planned **30–38** reachable (count `0x27`); LCD **PROB** at 30. No Accept / catalog pin |
| Catalog list / public packages / forge approvals | **Forbidden** (through MOP-90/88/91/97/98/111): MOP-87 drop proof is not audible; MOP-88 closes STATIC keeps≈hits (T1 never at site). **MOP-98** Undo twin: STATIC assign stuck `key gabout`, then FLEX select reset to `RECORDING1` — stick abort; drop/WAV skipped (`evidence/usb-audible-mop98-2026-11-24.md`). **Next Undo fixture (MOP-111):** histogram + stuck-on-FLEX + drop-preflight — `evidence/next-audible-fixture-mop111-2026-11-24.md`. Do **not** force-list `sdk/catalog.json`. Twin softs UP+NO (MOP-76). |

### MOP-58 fire-gate wire (source)

| Site | Symbol | Guard |
| --- | --- | --- |
| `0x40006844` | `tp_trig` | mute-modes known |
| `0x40040250` | `tp_track_key` | playmodes known |
| `0x4004eb24` pad_to=8 | `tp_level_enc` | DESKTOP OS 1.40C `4c0570fc…` |

Conflicts: mute-modes (trig), playmodes (TRACK). No Accept / catalog / elemod
from cloud. Audible proof remains a DESKTOP Keep-safe Undo twin duty.

### Promotion checklist (after drafts land)

1. Flash / boot a `--dev` Modwerk base; rebuild private package if source moves.
2. Observe audible fire-gate at low PROB (FUNC+TRACK+LEVEL toast) and optional LFO→PROB; note Keep vs Undo.
3. Capture toast / LCD / WDM-KS hit-rate delta under Undo-only.
4. Only then: move to `sdk/octabam/modules/`, catalog pin, community changelog, qualification evidence, owner review — never force-list ahead of that.

## Commands and exact revision

Branch `cursor/trig-prob-lfo-f056`. Guards filled from local original OS 1.40C
(`sha256 164f31224bf61181e3f50e7dec40df9afcae5b16dbf6e4c0d0cc5e986af0a84e`).

```sh
python3 sdk/drafts/trig-prob/fill_guards.py --os ~/.cache/modwerk-native/section_3_MAIN_OS.bin
# wired into manifest.py (detours + PMTR count poke), then private:
python3 -B sdk/runtime/loader/build.py --octabam trig-prob --name "TRIG PROB" \
  --upstream ~/.cache/modwerk-upstream/elekloader -o trig-prob.mwrm
```

Private package (not catalog-listed): **872 bytes**, module `9f1abc2a`,
sha256 `934ed0cee55dc6cc2f8a0f592bf4730154a37432c1228d7d4e56a2c90ba78cd0`,
ABI 7, 4 stock-code sites, 0 hooks. No `sdk/catalog.json` entry.

## Hardware (DESKTOP-JH92J0W, 22 Nov 2026)

| Field | Value |
| --- | --- |
| Unit | Octatrack MKII over USB (Modwerk vendor interface) |
| OS | 1.40C |
| Base SHA-256 | `6d23e888c47ab959762044c4facaa0b2b55fed85527284f38f3cea4d80beb58a` |
| Package digest | `934ed0cee55dc6cc2f8a0f592bf4730154a37432c1228d7d4e56a2c90ba78cd0` |
| Path | `npm run device -- try …/trig-prob.mwrm --seconds 10` (no `--accept`) |
| Agent | `bc-f962ad21-b411-58cf-9fd4-e569bd794592` (MOP-8) |

### Observed

1. **First try** with Mute Modes + FM Synth live: loader **refusal 3 (CONFLICT)**.
   - Mute Modes claims `0x40006844` (declared).
   - FM Synth (`synth`) claims `0x4000d03e` pad 8, which **overlaps** Trig Prob’s
     destination lea at `0x4000d042` (new finding; in `compatibility.conflicts`).
2. After temporary USB removal of Mute Modes and FM Synth (accepted removals so
   sites were free): **trial ran 10 s**, DIAG `slot running`, ticks advancing,
   then **rolled back** (Undo). Active digest restored to the pre-trial set.
3. **Self-test after Undo:** passed; modules 22/22 intact (Mute Modes still
   absent; FM Synth later re-accepted). Peaks CPU 83.4% T1–4 51.9% T5–8 83.5%.
4. **FM Synth restore:** `try public/.../synth/0.1.2-experimental.mwrm --accept` OK.
5. **Mute Modes restore (first session):** published `0.2.1-experimental.mwrm` → refusal **1 (MALFORMED)**.

### Follow-up (MOP-15/16, same host, 22 Nov 2026 evening)

6. **Mute Modes restored** with known-good `dist/.../mute-modes/0.2.2-experimental.mwrm`
   (`d8b871e3…`) via `try --accept`. Inventory shows `73bab3b1`; survived a later
   unit reboot from the card set. Published **0.2.1** blob remains MALFORMED.
7. Additional **50 s** private-package Undo trial after clearing Mute Modes + FM Synth;
   DIAG slot running throughout; rolled back.
8. Temporary `--accept` of Trig Prob to attempt LFO SETUP capture: inventory listed
   `TRIG PROB`; self-test **23/23 intact**. **Panel keys/screen refused** — flashed
   base `6d23e888…` is not `--dev`. Module then removed; Mute Modes 0.2.2 + FM Synth
   restored again.

### Not observed

- FUNC+TRACK+LEVEL toast / audible low-PROB drop on a post-MOP-58 package (source wired; DESKTOP Undo twin pending — see `evidence/usb-fire-gate-mop58-desktop.md`).
- Audible LFO DEP→PROB delta (MOP-52: DEP0≡DEP127 while panel base stayed 127%).
- Keep / card persistence of Trig Prob (Undo only, by design).
- Frontend MCP `device_review` / `device_trial` for this draft (not catalog-listed).

## Stock flows

Not compared in detail. Deliberate change when installed: LFO SETUP PMTR count
30→31 and label PROB for index 30.

## Performance

`evidence/performance.json`: **`cycles.static` = `cycles.measured` = 640**
(40 authored × 16 V4 envelope; not chip timing). MOP-55: ot_emu `--mkii`
PC-watch on a private TRIG PROB remix image; mid-PROB `tp_roll` = 32 authored
(64/64 events), +8 `tp_trig` wrapper = 40. Upstream `make bus REMIX=test/cfmeter`
composes after `git submodule update --init`.

**MOP-57 load/stress (ot_emu, not hardware):** stock `test/cfmeter-port` vs
module + TRIG PROB under the same ~12 s MIDI flood; `cfmeter.py --dump`
longest ISR **154.3 → 155.4 µs** (idle meter 0.00 both; no CF METER IDLE).
62 s denser flood (~3,000 three-byte msg/s, 240 BPM): frames REACHED, dropped 0,
hangs 0, stuck notes 0. See `evidence/cfmeter-load-stress-mop57-2026-11-23.md`,
`evidence/usb-audible-mop52-2026-11-23.md` and `evidence/otemu-cycles-mop55-2026-11-23.md`.

## Resources

Unmeasured. Authored estimate: one DRAM unit (code + 16 halfwords + 8
base bytes + RNG + toast), a few stock pokes/detours, no DSP memory.

## Draft release notes (not a catalog changelog)

Parked in `sdk/drafts/` until publication evidence is complete. Community changelogs are for catalog modules only.

### 0.1.0-experimental (2026-11-22)

- Per-track trig probability (0–100%) with LFO PMTR destination PROB (index 30) and a new-trig fire gate.
- Stock sites guarded from local OS 1.40C; private USB package RAM-trialled with Undo (audible PROB and Keep not tested).
- Conflicts with Mute Modes (trig site) and FM Synth (LFO destination overlap). FUNC+TRACK+LEVEL key path still unwired; not in the configurator yet.


## MOP-22 / MOP-23 evidence (23 Nov 2026)

- Twin Undo of package `934ed0cee55dc6cc…`: **OK** (8 s, no Accept). See `evidence/usb-undo-mop22-2026-11-23.md`.
- Audible / SETUP PMTR label: **still open**. MOP-31 Undo mid-trial
  (`55863a3f…` on `a7227df2…`): count poke live at 31 and formatter
  detoured, but SETUP encoder wrapped stock DEL SEND → SRC PTCH; **PROB
  not observed**. No Accept (Keep-safe).
- Catalog / `sdk/octabam/modules/`: **not yet**.

## MOP-28 USB Undo (23 November 2026)

Host DESKTOP-JH92J0W. Twin `a7227df2…` Undo-only of private package `934ed0cee55dc6cc…` (872 B). Slot running, rolled back, twin inventory `[]`. No Accept. Audible destination not observed. Still draft-only.

### Catalogue blocker — SETUP PMTR=PROB label (Keep-safe)

Mid-trial path (no Accept): TRIG PROB Undo trial → STOP T1 LFO → FUNC+LFO → LFO SETUP, then fine/coarse PMTR scroll (~48 fine + ~500 coarse). Observed **stock** destinations only (SRC PTCH → AMP… → LFO SPD… → DEL BASE). Extended label **PROB was not observed** on the twin LCD. Private package bytes contain ASCII `PROB`; display proof remains open. Media: `evidence/media/mop28-midtrial-*`. Do not treat MOP-28 as SETUP label evidence. Promotion still needs Keep-safe label proof (or a base-owned PMTR table that owns labels — see `docs/OCTATRACK_LFO_PMTR_EXTENSION.md`).


