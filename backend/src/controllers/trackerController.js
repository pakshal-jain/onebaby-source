const TrackerEntry = require('../models/TrackerEntry');
const Baby = require('../models/Baby');
const asyncHandler = require('../utils/asyncHandler');
const { isEntitled, subscriptionsEnforced } = require('./subscriptionController');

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

exports.createEntry = asyncHandler(async (req, res) => {
  const { type, label, emoji, payload, ts, babyId } = req.body;
  if (!type || !ts) return res.status(400).json({ error: 'type and ts are required' });

  const resolvedBabyId = await resolveBabyId(req.userId, babyId);

  const entry = await TrackerEntry.create({
    userId: req.userId,
    babyId: resolvedBabyId,
    type, label, emoji, payload, ts,
  });
  res.status(201).json({ entry });
});

const FREE_HISTORY_DAYS = parseInt(process.env.FREE_HISTORY_DAYS || '7', 10);

exports.listEntries = asyncHandler(async (req, res) => {
  const limit = Math.min(parseInt(req.query.limit || '100', 10), 500);
  const filter = { userId: req.userId };
  if (req.query.type) filter.type = req.query.type;

  const range = {};
  if (req.query.since) {
    const sinceVal = parseInt(req.query.since, 10);
    if (isNaN(sinceVal)) return res.status(400).json({ error: 'Invalid since timestamp' });
    range.$gte = sinceVal;
  }
  if (req.query.until) {
    const untilVal = parseInt(req.query.until, 10);
    if (isNaN(untilVal)) return res.status(400).json({ error: 'Invalid until timestamp' });
    range.$lt = untilVal;
  }

  let clamped = false;
  if (subscriptionsEnforced()) {
    const entitled = await isEntitled(req.userId);
    if (!entitled) {
      const floor = Date.now() - FREE_HISTORY_DAYS * 86400 * 1000;
      range.$gte = Math.max(range.$gte ?? floor, floor);
      clamped = true;
    }
  }

  if (Object.keys(range).length) filter.ts = range;

  const entries = await TrackerEntry.find(filter).sort({ ts: -1 }).limit(limit);
  res.json({
    entries,
    historyWindowDays: clamped ? FREE_HISTORY_DAYS : null,
  });
});

exports.updateEntry = asyncHandler(async (req, res) => {
  const { type, label, emoji, payload, ts } = req.body || {};

  const patch = {};
  if (type !== undefined) {
    if (typeof type !== 'string' || !type.trim()) {
      return res.status(400).json({ error: 'type must be a non-empty string' });
    }
    patch.type = type;
  }
  if (label !== undefined) patch.label = label;
  if (emoji !== undefined) patch.emoji = emoji;
  if (payload !== undefined) patch.payload = payload;
  if (ts !== undefined) {
    const tsNum = Number(ts);
    if (!Number.isFinite(tsNum) || tsNum <= 0) {
      return res.status(400).json({ error: 'ts must be a positive epoch-ms number' });
    }
    if (tsNum > Date.now() + 24 * 3600 * 1000) {
      return res.status(400).json({ error: 'ts cannot be in the future' });
    }
    patch.ts = tsNum;
  }

  if (Object.keys(patch).length === 0) {
    return res.status(400).json({ error: 'No updatable fields supplied' });
  }

  const entry = await TrackerEntry.findOneAndUpdate(
    { _id: req.params.id, userId: req.userId },
    { $set: patch },
    { new: true, runValidators: true },
  );
  if (!entry) return res.status(404).json({ error: 'Not found' });
  res.json({ entry });
});

exports.deleteEntry = asyncHandler(async (req, res) => {
  const entry = await TrackerEntry.findOneAndDelete({ _id: req.params.id, userId: req.userId });
  if (!entry) return res.status(404).json({ error: 'Not found' });
  res.json({ ok: true });
});
