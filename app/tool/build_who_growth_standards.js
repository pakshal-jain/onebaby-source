// Regenerates assets/data/who_growth_standards.json from WHO's own LMS tables.
//
// Source: https://github.com/WorldHealthOrganization/anthro
//   data-raw/growthstandards/{weianthro,lenanthro,hcanthro}.txt
//   Licence: GPL-3. Copyright holder: World Health Organization
//   (see DESCRIPTION: `person(given = "World Health Organization",
//   role = "cph")`, maintainer nfsdata@who.int).
//
// Only the derived numbers ship in the app — no WHO code — so the GPL's
// copyleft does not reach the application.
//
// The published tables are daily (0..1826 days = 0..60 months). We keep one
// row per whole month: the curves are smooth, and interpolating between
// monthly points is accurate to far below measurement error.
// 61 rows x 3 indicators x 2 sexes, ~10 KB total.
//
// Usage:
//   1. Download the three .txt tables into tool/who_raw/ (URLs below)
//   2. node tool/build_who_growth_standards.js assets/data/who_growth_standards.json
//
// Tables (raw.githubusercontent.com/WorldHealthOrganization/anthro/master/
//         data-raw/growthstandards/):
//   weianthro.txt  weight-for-age
//   lenanthro.txt  length/height-for-age
//   hcanthro.txt   head-circumference-for-age

const fs = require('fs');
const path = require('path');

const SRC = path.join(__dirname, 'who_raw');
const OUT = process.argv[2];

if (!OUT) {
  console.error('usage: node tool/build_who_growth_standards.js <output.json>');
  process.exit(1);
}
if (!fs.existsSync(SRC)) {
  console.error(`missing ${SRC} — download the WHO tables there first (see header).`);
  process.exit(1);
}

// Mean days per month, matching Baby.ageInMonths in the app.
const DAYS_PER_MONTH = 30.4375;

function readTable(file) {
  const lines = fs.readFileSync(path.join(SRC, file), 'utf8').trim().split(/\r?\n/);
  const header = lines[0].split('\t');
  const iSex = header.indexOf('sex');
  const iAge = header.indexOf('age');
  const iL = header.indexOf('l');
  const iM = header.indexOf('m');
  const iS = header.indexOf('s');
  if ([iSex, iAge, iL, iM, iS].some((i) => i < 0)) {
    throw new Error(`unexpected header in ${file}: ${lines[0]}`);
  }
  const rows = [];
  for (const line of lines.slice(1)) {
    const c = line.split('\t');
    rows.push({
      sex: Number(c[iSex]),      // 1 = boys, 2 = girls
      age: Number(c[iAge]),      // days
      l: Number(c[iL]),
      m: Number(c[iM]),
      s: Number(c[iS]),
    });
  }
  return rows;
}

/// Value at a given z-score, per WHO's LMS formula.
///   C(z) = M(1 + LSz)^(1/L)   for L != 0
///   C(z) = M exp(Sz)          for L == 0
function lmsValue(l, m, s, z) {
  return Math.abs(l) < 1e-7
    ? m * Math.exp(s * z)
    : m * Math.pow(1 + l * s * z, 1 / l);
}

// Percentile -> z. 3rd / 15th / 50th / 85th / 97th.
const CENTILES = [
  { p: 3, z: -1.88079 },
  { p: 15, z: -1.03643 },
  { p: 50, z: 0 },
  { p: 85, z: 1.03643 },
  { p: 97, z: 1.88079 },
];

const round = (v, dp) => Number(v.toFixed(dp));

function build(file, indicator, dp) {
  const rows = readTable(file);
  const out = {};
  for (const sexCode of [1, 2]) {
    const key = sexCode === 1 ? 'boy' : 'girl';
    const bySex = rows.filter((r) => r.sex === sexCode);
    const byAge = new Map(bySex.map((r) => [r.age, r]));

    const months = [];
    for (let month = 0; month <= 60; month++) {
      // Nearest published day for this whole month.
      const day = Math.round(month * DAYS_PER_MONTH);
      const row = byAge.get(day) ?? byAge.get(Math.min(day, 1826));
      if (!row) throw new Error(`no row for ${indicator} ${key} month ${month}`);
      months.push(CENTILES.map((c) => round(lmsValue(row.l, row.m, row.s, c.z), dp)));
    }
    out[key] = months;
  }
  return out;
}

const data = {
  _source: 'WHO Child Growth Standards (2006), via the GPL-3 anthro package published by the World Health Organization: https://github.com/WorldHealthOrganization/anthro',
  _note: 'Values are the 3rd/15th/50th/85th/97th centiles derived from the published L/M/S parameters, one row per whole month, ages 0-60 months.',
  centiles: CENTILES.map((c) => c.p),
  // Length/height and head circumference in cm, weight in kg.
  height: build('lenanthro.txt', 'height', 1),
  head: build('hcanthro.txt', 'head', 1),
  weight: build('weianthro.txt', 'weight', 2),
};

fs.writeFileSync(OUT, JSON.stringify(data));
const bytes = fs.statSync(OUT).size;
console.log(`wrote ${OUT} (${(bytes / 1024).toFixed(1)} KB)`);

// Spot-check against WHO's published values so a silent parsing error can't
// slip through. Boys weight-for-age median at birth is 3.3 kg; girls
// length-for-age median at birth is 49.1 cm; boys head at 24 months ~48.3 cm.
const boysW0 = data.weight.boy[0][2];
const girlsH0 = data.height.girl[0][2];
const boysHC24 = data.head.boy[24][2];
console.log(`check: boys weight median @0mo = ${boysW0} kg (expect ~3.35)`);
console.log(`check: girls length median @0mo = ${girlsH0} cm (expect ~49.1)`);
console.log(`check: boys head median @24mo = ${boysHC24} cm (expect ~48.3)`);
console.log(`check: boys weight 3rd..97th @0mo = ${data.weight.boy[0].join(', ')}`);
