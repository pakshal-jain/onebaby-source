const mongoose = require('mongoose');

const memorySchema = new mongoose.Schema(
  {
    userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true, index: true },
    babyId: { type: mongoose.Schema.Types.ObjectId, ref: 'Baby' },
    uri: { type: String, default: '' },
    title: { type: String, default: '', maxlength: 200 },
    caption: { type: String, default: '', maxlength: 2000 },
    babyAge: { type: String, default: '', maxlength: 80 },
    ts: { type: Number, required: true },
  },
  { timestamps: true },
);

memorySchema.index({ userId: 1, ts: -1 });

module.exports = mongoose.model('Memory', memorySchema);
