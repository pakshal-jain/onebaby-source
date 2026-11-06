const mongoose = require('mongoose');

const reminderSchema = new mongoose.Schema(
  {
    userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true, index: true },
    title: { type: String, required: true, trim: true },
    time: { type: String, required: true },
    done: { type: Boolean, default: false },
    repeat: { type: String, enum: ['none', 'daily', 'weekly'], default: 'none' },
    notes: { type: String, default: '' },
  },
  { timestamps: true },
);

module.exports = mongoose.model('Reminder', reminderSchema);
