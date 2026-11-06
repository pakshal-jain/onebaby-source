const CrySample = require('../models/CrySample');
const asyncHandler = require('../utils/asyncHandler');

const VALID_LABELS = ['hungry', 'sleepy', 'discomfort', 'burp', 'colic', 'pain', 'overstimulated', 'illness', 'attention', 'teething'];

exports.list = asyncHandler(async (req, res) => {
  const filter = {};
  if (req.query.label) filter.label = req.query.label;
  if (req.query.active === 'true') filter.active = true;
  if (req.query.active === 'false') filter.active = false;
  const samples = await CrySample.find(filter).sort({ label: 1, createdAt: -1 });
  res.json({ samples });
});

exports.get = asyncHandler(async (req, res) => {
  const sample = await CrySample.findById(req.params.id);
  if (!sample) return res.status(404).json({ error: 'Sample not found' });
  res.json({ sample });
});

exports.create = asyncHandler(async (req, res) => {
  const { label, title, audioUrl, description, durationSec, source, active } = req.body;
  if (!label || !VALID_LABELS.includes(label)) return res.status(400).json({ error: `label must be one of: ${VALID_LABELS.join(', ')}` });
  if (!title) return res.status(400).json({ error: 'title is required' });
  if (!audioUrl) return res.status(400).json({ error: 'audioUrl is required' });
  const sample = await CrySample.create({
    label, title, audioUrl,
    description: description || '',
    durationSec: durationSec || null,
    source: source || 'admin-upload',
    active: active !== false,
    uploadedBy: req.user._id,
  });
  res.status(201).json({ sample });
});

exports.update = asyncHandler(async (req, res) => {
  const allowed = ['title', 'description', 'audioUrl', 'durationSec', 'source', 'active', 'label'];
  const patch = {};
  allowed.forEach((k) => { if (req.body[k] !== undefined) patch[k] = req.body[k]; });
  if (patch.label && !VALID_LABELS.includes(patch.label)) return res.status(400).json({ error: 'Invalid label' });
  const sample = await CrySample.findByIdAndUpdate(req.params.id, patch, { new: true });
  if (!sample) return res.status(404).json({ error: 'Sample not found' });
  res.json({ sample });
});

exports.remove = asyncHandler(async (req, res) => {
  const sample = await CrySample.findByIdAndDelete(req.params.id);
  if (!sample) return res.status(404).json({ error: 'Sample not found' });
  res.json({ ok: true });
});

exports.listActive = asyncHandler(async (req, res) => {
  const samples = await CrySample.find({ active: true })
    .select('label title audioUrl durationSec source')
    .sort({ label: 1, createdAt: -1 });

  const byLabel = {};
  samples.forEach((s) => {
    if (!byLabel[s.label]) byLabel[s.label] = s;
  });
  res.json({ samples: Object.values(byLabel) });
});
