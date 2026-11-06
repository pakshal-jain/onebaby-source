const Baby = require('../models/Baby');
const asyncHandler = require('../utils/asyncHandler');

exports.upsertBaby = asyncHandler(async (req, res) => {
  const {
    name, birthDate, gender, height, weight, head, photo, heightTs, weightTs, headTs,
    isTwin, bloodGroup,
  } = req.body;
  if (!name) return res.status(400).json({ error: 'name is required' });

  const baby = await Baby.findOneAndUpdate(
    { userId: req.userId },
    {
      userId: req.userId,
      name,
      birthDate,
      gender: gender || '',
      height,
      weight,
      head,
      photo: photo || '',
      heightTs,
      weightTs,
      headTs,
      isTwin: typeof isTwin === 'boolean' ? isTwin : null,
      bloodGroup: bloodGroup || null,
    },
    { new: true, upsert: true, setDefaultsOnInsert: true },
  );
  res.json({ baby });
});

exports.getBaby = asyncHandler(async (req, res) => {
  const baby = await Baby.findOne({ userId: req.userId });
  if (!baby) return res.status(404).json({ error: 'No baby on file' });
  res.json({ baby });
});

exports.deleteBaby = asyncHandler(async (req, res) => {
  await Baby.deleteOne({ userId: req.userId });
  res.json({ ok: true });
});
