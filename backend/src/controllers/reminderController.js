const Reminder = require('../models/Reminder');
const asyncHandler = require('../utils/asyncHandler');

exports.list = asyncHandler(async (req, res) => {
  const reminders = await Reminder.find({ userId: req.userId }).sort({ createdAt: -1 });
  res.json({ reminders });
});

exports.create = asyncHandler(async (req, res) => {
  const { title, time, repeat, notes } = req.body;
  if (!title || !time) return res.status(400).json({ error: 'title and time are required' });
  const reminder = await Reminder.create({
    userId: req.userId,
    title, time,
    repeat: repeat || 'none',
    notes: notes || '',
  });
  res.status(201).json({ reminder });
});

exports.update = asyncHandler(async (req, res) => {
  const { title, time, done, repeat, notes } = req.body;
  const reminder = await Reminder.findOneAndUpdate(
    { _id: req.params.id, userId: req.userId },
    { $set: { ...(title !== undefined && { title }), ...(time !== undefined && { time }),
              ...(done !== undefined && { done }), ...(repeat !== undefined && { repeat }),
              ...(notes !== undefined && { notes }) } },
    { new: true },
  );
  if (!reminder) return res.status(404).json({ error: 'Not found' });
  res.json({ reminder });
});

exports.remove = asyncHandler(async (req, res) => {
  const r = await Reminder.findOneAndDelete({ _id: req.params.id, userId: req.userId });
  if (!r) return res.status(404).json({ error: 'Not found' });
  res.json({ ok: true });
});
