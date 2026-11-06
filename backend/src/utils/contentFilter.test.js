const assert = require('assert');
const { isObjectionable } = require('./contentFilter');

const blocked = [
  'what if bacche ko randi pasand ho',
  'FUCK this', 'fuuuuck', 'f@ck', 'f*ck', 'fvck', 'sh1t happens', 'you bitch',
  'motherfucker', 'chutiya hai kya', 'CHUTIYAAA', 'madarchod', 'bhenchod',
  'gandu', 'teri gaand', 'lund', 'bhosdike', 'harami',
  'तू चूतिया है', 'रंडी', 'मादरचोद',
];

const allowed = [
  'bhai 1 baby mei placement lg jayegi kya', 'dogesh bhoi I love you', 'hello', 'hi',
  'We visited Scunthorpe', 'Gandhi Jayanti holiday', 'Dickens bedtime stories',
  'shitake mushroom puree?', 'my class assignment', 'the cocktail party',
  'growth retardation worry', 'rapeseed oil for babies?', 'Lunden is my baby',
  'chod do yaar, sab theek hoga',
  'focaccia for toddlers', 'Fickle eater', 'feckless', 'my baby is fussy *cough*', 'kutta bhauk raha tha', 'saala neend nahi aati',
  'how do I report rape or abuse',
  'मेरा बच्चा रात को सोता नहीं', 'Mi bebé no duerme', '2 month old sleep schedule?',
  '', '   ', '🍼🍼',
];

let fail = 0;
for (const t of blocked) {
  if (!isObjectionable(t)) { console.log('MISSED  :', t); fail++; }
}
for (const t of allowed) {
  if (isObjectionable(t)) { console.log('FALSE + :', t); fail++; }
}
assert.strictEqual(isObjectionable(undefined), false);
assert.strictEqual(isObjectionable(null), false);
console.log(fail ? `${fail} FAILED` : `all ${blocked.length + allowed.length} passed`);
process.exit(fail ? 1 : 0);
