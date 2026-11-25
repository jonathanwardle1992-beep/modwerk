#!/usr/bin/env node
// Cloud-safe honesty gate for the parked Octatrack drafts that MOP work tracks.
// No firmware, ot_emu image, or invented cycles — only metadata / schema / conflict shape.
//
//   npm run drafts:park-check
//   npm run drafts:park-check -- --json /tmp/draft-park-report.json

import { readFileSync, writeFileSync, existsSync, readdirSync } from 'node:fs'
import { dirname, join, resolve } from 'node:path'
import { fileURLToPath } from 'node:url'
import { selfTest } from './perf-audit-analysis.mjs'

const root = resolve(dirname(fileURLToPath(import.meta.url)), '..')

const LFO_DRAFTS = [
  'trig-prob', 'seq-reset', 'seq-pos', 'swing-lfo', 'slice-num',
  'track-phase-offset', 'track-speed-lfo', 'track-len', 'time-stretch',
  'tempo-lfo',
]
const PARKED = [...LFO_DRAFTS, 'micro-timing', 'play-start']

function loadJson(path) {
  return JSON.parse(readFileSync(path, 'utf8'))
}

function fail(rows, id, detail) {
  rows.push({ id, ok: false, detail })
}

function ok(rows, id, detail) {
  rows.push({ id, ok: true, detail })
}

function checkPerformance(folder, id, rows) {
  const path = join(folder, 'evidence', 'performance.json')
  if (!existsSync(path)) {
    fail(rows, id + '/performance.json', 'missing')
    return
  }
  const record = loadJson(path)
  if (record.schema !== 1) {
    fail(rows, id + '/performance.json', 'schema must be 1 (got ' + JSON.stringify(record.schema) + ')')
    return
  }
  if (record.module !== id) {
    fail(rows, id + '/performance.json', 'module field ' + JSON.stringify(record.module) + ' != ' + id)
    return
  }
  // Honest park: nulls until real numbers exist. Non-null static/measured must
  // name their source in method (authored count, ot_emu, or cfmeter) — refuse forge.
  const measured = record.cycles?.measured
  const staticC = record.cycles?.static
  const method = String(record.cycles?.method || '')
  if (measured != null || staticC != null) {
    if (measured != null && !/ot_emu|cfmeter|program-counter|PC-watch|pc-watch/i.test(method)) {
      fail(rows, id + '/performance.json', 'cycles.measured needs an ot_emu/cfmeter method (refuse forge)')
      return
    }
    if (staticC != null && !/authored|static|instruction/i.test(method)) {
      fail(rows, id + '/performance.json', 'cycles.static needs an authored/instruction method (refuse forge)')
      return
    }
    ok(rows, id + '/performance.json', 'schema 1, measured with method')
    return
  }
  ok(rows, id + '/performance.json', 'schema 1, unmeasured nulls')
}

function checkEvidenceReadme(folder, id, rows) {
  const path = join(folder, 'evidence', 'README.md')
  if (!existsSync(path)) {
    fail(rows, id + '/evidence/README.md', 'missing')
    return
  }
  ok(rows, id + '/evidence/README.md', 'present')
}

function checkLfoConflicts(id, conflicts, rows) {
  const peers = LFO_DRAFTS.filter(p => p !== id)
  const missing = peers.filter(p => !conflicts.includes(p))
  if (missing.length) {
    fail(rows, id + '/conflicts', 'missing peer LFO drafts until base PMTR table: ' + missing.join(', '))
    return
  }
  ok(rows, id + '/conflicts', 'lists all peer LFO PMTR drafts')
}

function checkPlayStart(conflicts, rows) {
  if (!conflicts.includes('mute-modes')) {
    fail(rows, 'play-start/conflicts', 'must list mute-modes until PERSONALIZE base table')
    return
  }
  ok(rows, 'play-start/conflicts', 'lists mute-modes')
}

function main() {
  const jsonFlag = process.argv.indexOf('--json')
  const outPath = jsonFlag >= 0 ? process.argv[jsonFlag + 1] : null
  const rows = []
  const draftsRoot = join(root, 'sdk', 'drafts')
  const catalog = loadJson(join(root, 'sdk', 'catalog.json'))
  const catalogIds = new Set((catalog.modules || []).map(m => m.id))

  for (const id of PARKED) {
    const folder = join(draftsRoot, id)
    if (!existsSync(folder)) {
      fail(rows, id, 'missing sdk/drafts/' + id)
      continue
    }
    if (existsSync(join(root, 'sdk', 'octabam', 'modules', id))) {
      fail(rows, id + '/promote', 'appears under sdk/octabam/modules/ while still a parked draft target')
    } else {
      ok(rows, id + '/park', 'under sdk/drafts/ only')
    }
    if (catalogIds.has(id)) {
      fail(rows, id + '/catalog', 'pinned in sdk/catalog.json — refuse force-list')
    } else {
      ok(rows, id + '/catalog', 'not catalog-pinned')
    }
    const manifestPath = join(folder, 'octamod.module.json')
    if (!existsSync(manifestPath)) {
      fail(rows, id + '/manifest', 'missing octamod.module.json')
      continue
    }
    const doc = loadJson(manifestPath)
    const conflicts = doc.compatibility?.conflicts || []
    const uiClaims = doc.compatibility?.uiClaims
    if (!Array.isArray(uiClaims)) {
      fail(rows, id + '/uiClaims', 'compatibility.uiClaims must be an array (may be empty)')
    } else {
      ok(rows, id + '/uiClaims', 'declared (' + uiClaims.length + ')')
    }
    checkPerformance(folder, id, rows)
    checkEvidenceReadme(folder, id, rows)
    if (LFO_DRAFTS.includes(id)) checkLfoConflicts(id, conflicts, rows)
    if (id === 'play-start') checkPlayStart(conflicts, rows)
  }

  const selfRows = selfTest()
  const selfFailed = selfRows.filter(r => !r.ok)
  if (selfFailed.length) {
    fail(rows, 'perf:audit/selftest', selfFailed.map(f => f.name).join('; '))
  } else {
    ok(rows, 'perf:audit/selftest', selfRows.length + ' judgements')
  }

  const report = {
    schema: 1,
    kind: 'draft-park-check',
    generatedAt: new Date().toISOString(),
    parked: PARKED,
    lfoDrafts: LFO_DRAFTS,
    rows,
    ok: rows.every(r => r.ok),
  }

  for (const row of rows) {
    console.log((row.ok ? 'ok   ' : 'FAIL ') + row.id + ': ' + row.detail)
  }
  console.log(report.ok ? 'drafts:park-check passed' : 'drafts:park-check FAILED')

  if (outPath) {
    writeFileSync(outPath, JSON.stringify(report, null, 2) + '\n')
    console.log('wrote ' + outPath)
  }

  const extras = readdirSync(draftsRoot).filter(name => existsSync(join(draftsRoot, name, 'octamod.module.json')) && !PARKED.includes(name))
  if (extras.length) console.log('other drafts (not gated here): ' + extras.sort().join(', '))

  process.exit(report.ok ? 0 : 1)
}

main()
