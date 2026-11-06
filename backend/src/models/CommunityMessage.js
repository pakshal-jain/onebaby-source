const mongoose = require('mongoose');

const COMMUNITY_CATEGORIES = ['0–3 months', '3–6 months', '6–12 months', 'Sleep'];

const AUTO_HIDE_REPORTS = 3;

const communityMessageSchema = new mongoose.Schema(
  {
    room: { type: String, required: true, default: 'global', index: true },
    category: {
      type: String,
      enum: COMMUNITY_CATEGORIES,
      default: COMMUNITY_CATEGORIES[0],
      index: true,
    },
    userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User' },
    email: { type: String },
    authorName: { type: String, default: '' },
    text: { type: String, required: true, trim: true, maxlength: 2000 },
    replyTo: {
      id: String,
      text: String,
      email: String,
    },
    likes: [{ type: mongoose.Schema.Types.ObjectId, ref: 'User' }],
    dislikes: [{ type: mongoose.Schema.Types.ObjectId, ref: 'User' }],
    reports: [
      {
        userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User' },
        reason: { type: String, default: '', maxlength: 200 },
        at: { type: Date, default: Date.now },
        _id: false,
      },
    ],
    hidden: { type: Boolean, default: false, index: true },
  },
  { timestamps: true },
);

communityMessageSchema.index({ room: 1, createdAt: -1 });

module.exports = mongoose.model('CommunityMessage', communityMessageSchema);
module.exports.COMMUNITY_CATEGORIES = COMMUNITY_CATEGORIES;
module.exports.AUTO_HIDE_REPORTS = AUTO_HIDE_REPORTS;
