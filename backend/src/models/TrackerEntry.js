const mongoose = require('mongoose');

const trackerEntrySchema = new mongoose.Schema(
  {
    userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true, index: true },
    babyId: { type: mongoose.Schema.Types.ObjectId, ref: 'Baby', required: true },
    type: { type: String, required: true, lowercase: true, trim: true },
    label: String,
    emoji: String,
    payload: { type: mongoose.Schema.Types.Mixed },
    ts: { type: Number, required: true },
  },
  { timestamps: true },
);

trackerEntrySchema.index({ userId: 1, type: 1, ts: -1 });

module.exports = mongoose.model('TrackerEntry', trackerEntrySchema);
