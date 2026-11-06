const mongoose = require('mongoose');
const CommunityMessage = require('../models/CommunityMessage');
const User = require('../models/User');
const asyncHandler = require('../utils/asyncHandler');
const { isObjectionable } = require('../utils/contentFilter');

const { COMMUNITY_CATEGORIES, AUTO_HIDE_REPORTS } = CommunityMessage;
const MAX_TEXT = 2000;

function displayNameFor(user) {
  const dn = (user?.displayName || '').trim();
  if (dn) return dn.slice(0, 40);
  const email = (user?.email || '').trim();
  const at = email.indexOf('@');
  if (at > 0) return email.slice(0, at).slice(0, 40);
  return '';
}

function toPublic(msg, viewerId) {
  const likes = msg.likes || [];
  const ownerId = msg.userId ? String(msg.userId) : '';
  let name = msg.authorName || '';
  if (!name && msg.email && msg.email !== '[deleted]') {
    const at = msg.email.indexOf('@');
    name = at > 0 ? msg.email.slice(0, at) : '';
  }
  return {
    _id: String(msg._id),
    userId: ownerId,
    name,
    text: msg.text,
    category: msg.category || COMMUNITY_CATEGORIES[0],
    createdAt: msg.createdAt,
    likesCount: likes.length,
    liked: !!viewerId && likes.some((u) => String(u) === String(viewerId)),
    mine: !!viewerId && ownerId !== '' && ownerId === String(viewerId),
  };
}

exports.list = asyncHandler(async (req, res) => {
  const room = typeof req.query.room === 'string' && req.query.room ? req.query.room : 'global';
  const parsedLimit = parseInt(req.query.limit || '120', 10);
  const limit = Number.isFinite(parsedLimit) && parsedLimit > 0 ? Math.min(parsedLimit, 200) : 120;
  const beforeRaw = req.query.before ? parseInt(req.query.before, 10) : null;
  if (beforeRaw !== null && isNaN(beforeRaw)) return res.status(400).json({ error: 'Invalid before timestamp' });

  const filter = { room, hidden: { $ne: true } };
  if (beforeRaw) filter.createdAt = { $lt: new Date(beforeRaw) };
  if (req.query.category) {
    if (!COMMUNITY_CATEGORIES.includes(req.query.category)) {
      return res.status(400).json({ error: 'Invalid category' });
    }
    filter.category = req.query.category;
  }
  const blocked = req.user.blocked || [];
  if (blocked.length) filter.userId = { $nin: blocked };

  const messages = await CommunityMessage.find(filter).sort({ createdAt: -1 }).limit(limit).lean();
  res.json({
    messages: messages
      .filter((m) => !isObjectionable(m.text))
      .map((m) => toPublic(m, req.userId)),
  });
});

exports.send = asyncHandler(async (req, res) => {
  const { text, room, category } = req.body || {};
  const clean = typeof text === 'string' ? text.trim() : '';
  if (!clean) return res.status(400).json({ error: 'text is required' });
  if (clean.length > MAX_TEXT) {
    return res.status(400).json({ error: `text must be ${MAX_TEXT} characters or fewer` });
  }
  if (isObjectionable(clean)) {
    return res.status(400).json({
      error: 'This post contains language that is not allowed in the community.',
      code: 'objectionable_content',
    });
  }
  let cat = COMMUNITY_CATEGORIES[0];
  if (category !== undefined && category !== null && category !== '') {
    if (!COMMUNITY_CATEGORIES.includes(category)) return res.status(400).json({ error: 'Invalid category' });
    cat = category;
  }
  const msg = await CommunityMessage.create({
    room: typeof room === 'string' && room ? room : 'global',
    category: cat,
    userId: req.userId,
    email: req.user.email,
    authorName: displayNameFor(req.user),
    text: clean,
  });
  res.status(201).json({ message: toPublic(msg.toObject(), req.userId) });
});

exports.react = asyncHandler(async (req, res) => {
  const { type } = req.body || {};
  if (!['like', 'dislike'].includes(type)) {
    return res.status(400).json({ error: 'type must be like or dislike' });
  }
  const field = type === 'like' ? 'likes' : 'dislikes';
  const before = await CommunityMessage.findById(req.params.id).select('likes dislikes hidden').lean();
  if (!before || before.hidden) return res.status(404).json({ error: 'Not found' });
  const has = (before[field] || []).some((u) => String(u) === String(req.userId));
  const update = has
    ? { $pull: { [field]: req.userId } }
    : { $addToSet: { [field]: req.userId } };
  const msg = await CommunityMessage.findByIdAndUpdate(req.params.id, update, { new: true }).lean();
  res.json({ message: toPublic(msg, req.userId) });
});

exports.remove = asyncHandler(async (req, res) => {
  const msg = await CommunityMessage.findById(req.params.id);
  if (!msg) return res.status(404).json({ error: 'Not found' });
  const isOwner = !!msg.userId && String(msg.userId) === String(req.userId);
  const isModerator = ['admin', 'moderator'].includes(req.user.role);
  if (!isOwner && !isModerator) return res.status(403).json({ error: 'Not your message' });
  await msg.deleteOne();
  res.json({ ok: true });
});

exports.report = asyncHandler(async (req, res) => {
  const reason = typeof req.body?.reason === 'string' ? req.body.reason.trim().slice(0, 200) : '';
  const msg = await CommunityMessage.findById(req.params.id).select('userId reports hidden');
  if (!msg) return res.status(404).json({ error: 'Not found' });
  if (msg.userId && String(msg.userId) === String(req.userId)) {
    return res.status(400).json({ error: 'You cannot report your own post' });
  }
  const already = (msg.reports || []).some((r) => String(r.userId) === String(req.userId));
  if (!already) {
    msg.reports.push({ userId: req.userId, reason });
    if (msg.reports.length >= AUTO_HIDE_REPORTS) msg.hidden = true;
    await msg.save();
  }
  res.json({ ok: true });
});

exports.block = asyncHandler(async (req, res) => {
  const target = req.params.userId;
  if (!mongoose.isValidObjectId(target)) return res.status(400).json({ error: 'Invalid userId' });
  if (String(target) === String(req.userId)) return res.status(400).json({ error: 'You cannot block yourself' });
  await User.updateOne({ _id: req.userId }, { $addToSet: { blocked: target } });
  res.json({ ok: true });
});

exports.unblock = asyncHandler(async (req, res) => {
  const target = req.params.userId;
  if (!mongoose.isValidObjectId(target)) return res.status(400).json({ error: 'Invalid userId' });
  await User.updateOne({ _id: req.userId }, { $pull: { blocked: target } });
  res.json({ ok: true });
});
