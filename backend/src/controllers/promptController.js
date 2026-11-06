const Prompt = require('../models/Prompt');
const asyncHandler = require('../utils/asyncHandler');

exports.list = asyncHandler(async (req, res) => {
  const prompts = await Prompt.find().sort({ key: 1 });
  res.json({ prompts });
});

exports.get = asyncHandler(async (req, res) => {
  const prompt = await Prompt.findOne({ key: req.params.key });
  if (!prompt) return res.status(404).json({ error: 'Prompt not found' });
  res.json({ prompt });
});

exports.create = asyncHandler(async (req, res) => {
  const { key, title, body, description, active } = req.body;
  if (!key || !title || !body) return res.status(400).json({ error: 'key, title, and body are required' });
  const existing = await Prompt.findOne({ key });
  if (existing) return res.status(409).json({ error: 'A prompt with that key already exists' });
  const prompt = await Prompt.create({ key, title, body, description, active, updatedBy: req.user._id });
  res.status(201).json({ prompt });
});

exports.update = asyncHandler(async (req, res) => {
  const { title, body, description, active } = req.body;
  const patch = { updatedBy: req.user._id };
  if (title !== undefined) patch.title = title;
  if (body !== undefined) patch.body = body;
  if (description !== undefined) patch.description = description;
  if (active !== undefined) patch.active = active;
  const prompt = await Prompt.findOneAndUpdate({ key: req.params.key }, patch, { new: true });
  if (!prompt) return res.status(404).json({ error: 'Prompt not found' });
  res.json({ prompt });
});

exports.remove = asyncHandler(async (req, res) => {
  const prompt = await Prompt.findOneAndDelete({ key: req.params.key });
  if (!prompt) return res.status(404).json({ error: 'Prompt not found' });
  res.json({ ok: true });
});

exports.getPublic = asyncHandler(async (req, res) => {
  const prompt = await Prompt.findOne({ key: req.params.key, active: true });
  if (!prompt) return res.status(404).json({ error: 'Prompt not found' });
  res.json({ prompt: { key: prompt.key, body: prompt.body } });
});
