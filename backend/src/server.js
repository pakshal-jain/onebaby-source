const app = require('./app');
const env = require('./config/env');
const { connect } = require('./config/db');

async function main() {
  await connect();
  app.listen(env.port, () => {
    console.log(`[obaby-api] listening on http://localhost:${env.port}  (${env.nodeEnv})`);
  });
}

main().catch((e) => {
  console.error('[obaby-api] failed to start:', e);
  process.exit(1);
});
