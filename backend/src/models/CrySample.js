const mongoose = require('mongoose');

const crySampleSchema = new mongoose.Schema(
  {
    label: {
      type: String,
      enum: ['hungry', 'sleepy', 'discomfort', 'burp', 'colic', 'pain', 'overstimulated', 'illness', 'attention', 'teething'],
      required: true,
      index: true,
    },
    title: { type: String, required: true, trim: true },
    description: { type: String, default: '' },
    audioUrl: { type: String, required: true },
    durationSec: { type: Number },
    source: { type: String, default: 'admin-upload' },
    active: { type: Boolean, default: true, index: true },
    uploadedBy: { type: mongoose.Schema.Types.ObjectId, ref: 'User' },
  },
  { timestamps: true },
);

crySampleSchema.index({ label: 1, active: 1 });

module.exports = mongoose.model('CrySample', crySampleSchema);
