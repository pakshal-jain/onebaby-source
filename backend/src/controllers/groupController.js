const Group = require('../models/Group');
const asyncHandler = require('../utils/asyncHandler');

exports.list = asyncHandler(async (req, res) => {
  const groups = await Group.find({}).sort({ createdAt: -1 }).limit(200);
  res.json({ groups });
});

exports.create = asyncHandler(async (req, res) => {
  const { name, emoji, desc } = req.body;
  if (!name) return res.status(400).json({ error: 'name is required' });
  const group = await Group.create({
    createdBy: req.userId,
    name, emoji: emoji || '💬', desc: desc || '',
    members: [req.userId],
  });
  res.status(201).json({ group });
});

exports.toggleJoin = asyncHandler(async (req, res) => {
  const before = await Group.findById(req.params.id).select('members').lean();
  if (!before) return res.status(404).json({ error: 'Not found' });
  const has = before.members.some((u) => u.equals(req.userId));
  const update = has
    ? { $pull: { members: req.userId } }
    : { $addToSet: { members: req.userId } };
  const group = await Group.findByIdAndUpdate(req.params.id, update, { new: true });
  res.json({ group, joined: !has });
});
