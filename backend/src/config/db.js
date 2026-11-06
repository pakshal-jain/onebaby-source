const mongoose = require('mongoose');
const env = require('./env');

mongoose.set('strictQuery', true);

async function connect() {
  await mongoose.connect(env.mongoUri, {
    serverSelectionTimeoutMS: 8000,
  });
  console.log(`[mongo] connected to ${redact(env.mongoUri)}`);
}

function redact(uri) {
  return uri.replace(/(mongodb\+srv?:\/\/)([^:]+):([^@]+)@/, '$1***:***@');
}

module.exports = { connect };
