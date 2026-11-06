const mongoose = require('mongoose');
const bcrypt = require('bcryptjs');

const userSchema = new mongoose.Schema(
  {
    email: { type: String, unique: true, sparse: true, lowercase: true, trim: true, index: true },
    passwordHash: { type: String },
    phone: { type: String, unique: true, sparse: true, trim: true, index: true },
    provider: { type: String, default: 'email' },
    displayName: { type: String, default: '' },
    avatarUrl: { type: String, default: '' },
    locale: { type: String, default: 'en' },
    blocked: [{ type: mongoose.Schema.Types.ObjectId, ref: 'User' }],
    friends: [{ type: mongoose.Schema.Types.ObjectId, ref: 'User' }],
    groupsJoined: [{ type: String }],
    lastLoginAt: { type: Date },
    role: { type: String, enum: ['user', 'moderator', 'admin'], default: 'user' },
    isBanned: { type: Boolean, default: false },
    bannedAt: { type: Date },
    banReason: { type: String, default: '' },
    passwordResetTokenHash: { type: String },
    passwordResetExpires: { type: Date },
    cryUsageDay: { type: String, default: '' },
    cryUsageCount: { type: Number, default: 0 },
  },
  { timestamps: true },
);

userSchema.methods.setPassword = async function setPassword(plain) {
  if (typeof plain !== 'string' || plain.length < 8) {
    throw new Error('Password must be at least 8 characters.');
  }
  if (!/[A-Za-z]/.test(plain) || !/\d/.test(plain)) {
    throw new Error('Password must contain at least one letter and one number.');
  }
  this.passwordHash = await bcrypt.hash(plain, 12);
};

userSchema.methods.verifyPassword = async function verifyPassword(plain) {
  if (typeof this.passwordHash !== 'string' || !this.passwordHash) return false;
  if (typeof plain !== 'string' || !plain) return false;
  return bcrypt.compare(plain, this.passwordHash);
};

userSchema.methods.toPublic = function toPublic() {
  return {
    id: this._id.toString(),
    email: this.email,
    phone: this.phone,
    provider: this.provider,
    displayName: this.displayName,
    avatarUrl: this.avatarUrl,
    locale: this.locale,
    role: this.role,
    isBanned: this.isBanned,
    bannedAt: this.bannedAt,
    banReason: this.banReason,
    createdAt: this.createdAt,
  };
};

module.exports = mongoose.model('User', userSchema);
