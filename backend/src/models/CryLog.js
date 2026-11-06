const mongoose = require('mongoose');

const cryLogSchema = new mongoose.Schema(
  {
    userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true, index: true },
    babyId: { type: mongoose.Schema.Types.ObjectId, ref: 'Baby', required: true },
    key: {
      type: String,
      enum: [
        'hungry', 'sleepy', 'pain_discomfort', 'attention', 'uncertain',
        'discomfort', 'burp', 'colic', 'pain', 'overstimulated', 'illness', 'teething',
      ],
      required: true,
    },
    label: String,
    emoji: String,
    confidence: { type: Number, min: 0, max: 1 },
    secondKey: String,
    secondConfidence: { type: Number, min: 0, max: 1 },
    reason: { type: String, default: '' },
    steps: { type: [String], default: [] },
    redFlag: { type: Boolean, default: false },
    feedback: {
      helpful: Boolean,
      correctedLabel: String,
      at: Date,
    },
    source: { type: String, default: 'unknown' },
    durationMs: Number,
    ts: { type: Number, required: true },
  },
  { timestamps: true },
);

cryLogSchema.index({ userId: 1, ts: -1 });

module.exports = mongoose.model('CryLog', cryLogSchema);
