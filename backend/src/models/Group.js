const mongoose = require('mongoose');

const groupSchema = new mongoose.Schema(
  {
    createdBy: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
    name: { type: String, required: true, trim: true, maxlength: 60 },
    emoji: { type: String, default: '💬', maxlength: 4 },
    desc: { type: String, default: '', maxlength: 200 },
    members: [{ type: mongoose.Schema.Types.ObjectId, ref: 'User' }],
  },
  { timestamps: true },
);

module.exports = mongoose.model('Group', groupSchema);
