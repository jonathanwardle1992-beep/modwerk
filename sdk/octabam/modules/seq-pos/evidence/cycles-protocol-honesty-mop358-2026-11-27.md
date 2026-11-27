# SPOS cycles / protocol honesty after mop357 tally (MOP-358)

Europe/London · 27 November 2026. Tracker **MOP-358**. Tip-only while the
unit is off. **No USB. No tip24. No Accept. No Proven invent. No cycle
reinvent. No device:price invent.**

Companion: mop357 latch/rising campaign tally
([`tip-latch-rising-tally-mop315-355-mop357-2026-11-27.md`](tip-latch-rising-tally-mop315-355-mop357-2026-11-27.md)).

## Why this tip

Jon asked for more tip-only publishability: **docs / protocols / cycles**.
mop357 already stamped latch **41/41 PASS** and rising **21/41 PASS**
(~51%). That behavioural campaign does **not** reopen or rewrite ColdFire
cycle records. This sheet keeps cycles, price, and protocol lanes honest
so a later USB resume on `p` does not confuse them.

## Cycles lane (already filled — leave alone)

[`performance.json`](performance.json) stands:

| Field | Value | Cite |
| --- | --- | --- |
| `cycles.static` | **752** | mop178 (47 authored ×16) |
| `cycles.measured` | **752** | mop179 ot_emu PC-watch |
| `load` longest | **287.8** µs stock = module | mop179 cfmeter port |
| `stress` | **62 s REACHED** | mop181 |
| Budget | **4790** (10% of 362.8 µs @ 132 MHz) | mop178/179 |

Recipe:
[`cycles-performance-plan-mop170-2026-11-24.md`](cycles-performance-plan-mop170-2026-11-24.md).

**Honesty locks:**

1. Emulator instruction counts / port load ≠ chip timing. Do **not**
   relabel mop179/181 as hardware.
2. Latch / rising rates from mop315–355 are **not** cycle evidence and
   must **not** change `performance.json`.
3. Do **not** invent a new static/measured number from the rising Open
   reverseish cluster (~49%).
4. No ot_emu / cfmeter / `perf:audit` fill this tip — unit off; dens parked.

## Price / listing protocol (already written — leave alone)

Upstream Seq Pos listing [#2269](https://github.com/repeat98/modwerk/pull/2269)
tip (`6976b14e3218…`) already carries Undo-only `device:price`
**cpuPrice 0** against shipped USB package `9bb78c63…`. Tempo listing
[#2268](https://github.com/repeat98/modwerk/pull/2268) likewise holds
cpuPrice **0** (mop274).

**Honesty locks:**

1. cpuPrice **0** is an honest at-rest zero — do **not** invent a
   non-zero price from latch/rising digs or from mop255-style cfmeter.
2. Keep Accept imageSha cites remain fork tip unless a later Accept on
   the upstream image — stated on the listing; do **not** invent match.
3. Listing Ready still blocked on Base `ev_audio_step` [#2271](https://github.com/repeat98/modwerk/pull/2271)
   + green `module:doctor` (index-63 clash with [#2261](https://github.com/repeat98/modwerk/pull/2261)
   still open — see
   [`upstream-index63-hygiene-mop358-2026-11-27.md`](upstream-index63-hygiene-mop358-2026-11-27.md)).

## Behavioural protocol vs cycles (keep separate)

| Lane | mop357 / mop358 stamp | Opens cycles rewrite? |
| --- | --- | --- |
| Stage / latch stick | **PASS 41/41** | **No** |
| Rising ratchet | **PASS 21/41 · Open 20/41** (all reverseish) | **No** |
| Reverse A / isolation | skipped ×41 | **No** |
| dens | parked | **No** |
| Overall Proven | **No** | **No** |

Peer reverse A / dens unmute USB remain **ASK JON `p`** (unit free) —
not tip-only. Cycles stay filled-emulator; price stays Undo-only 0.

## Tip-named next (no USB this tip)

1. On **`p`**: optional reverse A reconfirm on dial-39 (dens parked) —
   behavioural only.
2. After Base #2271 lands + doctor green: owner first-release path for
   #2269 — **not** a tip invent.
3. Only if Jon asks for a hardware reprice: Undo-only `device:price`
   against the exact upstream `.mwrm` — never invent from tip rates.

## Out of scope

- Editing `performance.json` numbers
- USB / tip24 / Accept / dens
- Upstream merges
- Proven invent from latch 100% or rising ~51%
