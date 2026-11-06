require('dotenv').config();

const required = ['MONGO_URI', 'JWT_SECRET'];
const missing = required.filter((k) => !process.env[k]);

if (missing.length && process.env.NODE_ENV === 'production') {
  console.error(`[env] missing required vars: ${missing.join(', ')}`);
  process.exit(1);
}

const cryModel = process.env.CRY_MODEL || 'gpt-audio-mini';
const KNOWN_TEXT_ONLY = /^(gpt-4o-mini|gpt-4o|gpt-4|gpt-3\.5|o1|o3)/i;
if (KNOWN_TEXT_ONLY.test(cryModel) && !/audio/i.test(cryModel)) {
  console.error(
    `[env] WARNING: CRY_MODEL="${cryModel}" looks like a TEXT-ONLY model. ` +
      'Cry analysis sends input_audio and will fail with 502 on every request. ' +
      'Set CRY_MODEL to an audio-capable model (e.g. gpt-audio-mini).',
  );
}

module.exports = {
  port: parseInt(process.env.PORT || '4000', 10),
  nodeEnv: process.env.NODE_ENV || 'development',
  mongoUri: process.env.MONGO_URI || 'mongodb://127.0.0.1:27017/obaby',
  jwtSecret: process.env.JWT_SECRET || 'dev-only-secret-change-me',
  jwtExpiresIn: process.env.JWT_EXPIRES_IN || '30d',
  corsOrigin: process.env.CORS_ORIGIN || '*',
  openaiApiKey: process.env.OPENAI_API_KEY || '',
  cryModel,
};
