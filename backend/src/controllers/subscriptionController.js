
const Subscription = require('../models/Subscription');
const googlePlay = require('../services/googlePlay');
const appStore = require('../services/appStore');
const asyncHandler = require('../utils/asyncHandler');

function planFor(productId) {
  if (productId && productId === process.env.SUB_PRODUCT_ANNUAL) return 'annual';
  if (productId && productId === process.env.SUB_PRODUCT_MONTHLY) return 'monthly';
  return 'unknown';
}

async function isEntitled(userId) {
  const subs = await Subscription.find({
    userId,
    status: { $in: ['active', 'in_grace', 'cancelled'] },
    expiresAt: { $gt: new Date() },
    revokedAt: null,
  });
  return subs.some((s) => s.isEntitled());
}

function subscriptionsEnforced() {
  return process.env.SUBSCRIPTIONS_ENFORCED === '1';
}

const TRIAL_DAYS = parseInt(process.env.TRIAL_DAYS || '5', 10);

function trialInfo(user) {
  if (TRIAL_DAYS <= 0 || !user || !user.createdAt) {
    return { active: false, endsAt: null };
  }
  const endsAt = new Date(new Date(user.createdAt).getTime() + TRIAL_DAYS * 864e5);
  return { active: Date.now() < endsAt.getTime(), endsAt };
}

async function requirePremium(req, res, next) {
  try {
    if (!subscriptionsEnforced()) return next();
    if (!req.user) return res.status(401).json({ error: 'Not signed in' });
    if (trialInfo(req.user).active) return next();
    if (await isEntitled(req.user._id)) return next();
    return res.status(402).json({
      error: 'This feature needs OneBaby Premium.',
      code: 'premium_required',
    });
  } catch (e) {
    next(e);
  }
}

async function upsertFromStore({ userId, platform, token, verified }) {
  const existing = await Subscription.findOne({ purchaseToken: token });
  if (existing && String(existing.userId) !== String(userId)) {
    return { conflict: true };
  }

  const doc = existing || new Subscription({ userId, platform, purchaseToken: token });
  doc.userId = userId;
  doc.platform = platform;
  doc.productId = verified.productId || doc.productId || '';
  doc.plan = planFor(verified.productId);
  doc.status = verified.status;
  doc.expiresAt = verified.expiresAt || null;
  doc.autoRenewing = Boolean(verified.autoRenewing);
  doc.startedAt = verified.startedAt || doc.startedAt || new Date();
  doc.revokedAt = verified.revoked ? new Date() : null;
  doc.lastVerifiedAt = new Date();
  doc.lastPayload = verified.payload;
  await doc.save();
  return { doc };
}

exports.verify = asyncHandler(async (req, res) => {
  const platform = String(req.body.platform || '').toLowerCase();
  const token = String(req.body.purchaseToken || '').trim();
  if (!['android', 'ios'].includes(platform)) {
    return res.status(400).json({ error: 'platform must be android or ios' });
  }
  if (!token) return res.status(400).json({ error: 'purchaseToken is required' });

  let verified;
  try {
    verified =
      platform === 'android'
        ? await googlePlay.verifyPurchase(token)
        : await appStore.verifyTransaction(token);
  } catch (e) {
    console.error('[subscription.verify] store unavailable:', e.message);
    return res.status(503).json({
      error: 'Could not reach the store. Your purchase is safe. Try again shortly.',
      code: 'store_unavailable',
    });
  }

  if (!verified.ok) {
    return res.status(400).json({ error: 'Purchase could not be verified', code: verified.reason });
  }

  const storeKey = platform === 'ios' ? verified.originalTransactionId || token : token;

  const { conflict, doc } = await upsertFromStore({
    userId: req.user._id,
    platform,
    token: storeKey,
    verified,
  });
  if (conflict) {
    return res.status(409).json({
      error: 'This purchase is already attached to another account.',
      code: 'purchase_owned_elsewhere',
    });
  }

  if (platform === 'android' && verified.status === 'active') {
    try {
      await googlePlay.acknowledge(token, verified.productId);
    } catch (e) {
      console.error('[subscription.verify] acknowledge failed:', e.message);
    }
  }

  if (verified.linkedPurchaseToken) {
    await Subscription.updateOne(
      { purchaseToken: verified.linkedPurchaseToken },
      { $set: { status: 'expired', autoRenewing: false } },
    );
  }

  res.json({ subscription: doc.toPublic() });
});

exports.status = asyncHandler(async (req, res) => {
  const subs = await Subscription.find({ userId: req.user._id }).sort({ expiresAt: -1 });
  const paid = subs.some((s) => s.isEntitled());
  const trial = trialInfo(req.user);
  res.json({
    entitled: !subscriptionsEnforced() || paid || trial.active,
    trial: { active: trial.active, endsAt: trial.endsAt },
    enforced: subscriptionsEnforced(),
    products: {
      monthly: process.env.SUB_PRODUCT_MONTHLY || '',
      annual: process.env.SUB_PRODUCT_ANNUAL || '',
    },
    subscriptions: subs.map((s) => s.toPublic()),
  });
});

exports.playWebhook = asyncHandler(async (req, res) => {
  const secret = process.env.PLAY_RTDN_SECRET;
  if (secret && req.query.secret !== secret) {
    return res.status(403).json({ error: 'Forbidden' });
  }
  res.json({ ok: true });

  try {
    const raw = req.body?.message?.data;
    if (!raw) return;
    const notice = JSON.parse(Buffer.from(raw, 'base64').toString('utf8'));
    const sub = notice.subscriptionNotification;
    if (!sub?.purchaseToken) return;

    const existing = await Subscription.findOne({ purchaseToken: sub.purchaseToken });
    if (!existing) return;

    const verified = await googlePlay.verifyPurchase(sub.purchaseToken);
    if (!verified.ok) return;
    await upsertFromStore({
      userId: existing.userId,
      platform: 'android',
      token: sub.purchaseToken,
      verified,
    });
  } catch (e) {
    console.error('[playWebhook]', e.message);
  }
});

exports.appleWebhook = asyncHandler(async (req, res) => {
  res.json({ ok: true });

  try {
    const signed = req.body?.signedPayload;
    if (!signed) return;
    const payload = appStore.verifyJws(signed);
    const txSigned = payload?.data?.signedTransactionInfo;
    if (!txSigned) return;
    const tx = appStore.verifyJws(txSigned);
    const originalId = tx.originalTransactionId;
    if (!originalId) return;

    const existing = await Subscription.findOne({ purchaseToken: originalId });
    if (!existing) return;

    const verified = await appStore.verifyTransaction(originalId);
    if (!verified.ok) return;
    await upsertFromStore({
      userId: existing.userId,
      platform: 'ios',
      token: originalId,
      verified,
    });
  } catch (e) {
    console.error('[appleWebhook]', e.message);
  }
});

module.exports.isEntitled = isEntitled;
module.exports.requirePremium = requirePremium;
module.exports.subscriptionsEnforced = subscriptionsEnforced;
