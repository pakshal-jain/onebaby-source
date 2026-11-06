const CryLog = require('../models/CryLog');
const Baby = require('../models/Baby');
const asyncHandler = require('../utils/asyncHandler');
const env = require('../config/env');
const { acousticCryPrecheck } = require('../utils/cryPrecheck');

const CRY_DAILY_CAP = parseInt(process.env.CRY_DAILY_CAP || '4', 10);

const CRY_GLOBAL_DAILY_CAP = parseInt(process.env.CRY_GLOBAL_DAILY_CAP || '5000', 10);
let _globalDay = '';
let _globalCount = 0;

function reserveGlobalSlot(day) {
  if (CRY_GLOBAL_DAILY_CAP <= 0) return true;
  if (_globalDay !== day) { _globalDay = day; _globalCount = 0; }
  if (_globalCount >= CRY_GLOBAL_DAILY_CAP) return false;
  _globalCount += 1;
  return true;
}
function refundGlobalSlot(day) {
  if (CRY_GLOBAL_DAILY_CAP <= 0) return;
  if (_globalDay === day && _globalCount > 0) _globalCount -= 1;
}

const MAX_AUDIO_B64 = 800 * 1024;
const MIN_AUDIO_B64 = 8 * 1024;

const LABELS = ['hungry', 'sleepy', 'pain_discomfort', 'attention'];

const LABEL_ALIASES = {
  hunger: 'hungry', hungery: 'hungry', feeding: 'hungry',
  tired: 'sleepy', sleep: 'sleepy', sleepiness: 'sleepy', fatigue: 'sleepy',
  discomfort: 'pain_discomfort', uncomfortable: 'pain_discomfort',
  discomforted: 'pain_discomfort', fussy: 'pain_discomfort',
  pain: 'pain_discomfort', hurt: 'pain_discomfort', hurting: 'pain_discomfort',
  painful: 'pain_discomfort', pain_discomfort: 'pain_discomfort',
  paindiscomfort: 'pain_discomfort',
  burp: 'pain_discomfort', gas: 'pain_discomfort', gassy: 'pain_discomfort',
  burping: 'pain_discomfort', wind: 'pain_discomfort',
  colic: 'pain_discomfort', colicky: 'pain_discomfort', bellypain: 'pain_discomfort',
  teething: 'pain_discomfort', teeth: 'pain_discomfort', tooth: 'pain_discomfort',
  overstimulated: 'attention', overstimulation: 'attention', overwhelmed: 'attention',
  lonely: 'attention', bored: 'attention', comfort: 'attention',
  seeking_attention: 'attention', seekingattention: 'attention',
  illness: 'illness', sick: 'illness', ill: 'illness', unwell: 'illness',
  notbaby: 'not_baby', 'not baby': 'not_baby', no_baby: 'not_baby', nobaby: 'not_baby',
};

function normalizeLabel(raw) {
  const l = String(raw || '').toLowerCase().trim().replace(/[^a-z_ ]/g, '');
  if (LABELS.includes(l) || l === 'not_baby' || l === 'illness') return l;
  return LABEL_ALIASES[l] || l;
}

const EMOJI = {
  hungry: '🍼', sleepy: '😴', pain_discomfort: '😣', attention: '🥺',
  uncertain: '🤔',
};

const LABEL_TEXT = {
  hungry: 'Hungry', sleepy: 'Sleepy',
  pain_discomfort: 'Pain or discomfort', attention: 'Seeking attention',
  uncertain: 'Not sure yet',
};

const STEPS = {
  hungry: [
    'Offer a feed, breast or bottle, whatever your baby usually has.',
    'Watch for hunger cues like rooting or sucking on hands.',
    'Burp your baby partway through and after the feed.',
  ],
  sleepy: [
    'Dim the lights and keep the room calm and quiet.',
    'Hold your baby close and rock or sway gently.',
    'Lay your baby down on their back while drowsy but still awake.',
  ],
  pain_discomfort: [
    "Check the diaper and change it if it's wet or dirty.",
    'Hold your baby upright to burp, or gently rub their tummy.',
    "Make sure they're not too hot or cold and clothes aren't tight.",
  ],
  attention: [
    'Pick your baby up and hold them close.',
    'Talk or sing softly and make gentle eye contact.',
    "If it's busy or loud, move to a calmer, quieter room.",
  ],
  uncertain: [
    'Hold your baby close and try gentle soothing.',
    'Check the basics: diaper, last feed and temperature.',
    'If the cry sounds unusual for your baby, call your pediatrician.',
  ],
};

function todayKey() {
  return new Date().toISOString().slice(0, 10);
}

function safeInt(v, min, max) {
  if (v == null || v === '') return null;
  const n = Number(v);
  if (!Number.isFinite(n)) return null;
  return Math.max(min, Math.min(max, Math.round(n)));
}

function isTruthyFlag(v) {
  if (v === true) return true;
  if (typeof v === 'number') return v > 0;
  if (typeof v === 'string') {
    const s = v.trim().toLowerCase();
    return s === 'true' || s === 'yes' || s === '1';
  }
  return false;
}

function ageBucket(days) {
  if (!days || days <= 0) return 'unknown age';
  if (days <= 90) return 'newborn (0-3 months)';
  if (days <= 180) return 'young infant (3-6 months)';
  if (days <= 365) return 'older infant (6-12 months)';
  return 'toddler (12+ months)';
}

function fmtMins(m) {
  if (m == null || m < 0) return 'unknown';
  if (m < 60) return `${m} minutes ago`;
  const h = Math.floor(m / 60);
  return `${h}h ${m % 60}m ago`;
}

function systemPrompt() {
  return `You are a pediatric assistant that classifies infant cries from audio.
Listen to the ACOUSTICS of the recording: pitch height and variability, onset (sudden vs building), rhythm (repeating bursts vs continuous), intensity, breathiness, pauses.
There are exactly FOUR cry classes. Each is a DISTINCT pattern, not a default — pick the closest real match and put your runner-up in second_label:
- hungry: rhythmic and repetitive, often building in intensity, short pauses between bursts as if "asking" repeatedly. Context: more likely several hours after the last feed.
- sleepy: lower intensity, whiny/nasal, may include yawn-like or grizzling sounds, tapers rather than builds. Context: more likely after a long stretch awake.
- pain_discomfort: physical distress. Covers a sudden sharp pain cry (abrupt onset, very high-pitched, one long first burst then breath-holding, urgent/alarming) AND general bodily discomfort (gas/needing to burp, colicky inconsolable stretches, teething, a wet/soiled diaper, too hot or cold). Use this whenever the cry signals the body is bothered.
- attention: the baby wants comfort/company rather than a physical need. Intermittent, pauses to "check" whether anyone is responding, softer than a hunger or pain cry, and may escalate when left alone or become frantic/overstimulated in a busy environment.
You are ALSO given caregiver context (age, time since last feed/sleep/diaper change). Combine acoustics with context: e.g. a rhythmic cry 3+ hours after the last feed strongly suggests hungry; a strained cry 20 minutes after a feed suggests pain_discomfort (gas/burp).
FIRST decide whether the clip contains a real infant cry AT ALL, using acoustics only (ignore caregiver context for this step). A real infant cry is a human vocalization: breathy, harmonically rich, with irregular pitch contours, vibrato/roughness, audible inhales between bursts. Steady electronic tones, beeps, sirens, alarms, instrumental music, synthesized sounds, animal sounds, or adult speech WITHOUT any crying are NOT cries — reply "not_baby" for those.
If a genuine cry IS present: real-world recordings are messy — background noise (TV, talking, traffic, fans), echo, and clipping are normal; classify the cry and ignore the rest. A baby cry played back through a speaker or another phone is still a baby cry — classify it normally.
For toddlers (12mo+), be honest that cry-type classification is less reliable and lean on context.
Set red_flag = true whenever the cry sounds like it may need medical attention — a weak/hoarse/low-energy cry, a congested or raspy cry, an unusually high-pitched or shrieking pain cry, or anything that could signal illness. red_flag is separate from the four classes: you still pick one of the four, and red_flag rides alongside it to tell the parent to contact a pediatrician.
Reply with ONLY a JSON object, no markdown fences, no extra text:
{"label":"<one of: ${LABELS.join(', ')}, not_baby>","confidence":<0..1>,"second_label":"<runner-up label or empty string>","second_confidence":<0..1>,"reason":"<max 90 chars, plain-language why>","red_flag":<true if the cry may warrant contacting a pediatrician>}
Never make medical-grade claims.`;
}

function userPrompt(ctx) {
  const days = ctx.babyAgeDays || 0;
  let p = `Caregiver context — baby age: ${days} days (${ageBucket(days)}). ` +
    `Last feed: ${fmtMins(ctx.minsSinceFeed)}. ` +
    `Last sleep ended: ${fmtMins(ctx.minsSinceSleep)}. ` +
    `Last diaper change: ${fmtMins(ctx.minsSinceDiaper)}. ` +
    `Recording length: ${ctx.durationMs ? Math.round(ctx.durationMs / 1000) : '?'} seconds. `;
  if (typeof ctx.pitchHz === 'number' && ctx.pitchHz > 0) {
    const hz = Math.round(ctx.pitchHz);
    if (hz < 300) {
      p += `Acoustic measurement: the dominant pitch is about ${hz} Hz, which is ` +
        'the ADULT-VOICE range (85-255 Hz). Infant cries sit far higher, around ' +
        '400-600 Hz. This is strong evidence the recording is an adult talking or ' +
        'singing, not an infant cry — weigh it heavily toward not_baby unless you ' +
        'clearly hear a separate high-pitched infant cry underneath. ';
    } else {
      p += `Acoustic measurement: the dominant pitch is about ${hz} Hz. `;
    }
  }
  if (ctx.priors) p += ctx.priors + ' ';
  return p +
    'IMPORTANT: the context above describes the baby, not the recording. It is ' +
    'NOT evidence that this clip contains a cry. First decide from the audio ' +
    'alone whether a real infant cry is present. If it is not — adult speech or ' +
    'singing, silence, music, background noise, an older child talking — reply ' +
    'not_baby and disregard everything above, however well the context would fit ' +
    'a cause. Only once a genuine infant cry is confirmed may you use the ' +
    'context to choose between causes.';
}

async function recentConfirmedPriors(userId) {
  try {
    const since = Date.now() - 7 * 86400 * 1000;
    const logs = await CryLog.find({
      userId,
      ts: { $gte: since },
      'feedback.helpful': { $in: [true, false] },
    })
      .sort({ ts: -1 })
      .limit(10)
      .lean();
    const counts = {};
    for (const l of logs) {
      const label = l.feedback?.helpful === false
        ? l.feedback?.correctedLabel
        : l.key;
      if (label && LABELS.includes(label)) counts[label] = (counts[label] || 0) + 1;
    }
    const top = Object.entries(counts).sort((a, b) => b[1] - a[1]).slice(0, 2);
    if (!top.length) return null;
    const txt = top.map(([k, n]) => `${k} (${n}x)`).join(', ');
    return `Parent-confirmed cry causes for THIS baby in the last 7 days: ${txt}. ` +
      'IMPORTANT: this history must NOT influence whether the audio contains a cry — ' +
      'decide that from acoustics alone, and reply not_baby if there is no real cry. ' +
      'Only if a real cry is present may this history act as a weak tie-breaker between cry types; ' +
      'the acoustics of the attached audio always take priority.';
  } catch (_) {
    return null;
  }
}

function parseModelJson(text) {
  if (!text) return null;
  let t = String(text).trim();
  const fence = t.match(/```(?:json)?\s*([\s\S]*?)```/);
  if (fence) t = fence[1].trim();

  const candidates = [];
  candidates.push(t);
  let depth = 0;
  let spanStart = -1;
  let inStr = false;
  let esc = false;
  for (let i = 0; i < t.length; i++) {
    const ch = t[i];
    if (inStr) {
      if (esc) esc = false;
      else if (ch === '\\') esc = true;
      else if (ch === '"') inStr = false;
      continue;
    }
    if (ch === '"') { inStr = true; continue; }
    if (ch === '{') { if (depth === 0) spanStart = i; depth++; }
    else if (ch === '}') {
      depth--;
      if (depth === 0 && spanStart >= 0) {
        candidates.push(t.slice(spanStart, i + 1));
        spanStart = -1;
      }
    }
  }

  let firstParsed = null;
  for (const c of candidates) {
    let obj;
    try { obj = JSON.parse(c); } catch (_) { continue; }
    if (obj && typeof obj === 'object' && !Array.isArray(obj)) {
      if (typeof obj.label === 'string') return obj;
      if (!firstParsed) firstParsed = obj;
    }
  }
  return firstParsed;
}

async function callOpenAi(audioB64, format, ctx, abortSignal) {
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), 45000);
  const onAbort = () => controller.abort();
  if (abortSignal) {
    if (abortSignal.aborted) controller.abort();
    else abortSignal.addEventListener('abort', onAbort, { once: true });
  }
  try {
    const res = await fetch('https://api.openai.com/v1/chat/completions', {
      method: 'POST',
      signal: controller.signal,
      headers: {
        Authorization: `Bearer ${env.openaiApiKey}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        model: env.cryModel,
        modalities: ['text'],
        temperature: 0,
        max_tokens: 600,
        messages: [
          { role: 'system', content: systemPrompt() },
          {
            role: 'user',
            content: [
              { type: 'text', text: userPrompt(ctx) },
              { type: 'input_audio', input_audio: { data: audioB64, format } },
            ],
          },
        ],
      }),
    });
    if (!res.ok) {
      const errBody = await res.text().catch(() => '');
      const e = new Error(`openai ${res.status}: ${errBody.slice(0, 300)}`);
      e.status = res.status;
      throw e;
    }
    const body = await res.json();
    return body.choices?.[0]?.message?.content || '';
  } finally {
    clearTimeout(timer);
    if (abortSignal) abortSignal.removeEventListener('abort', onAbort);
  }
}

function uncertainResult(reason) {
  return {
    key: 'uncertain',
    label: LABEL_TEXT.uncertain,
    emoji: EMOJI.uncertain,
    confidence: 0,
    secondKey: null,
    secondConfidence: null,
    reason,
    steps: STEPS.uncertain,
    redFlag: false,
    source: 'uncertain',
  };
}

exports.analyze = asyncHandler(async (req, res) => {
  if (!env.openaiApiKey) {
    return res.status(503).json({ error: 'Cry analysis is not configured on this server.' });
  }

  const { audioBase64, format, durationMs, context = {}, ts } = req.body || {};
  if (!audioBase64 || typeof audioBase64 !== 'string') {
    return res.status(400).json({ error: 'audioBase64 is required' });
  }
  if (audioBase64.length > MAX_AUDIO_B64) {
    return res.status(413).json({ error: 'Audio clip too large.' });
  }
  if (audioBase64.length < MIN_AUDIO_B64) {
    return res.status(400).json({ error: 'Recording too short or silent. Try again closer to the baby.' });
  }

  const audioBuf = Buffer.from(audioBase64, 'base64');
  const looksLikeWav =
    audioBuf.length > 12 &&
    audioBuf.toString('ascii', 0, 4) === 'RIFF' &&
    audioBuf.toString('ascii', 8, 12) === 'WAVE';

  if (format && format !== 'wav') {
    return res.status(400).json({ error: 'Unsupported audio format.' });
  }
  if (!looksLikeWav) {
    return res.status(400).json({ error: 'Unsupported or corrupt audio. Please record again.' });
  }
  const audioFormat = 'wav';

  let measuredPitchHz = null;
  {
    try {
      const check = acousticCryPrecheck(audioBuf);
      measuredPitchHz = check.pitchHz ?? null;
      if (!check.ok) {
        console.log('[cry/analyze] precheck rejected:', check.why);
        return res.json({
          result: {
            ...uncertainResult('This does not sound like a baby cry. Try again while the baby is crying.'),
            id: null,
          },
          usage: {
            used: req.user.cryUsageDay === todayKey() ? req.user.cryUsageCount : 0,
            capacity: CRY_DAILY_CAP,
            remaining: Math.max(0, CRY_DAILY_CAP -
              (req.user.cryUsageDay === todayKey() ? req.user.cryUsageCount : 0)),
          },
        });
      }
    } catch (_) {  }
  }

  const day = todayKey();
  const User = req.user.constructor;

  await User.updateOne(
    { _id: req.userId, cryUsageDay: { $ne: day } },
    { $set: { cryUsageDay: day, cryUsageCount: 0 } },
  );

  const reserved = await User.findOneAndUpdate(
    { _id: req.userId, cryUsageDay: day, cryUsageCount: { $lt: CRY_DAILY_CAP } },
    { $inc: { cryUsageCount: 1 } },
    { new: true },
  );

  if (!reserved) {
    const fresh = await User.findById(req.userId).select('cryUsageCount');
    const used = fresh ? fresh.cryUsageCount : CRY_DAILY_CAP;
    return res.status(429).json({
      error: `Daily cry analysis limit reached (${CRY_DAILY_CAP}). Try again tomorrow.`,
      usage: { used, capacity: CRY_DAILY_CAP, remaining: 0 },
      resetAt: new Date(new Date().setUTCHours(24, 0, 0, 0)).toISOString(),
    });
  }

  if (!reserveGlobalSlot(day)) {
    await User.updateOne(
      { _id: req.userId, cryUsageDay: day, cryUsageCount: { $gt: 0 } },
      { $inc: { cryUsageCount: -1 } },
    );
    console.error(`[cry/analyze] GLOBAL daily ceiling (${CRY_GLOBAL_DAILY_CAP}) reached`);
    return res.status(503).json({
      error: 'Cry analysis is very busy right now. Please try again later.',
      code: 'global_capacity',
    });
  }

  const user = reserved;
  let slotConsumed = true;
  const refundSlot = async () => {
    if (!slotConsumed) return;
    slotConsumed = false;
    refundGlobalSlot(day);
    try {
      await User.updateOne(
        { _id: req.userId, cryUsageDay: day, cryUsageCount: { $gt: 0 } },
        { $inc: { cryUsageCount: -1 } },
      );
    } catch (_) {  }
  };

  const clientGone = new AbortController();
  const onClientClose = () => clientGone.abort();
  req.on('close', onClientClose);

  let result;
  try {
    const priors = await recentConfirmedPriors(req.userId);
    const raw = await callOpenAi(audioBase64, audioFormat, {
      babyAgeDays: safeInt(context.babyAgeDays, 0, 3650),
      minsSinceFeed: safeInt(context.minsSinceFeed, 0, 100000),
      minsSinceSleep: safeInt(context.minsSinceSleep, 0, 100000),
      minsSinceDiaper: safeInt(context.minsSinceDiaper, 0, 100000),
      durationMs,
      pitchHz: measuredPitchHz,
      priors,
    }, clientGone.signal);
    if (process.env.NODE_ENV !== 'production') {
      console.log('[cry/analyze] raw model reply:', String(raw).slice(0, 400));
    }
    const parsed = parseModelJson(raw);
    if (!parsed) {
      result = uncertainResult('The analysis came back unreadable. Please try again.');
    } else {
      let label = normalizeLabel(parsed.label);
      let forcedRedFlag = false;
      if (label === 'illness') {
        label = 'pain_discomfort';
        forcedRedFlag = true;
      }
      if (label === 'not_baby') {
        result = uncertainResult('This does not sound like a baby cry. Try again while the baby is crying.');
      } else if (!LABELS.includes(label)) {
        result = uncertainResult('I could not classify this cry confidently. Try again in a quieter spot.');
      } else {
        let second = normalizeLabel(parsed.second_label);
        if (second === 'illness') second = 'pain_discomfort';
        const conf = Number(parsed.confidence);
        result = {
          key: label,
          label: LABEL_TEXT[label],
          emoji: EMOJI[label],
          confidence: Math.min(1, Math.max(0, Number.isFinite(conf) ? conf : 0.5)),
          secondKey: LABELS.includes(second) && second !== label ? second : null,
          secondConfidence: LABELS.includes(second) && second !== label
            ? Math.min(1, Math.max(0, Number(parsed.second_confidence) || 0))
            : null,
          reason: String(parsed.reason || '').slice(0, 200),
          steps: STEPS[label],
          redFlag: isTruthyFlag(parsed.red_flag) || forcedRedFlag,
          source: 'server-audio-ai',
        };
      }
    }
  } catch (e) {
    if (clientGone.signal.aborted) {
      req.off('close', onClientClose);
      await refundSlot();
      return;
    }
    console.error('[cry/analyze] upstream error:', e.message);
    req.off('close', onClientClose);
    await refundSlot();
    return res.status(502).json({
      error: 'The analysis service is unavailable right now. Please try again shortly.',
    });
  }
  req.off('close', onClientClose);

  let logId = null;
  try {
    const baby = await Baby.findOne({ userId: req.userId });
    if (baby) {
      const log = await CryLog.create({
        userId: req.userId,
        babyId: baby._id,
        key: result.key,
        label: result.label,
        emoji: result.emoji,
        confidence: result.confidence,
        secondKey: result.secondKey || undefined,
        secondConfidence: result.secondConfidence == null ? undefined : result.secondConfidence,
        reason: result.reason,
        steps: result.steps,
        redFlag: result.redFlag,
        source: result.source,
        durationMs,
        ts: typeof ts === 'number' ? ts : Date.now(),
      });
      logId = log._id;
    }
  } catch (e) {
    console.error('[cry/analyze] failed to persist log:', e.message);
  }

  res.json({
    result: { ...result, id: logId },
    usage: {
      used: user.cryUsageCount,
      capacity: CRY_DAILY_CAP,
      remaining: Math.max(0, CRY_DAILY_CAP - user.cryUsageCount),
    },
  });
});

exports.feedback = asyncHandler(async (req, res) => {
  const { helpful, correctedLabel } = req.body || {};
  if (typeof helpful !== 'boolean') {
    return res.status(400).json({ error: 'helpful (boolean) is required' });
  }
  if (correctedLabel && !LABELS.includes(correctedLabel)) {
    return res.status(400).json({ error: 'Invalid correctedLabel' });
  }
  const log = await CryLog.findOneAndUpdate(
    { _id: req.params.id, userId: req.userId },
    { feedback: { helpful, correctedLabel: correctedLabel || undefined, at: new Date() } },
    { new: true },
  );
  if (!log) return res.status(404).json({ error: 'Not found' });
  res.json({ ok: true });
});
