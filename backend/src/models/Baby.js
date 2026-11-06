const mongoose = require('mongoose');

const babySchema = new mongoose.Schema(
  {
    userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true, index: true },
    name: { type: String, required: true, trim: true },
    birthDate: { type: String },
    gender: { type: String, enum: ['boy', 'girl', 'other', ''], default: '' },
    height: { type: Number },
    weight: { type: Number },
    head: { type: Number },
    photo: { type: String, default: '' },
    heightTs: { type: Number },
    weightTs: { type: Number },
    headTs: { type: Number },
    isTwin: { type: Boolean, default: null },
    bloodGroup: { type: String, default: null },
  },
  { timestamps: true },
);

module.exports = mongoose.model('Baby', babySchema);
