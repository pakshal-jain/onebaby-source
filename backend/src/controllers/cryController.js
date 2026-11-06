const CryLog = require('../models/CryLog');
const Baby = require('../models/Baby');
const User = require('../models/User');
const asyncHandler = require('../utils/asyncHandler');

const CRY_DAILY_CAP = parseInt(process.env.CRY_DAILY_CAP || '20', 10);

function todayKey() {
  const d = new Date();
  return d.toISOString().slice(0, 10);
}

async function resolveBabyId(userId, supplied) {
  if (supplied) {
    const baby = await Baby.findOne({ _id: supplied, userId });
    if (!baby) throw Object.assign(new Error('Baby not found'), { status: 403 });
    return baby._id;
  }
  let baby = await Baby.findOne({ userId });
  if (!baby) {
    baby = await Baby.create({ userId, name: 'Baby' });
  }
  return baby._id;
}

exports.createCryLog = asyncHandler(async (req, res) => {
  const { key, label, emoji, confidence, source, durationMs, ts, babyId } = req.body;
  if (!key || !ts) return res.status(400).json({ error: 'key and ts are required' });

  const day = todayKey();
  const user = req.user;
  if (user.cryUsageDay !== day) {
    user.cryUsageDay = day;
    user.cryUsageCount = 0;
  }
  if (user.cryUsageCount >= CRY_DAILY_CAP) {
    return res.status(429).json({
      error: `Daily cry analysis limit reached (${CRY_DAILY_CAP}). Try again tomorrow.`,
      remaining: 0,
      capacity: CRY_DAILY_CAP,
      resetAt: new Date(new Date().setUTCHours(24, 0, 0, 0)).toISOString(),
    });
  }
  user.cryUsageCount += 1;
  await user.save();

  const resolvedBabyId = await resolveBabyId(req.userId, babyId);

  const log = await CryLog.create({
    userId: req.userId,
    babyId: resolvedBabyId,
    key, label, emoji, confidence, source, durationMs, ts,
  });
  res.status(201).json({
    log,
    usage: { used: user.cryUsageCount, capacity: CRY_DAILY_CAP, remaining: CRY_DAILY_CAP - user.cryUsageCount },
  });
});

exports.listCryLogs = asyncHandler(async (req, res) => {
  const limit = Math.min(parseInt(req.query.limit || '50', 10), 200);
  const beforeRaw = req.query.before ? parseInt(req.query.before, 10) : null;
  if (beforeRaw !== null && isNaN(beforeRaw)) return res.status(400).json({ error: 'Invalid before timestamp' });
  const filter = { userId: req.userId };
  if (beforeRaw) filter.ts = { $lt: beforeRaw };
  const logs = await CryLog.find(filter).sort({ ts: -1 }).limit(limit);
  res.json({ logs });
});

exports.deleteCryLog = asyncHandler(async (req, res) => {
  const log = await CryLog.findOneAndDelete({ _id: req.params.id, userId: req.userId });
  if (!log) return res.status(404).json({ error: 'Not found' });
  res.json({ ok: true });
});
