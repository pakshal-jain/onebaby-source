const Memory = require('../models/Memory');
const Baby = require('../models/Baby');
const asyncHandler = require('../utils/asyncHandler');
const { fromRequest, toPublic } = require('../utils/memoryShape');

exports.list = asyncHandler(async (req, res) => {
  const memories = await Memory.find({ userId: req.userId }).sort({ ts: -1 }).limit(500).lean();
  res.json({ memories: memories.map(toPublic) });
});

exports.create = asyncHandler(async (req, res) => {
  const { error, value } = fromRequest(req.body);
  if (error) return res.status(400).json({ error });

  let babyId = req.body?.babyId;
  if (!babyId) {
    const baby = await Baby.findOne({ userId: req.userId }).select('_id').lean();
    babyId = baby?._id;
  }
  const m = await Memory.create({ userId: req.userId, babyId, ...value });
  res.status(201).json({ memory: toPublic(m.toObject()) });
});

exports.remove = asyncHandler(async (req, res) => {
  const m = await Memory.findOneAndDelete({ _id: req.params.id, userId: req.userId });
  if (!m) return res.status(404).json({ error: 'Not found' });
  res.json({ ok: true });
});
