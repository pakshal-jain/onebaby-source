const mongoose = require('mongoose');

const subscriptionSchema = new mongoose.Schema(
  {
    userId: {
      type: mongoose.Schema.Types.ObjectId,
      ref: 'User',
      required: true,
      index: true,
    },
    platform: { type: String, enum: ['android', 'ios'], required: true },

    productId: { type: String, required: true },
    plan: { type: String, enum: ['monthly', 'annual', 'unknown'], default: 'unknown' },

    purchaseToken: { type: String, required: true, unique: true, index: true },

    status: {
      type: String,
      enum: ['active', 'in_grace', 'on_hold', 'paused', 'cancelled', 'expired', 'revoked'],
      default: 'expired',
      index: true,
    },
    expiresAt: { type: Date, index: true },
    autoRenewing: { type: Boolean, default: false },

    revokedAt: { type: Date },

    startedAt: { type: Date },
    lastVerifiedAt: { type: Date },
    lastPayload: { type: mongoose.Schema.Types.Mixed },
  },
  { timestamps: true },
);

subscriptionSchema.index({ userId: 1, status: 1, expiresAt: -1 });

subscriptionSchema.methods.isEntitled = function isEntitled(now = new Date()) {
  if (this.revokedAt) return false;
  if (!['active', 'in_grace', 'cancelled'].includes(this.status)) return false;
  return Boolean(this.expiresAt && this.expiresAt > now);
};

subscriptionSchema.methods.toPublic = function toPublic() {
  return {
    platform: this.platform,
    productId: this.productId,
    plan: this.plan,
    status: this.status,
    expiresAt: this.expiresAt,
    autoRenewing: this.autoRenewing,
    entitled: this.isEntitled(),
  };
};

module.exports = mongoose.model('Subscription', subscriptionSchema);
