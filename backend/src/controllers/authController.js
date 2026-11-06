const crypto = require('crypto');
const User = require('../models/User');
const Baby = require('../models/Baby');
const CryLog = require('../models/CryLog');
const TrackerEntry = require('../models/TrackerEntry');
const Reminder = require('../models/Reminder');
const Memory = require('../models/Memory');
const CommunityMessage = require('../models/CommunityMessage');
const { signToken } = require('../middleware/auth');
const asyncHandler = require('../utils/asyncHandler');

exports.signup = asyncHandler(async (req, res) => {
  const { email, password, displayName } = req.body;
  if (!email || !password) return res.status(400).json({ error: 'email and password are required' });

  const existing = await User.findOne({ email: email.toLowerCase().trim() });
  if (existing) return res.status(409).json({ error: 'Email already registered' });

  const user = new User({ email, displayName: displayName || '' });
  try {
    await user.setPassword(password);
  } catch (e) {
    return res.status(400).json({ error: e.message });
  }
  user.lastLoginAt = new Date();
  await user.save();

  res.status(201).json({ token: signToken(user), user: user.toPublic() });
});

exports.login = asyncHandler(async (req, res) => {
  const { email, password } = req.body;
  if (!email || !password) return res.status(400).json({ error: 'email and password are required' });

  const user = await User.findOne({ email: email.toLowerCase().trim() });
  if (!user) return res.status(401).json({ error: 'Invalid credentials' });

  const ok = await user.verifyPassword(password);
  if (!ok) return res.status(401).json({ error: 'Invalid credentials' });

  user.lastLoginAt = new Date();
  await user.save();
  res.json({ token: signToken(user), user: user.toPublic() });
});

exports.me = asyncHandler(async (req, res) => {
  res.json({ user: req.user.toPublic() });
});

exports.updateMe = asyncHandler(async (req, res) => {
  const { displayName, avatarUrl, locale } = req.body;
  if (displayName !== undefined) req.user.displayName = displayName;
  if (avatarUrl !== undefined) req.user.avatarUrl = avatarUrl;
  if (locale !== undefined) req.user.locale = locale;
  await req.user.save();
  res.json({ user: req.user.toPublic() });
});

exports.changePassword = asyncHandler(async (req, res) => {
  const { current, next } = req.body;
  if (!current || !next) return res.status(400).json({ error: 'current and next are required' });
  const ok = await req.user.verifyPassword(current);
  if (!ok) return res.status(401).json({ error: 'Current password is wrong' });
  await req.user.setPassword(next);
  await req.user.save();
  res.json({ ok: true });
});

exports.deleteMe = asyncHandler(async (req, res) => {
  const hasPassword =
    typeof req.user.passwordHash === 'string' && req.user.passwordHash.length > 0;
  if (hasPassword) {
    const { password } = req.body || {};
    if (!password) return res.status(400).json({ error: 'password is required to confirm deletion' });
    const ok = await req.user.verifyPassword(password);
    if (!ok) return res.status(401).json({ error: 'Password incorrect' });
  }

  const uid = req.user._id;

  await Promise.all([
    Baby.deleteMany({ userId: uid }),
    CryLog.deleteMany({ userId: uid }),
    TrackerEntry.deleteMany({ userId: uid }),
    Reminder.deleteMany({ userId: uid }),
    Memory.deleteMany({ userId: uid }),
    CommunityMessage.updateMany(
      { userId: uid },
      { $set: { email: '[deleted]', authorName: '' }, $unset: { userId: 1 } },
    ),
  ]);

  await User.findByIdAndDelete(uid);

  res.json({ ok: true, message: 'Account and all associated data have been deleted.' });
});

exports.forgotPassword = asyncHandler(async (req, res) => {
  const { email } = req.body;
  if (!email) return res.status(400).json({ error: 'email is required' });

  const user = await User.findOne({ email: email.toLowerCase().trim() });
  if (user) {
    const raw = crypto.randomBytes(32).toString('hex');
    user.passwordResetTokenHash = crypto.createHash('sha256').update(raw).digest('hex');
    user.passwordResetExpires = new Date(Date.now() + 60 * 60 * 1000);
    await user.save();

    if (process.env.NODE_ENV !== 'production') {
      return res.json({ ok: true, devToken: raw, expiresIn: '1 hour' });
    }
  }

  res.json({ ok: true, message: 'If an account exists for that email, a reset link has been sent.' });
});

exports.resetPassword = asyncHandler(async (req, res) => {
  const { token, password } = req.body;
  if (!token || !password) return res.status(400).json({ error: 'token and password are required' });

  const tokenHash = crypto.createHash('sha256').update(token).digest('hex');
  const user = await User.findOne({
    passwordResetTokenHash: tokenHash,
    passwordResetExpires: { $gt: new Date() },
  });
  if (!user) return res.status(400).json({ error: 'Invalid or expired reset token' });

  await user.setPassword(password);
  user.passwordResetTokenHash = undefined;
  user.passwordResetExpires = undefined;
  await user.save();

  res.json({ ok: true, message: 'Password updated. Please sign in.' });
});
