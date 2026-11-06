const User = require('../models/User');
const Baby = require('../models/Baby');
const CommunityMessage = require('../models/CommunityMessage');
const CryLog = require('../models/CryLog');
const TrackerEntry = require('../models/TrackerEntry');
const Reminder = require('../models/Reminder');
const Memory = require('../models/Memory');
const asyncHandler = require('../utils/asyncHandler');

exports.stats = asyncHandler(async (req, res) => {
  const [totalUsers, bannedUsers, totalMessages, recentUsers, totalCryLogs, totalTracker, totalGroups, activeSamples] = await Promise.all([
    User.countDocuments(),
    User.countDocuments({ isBanned: true }),
    CommunityMessage.countDocuments(),
    User.countDocuments({ createdAt: { $gte: new Date(Date.now() - 7 * 24 * 3600 * 1000) } }),
    CryLog.countDocuments(),
    TrackerEntry.countDocuments(),
    require('../models/Group').countDocuments(),
    require('../models/CrySample').countDocuments({ active: true }),
  ]);
  res.json({ totalUsers, bannedUsers, totalMessages, recentUsers, newThisWeek: recentUsers, totalCryLogs, totalTracker, totalGroups, activeSamples });
});

exports.recentActivity = asyncHandler(async (req, res) => {
  const [recentUsers, recentMessages] = await Promise.all([
    User.find().sort({ createdAt: -1 }).limit(5).select('email displayName createdAt role'),
    require('../models/CommunityMessage').find().sort({ createdAt: -1 }).limit(5).select('email text room createdAt'),
  ]);
  res.json({ recentUsers, recentMessages });
});

exports.analytics = asyncHandler(async (req, res) => {
  const cryBreakdown = await CryLog.aggregate([
    { $group: { _id: '$key', count: { $sum: 1 } } },
    { $sort: { count: -1 } }
  ]);

  const sevenDaysAgo = new Date(Date.now() - 7 * 24 * 3600 * 1000);
  const userGrowth = await User.aggregate([
    { $match: { createdAt: { $gte: sevenDaysAgo } } },
    { $group: {
      _id: { $dateToString: { format: '%Y-%m-%d', date: '$createdAt' } },
      count: { $sum: 1 }
    }},
    { $sort: { _id: 1 } }
  ]);

  const topUsers = await CryLog.aggregate([
    { $group: { _id: '$userId', count: { $sum: 1 } } },
    { $sort: { count: -1 } },
    { $limit: 5 },
    { $lookup: { from: 'users', localField: '_id', foreignField: '_id', as: 'user' } },
    { $unwind: { path: '$user', preserveNullAndEmpty: true } },
    { $project: { count: 1, email: '$user.email', displayName: '$user.displayName' } }
  ]);

  res.json({ cryBreakdown, userGrowth, topUsers });
});

exports.listGroupsAdmin = asyncHandler(async (req, res) => {
  const Group = require('../models/Group');
  const groups = await Group.find().sort({ createdAt: -1 }).lean();
  res.json({ groups });
});

exports.deleteGroup = asyncHandler(async (req, res) => {
  const Group = require('../models/Group');
  const g = await Group.findByIdAndDelete(req.params.id);
  if (!g) return res.status(404).json({ error: 'Not found' });
  res.json({ ok: true });
});

exports.listUsers = asyncHandler(async (req, res) => {
  const page = Math.max(1, parseInt(req.query.page || '1'));
  const limit = Math.min(50, parseInt(req.query.limit || '20'));
  const filter = {};
  if (req.query.search) {
    const escaped = req.query.search.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
    filter.email = { $regex: escaped, $options: 'i' };
  }
  if (req.query.role) filter.role = req.query.role;
  if (req.query.banned === 'true') filter.isBanned = true;
  if (req.query.banned === 'false') filter.isBanned = false;
  const [users, total] = await Promise.all([
    User.find(filter).select('-passwordHash').sort({ createdAt: -1 }).skip((page - 1) * limit).limit(limit),
    User.countDocuments(filter),
  ]);
  const pages = Math.ceil(total / limit);
  res.json({ users: users.map(u => u.toPublic()), total, page, pages, hasMore: page < pages });
});

exports.getUser = asyncHandler(async (req, res) => {
  const user = await User.findById(req.params.id).select('-passwordHash');
  if (!user) return res.status(404).json({ error: 'User not found' });
  res.json({ user: user.toPublic() });
});

async function wouldOrphanAdmins(targetId) {
  const target = await User.findById(targetId).select('role isBanned').lean();
  if (!target || target.role !== 'admin' || target.isBanned) return false;
  const remaining = await User.countDocuments({
    role: 'admin',
    isBanned: false,
    _id: { $ne: targetId },
  });
  return remaining === 0;
}

const LAST_ADMIN_ERROR =
  'This is the last admin account. Promote another admin first, ' +
  'otherwise nobody will be able to administer the app.';

exports.setRole = asyncHandler(async (req, res) => {
  const { role } = req.body;
  if (!['user', 'moderator', 'admin'].includes(role)) return res.status(400).json({ error: 'Invalid role' });
  if (req.params.id === req.user._id.toString() && role !== 'admin') {
    return res.status(400).json({ error: 'Cannot change your own admin role' });
  }
  if (role !== 'admin' && await wouldOrphanAdmins(req.params.id)) {
    return res.status(400).json({ error: LAST_ADMIN_ERROR });
  }
  const user = await User.findByIdAndUpdate(req.params.id, { role }, { new: true });
  if (!user) return res.status(404).json({ error: 'User not found' });
  res.json({ user: user.toPublic() });
});

exports.banUser = asyncHandler(async (req, res) => {
  const { reason = '' } = req.body;
  if (req.params.id === req.user._id.toString()) return res.status(400).json({ error: 'Cannot ban yourself' });
  if (await wouldOrphanAdmins(req.params.id)) {
    return res.status(400).json({ error: LAST_ADMIN_ERROR });
  }
  const user = await User.findByIdAndUpdate(
    req.params.id,
    { isBanned: true, bannedAt: new Date(), banReason: reason },
    { new: true }
  );
  if (!user) return res.status(404).json({ error: 'User not found' });
  res.json({ user: user.toPublic() });
});

exports.unbanUser = asyncHandler(async (req, res) => {
  const user = await User.findByIdAndUpdate(
    req.params.id,
    { isBanned: false, banReason: '', $unset: { bannedAt: 1 } },
    { new: true }
  );
  if (!user) return res.status(404).json({ error: 'User not found' });
  res.json({ user: user.toPublic() });
});

exports.deleteUser = asyncHandler(async (req, res) => {
  if (req.params.id === req.user._id.toString()) return res.status(400).json({ error: 'Cannot delete yourself' });
  if (await wouldOrphanAdmins(req.params.id)) {
    return res.status(400).json({ error: LAST_ADMIN_ERROR });
  }
  const uid = req.params.id;
  await Promise.all([
    User.findByIdAndDelete(uid),
    Baby.deleteOne({ userId: uid }),
    CommunityMessage.deleteMany({ userId: uid }),
    CryLog.deleteMany({ userId: uid }),
    TrackerEntry.deleteMany({ userId: uid }),
    Reminder.deleteMany({ userId: uid }),
    Memory.deleteMany({ userId: uid }),
  ]);
  res.json({ ok: true });
});

exports.listMessages = asyncHandler(async (req, res) => {
  const page = Math.max(1, parseInt(req.query.page || '1'));
  const limit = Math.min(100, parseInt(req.query.limit || '40'));
  const filter = {};
  if (req.query.room) filter.room = req.query.room;
  if (req.query.userId) filter.userId = req.query.userId;
  const [messages, total] = await Promise.all([
    CommunityMessage.find(filter).sort({ createdAt: -1 }).skip((page - 1) * limit).limit(limit),
    CommunityMessage.countDocuments(filter),
  ]);
  const pages = Math.ceil(total / limit);
  res.json({ messages, total, page, pages, hasMore: page < pages });
});

exports.deleteMessage = asyncHandler(async (req, res) => {
  const msg = await CommunityMessage.findByIdAndDelete(req.params.id);
  if (!msg) return res.status(404).json({ error: 'Not found' });
  res.json({ ok: true });
});

exports.bulkDeleteMessages = asyncHandler(async (req, res) => {
  const { ids } = req.body;
  if (!Array.isArray(ids) || ids.length === 0) return res.status(400).json({ error: 'ids array required' });
  const result = await CommunityMessage.deleteMany({ _id: { $in: ids } });
  res.json({ deleted: result.deletedCount });
});

exports.exportUsers = asyncHandler(async (req, res) => {
  const users = await User.find().select('-passwordHash').sort({ createdAt: -1 }).lean();
  const header = 'id,email,displayName,role,banned,createdAt';
  const rows = users.map(u => [
    u._id, u.email || '', u.displayName || '', u.role || 'user',
    u.isBanned ? 'yes' : 'no',
    u.createdAt ? new Date(u.createdAt).toISOString() : '',
  ].map(v => `"${String(v).replace(/"/g, '""')}"`).join(','));
  const csv = [header, ...rows].join('\n');
  res.setHeader('Content-Type', 'text/csv');
  res.setHeader('Content-Disposition', 'attachment; filename="obaby-users.csv"');
  res.send(csv);
});

exports.getAppVersionConfig = asyncHandler(async (req, res) => {
  const num = (v, d) => {
    const n = parseInt(v, 10);
    return Number.isFinite(n) && n >= 0 ? n : d;
  };
  res.json({
    minBuild: num(process.env.APP_MIN_BUILD, 0),
    latestBuild: num(process.env.APP_LATEST_BUILD, 0),
    storeUrl:
      process.env.APP_STORE_URL ||
      'https://play.google.com/store/apps/details?id=com.onebaby.app',
    message: process.env.APP_UPDATE_MESSAGE || '',
  });
});

exports.getHiddenTools = asyncHandler(async (req, res) => {
  const Prompt = require('../models/Prompt');
  const item = await Prompt.findOne({ key: 'config_hidden_tools' }).lean();
  let hiddenTools = [];
  if (item?.body) {
    try { hiddenTools = JSON.parse(item.body); } catch {}
  }
  res.json({ hiddenTools });
});

exports.getToolsConfig = asyncHandler(async (req, res) => {
  const Prompt = require('../models/Prompt');
  const [hiddenItem, customItem] = await Promise.all([
    Prompt.findOne({ key: 'config_hidden_tools' }).lean(),
    Prompt.findOne({ key: 'config_tool_customizations' }).lean(),
  ]);
  let hiddenTools = [];
  let customizations = {};
  if (hiddenItem?.body) { try { hiddenTools = JSON.parse(hiddenItem.body); } catch {} }
  if (customItem?.body) { try { customizations = JSON.parse(customItem.body); } catch {} }
  res.json({ hiddenTools, customizations });
});

exports.listConfig = asyncHandler(async (req, res) => {
  const Prompt = require('../models/Prompt');
  const items = await Prompt.find({ key: /^config_/ }).sort({ key: 1 }).lean();
  res.json({ config: items });
});

exports.setConfig = asyncHandler(async (req, res) => {
  const { body, description } = req.body;
  const key = `config_${req.params.key.replace(/^config_/, '')}`;
  const Prompt = require('../models/Prompt');
  const item = await Prompt.findOneAndUpdate(
    { key },
    { key, body: body || '', description: description || '', active: true, updatedAt: new Date() },
    { upsert: true, new: true }
  );
  res.json({ config: item });
});

exports.deleteConfig = asyncHandler(async (req, res) => {
  const key = `config_${req.params.key.replace(/^config_/, '')}`;
  const Prompt = require('../models/Prompt');
  await Prompt.deleteOne({ key });
  res.json({ ok: true });
});
