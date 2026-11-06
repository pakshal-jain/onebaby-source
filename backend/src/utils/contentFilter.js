
const CONTAINS = [
  'fuck', 'motherf', 'nigger', 'nigga', 'faggot', 'whore',
  'madarchod', 'maderchod', 'madharchod', 'bhenchod', 'behenchod', 'bhanchod',
  'chutiya', 'chutiye', 'chutiyap', 'bhosdi', 'bhosda', 'bhosri', 'gandu',
  'randwa',
  'मादरचोद', 'बहनचोद', 'भेनचोद', 'चूतिया', 'चुतिया', 'भोसड़', 'भोसड', 'गांडू', 'गान्डू',
];

const WORDS = [
  'shit', 'bitch', 'cunt', 'slut', 'bastard', 'dick', 'pussy', 'asshole',
  'retard', 'porn', 'cock',
  'randi', 'randiya', 'chut', 'gaand', 'gand', 'lund', 'lauda', 'lavda', 'loda',
  'harami', 'haramzada', 'haramzadi', 'kutiya',
  'रंडी', 'रण्डी', 'चूत', 'गांड', 'लंड', 'लौड़ा', 'लौडा', 'हरामी', 'हरामज़ादा', 'कुतिया',
];

const LEET = { 0: 'o', 1: 'i', 3: 'e', 4: 'a', 5: 's', 7: 't', '@': 'a', $: 's' };

function normalize(s) {
  return s
    .toLowerCase()
    .normalize('NFC')
    .replace(/[013457@$]/g, (c) => LEET[c])
    .replace(/(.)\1+/gu, '$1');
}

const CONTAINS_N = [...new Set(CONTAINS.map(normalize))];
const WORDS_N = new Set(WORDS.map(normalize));

const DISGUISED = /f[uva]?ck/;

function isObjectionable(text) {
  if (typeof text !== 'string' || !text) return false;
  const joined = text.replace(/(\p{L})[*#]+(?=\p{L})/gu, '$1');
  const tokens = normalize(joined).split(/[^\p{L}\p{M}]+/u).filter(Boolean);
  for (const t of tokens) {
    if (WORDS_N.has(t)) return true;
    for (const c of CONTAINS_N) if (t.includes(c)) return true;
    if (DISGUISED.test(t)) return true;
  }
  return false;
}

module.exports = { isObjectionable };
