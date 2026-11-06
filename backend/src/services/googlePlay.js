
const crypto = require('crypto');

const TOKEN_URL = 'https://oauth2.googleapis.com/token';
const SCOPE = 'https://www.googleapis.com/auth/androidpublisher';

let _token = null;
let _tokenExp = 0;

function serviceAccount() {
  const raw = process.env.GOOGLE_PLAY_SERVICE_ACCOUNT_JSON;
  if (!raw) throw new Error('GOOGLE_PLAY_SERVICE_ACCOUNT_JSON not set');
  let sa;
  try {
    sa = JSON.parse(raw);
  } catch (e) {
    throw new Error('GOOGLE_PLAY_SERVICE_ACCOUNT_JSON is not valid JSON');
  }
  if (!sa.client_email || !sa.private_key) {
    throw new Error('Service account JSON missing client_email/private_key');
  }
  return sa;
}

function b64url(input) {
  return Buffer.from(input).toString('base64url');
}

async function accessToken() {
  if (_token && Date.now() < _tokenExp - 60_000) return _token;

  const sa = serviceAccount();
  const now = Math.floor(Date.now() / 1000);
  const header = b64url(JSON.stringify({ alg: 'RS256', typ: 'JWT' }));
  const claims = b64url(
    JSON.stringify({
      iss: sa.client_email,
      scope: SCOPE,
      aud: TOKEN_URL,
      iat: now,
      exp: now + 3600,
    }),
  );
  const signature = crypto
    .createSign('RSA-SHA256')
    .update(`${header}.${claims}`)
    .sign(sa.private_key.replace(/\\n/g, '\n'), 'base64url');

  const res = await fetch(TOKEN_URL, {
    method: 'POST',
    headers: { 'content-type': 'application/x-www-form-urlencoded' },
    body: new URLSearchParams({
      grant_type: 'urn:ietf:params:oauth:grant-type:jwt-bearer',
      assertion: `${header}.${claims}.${signature}`,
    }),
  });
  const data = await res.json().catch(() => ({}));
  if (!res.ok || !data.access_token) {
    throw new Error(`Play auth failed: ${data.error_description || res.status}`);
  }
  _token = data.access_token;
  _tokenExp = Date.now() + (data.expires_in || 3600) * 1000;
  return _token;
}

const STATE_MAP = {
  SUBSCRIPTION_STATE_ACTIVE: 'active',
  SUBSCRIPTION_STATE_IN_GRACE_PERIOD: 'in_grace',
  SUBSCRIPTION_STATE_ON_HOLD: 'on_hold',
  SUBSCRIPTION_STATE_PAUSED: 'paused',
  SUBSCRIPTION_STATE_CANCELED: 'cancelled',
  SUBSCRIPTION_STATE_EXPIRED: 'expired',
  SUBSCRIPTION_STATE_PENDING: 'expired',
  SUBSCRIPTION_STATE_UNSPECIFIED: 'expired',
};

async function verifyPurchase(purchaseToken) {
  const pkg = process.env.ANDROID_PACKAGE_NAME;
  if (!pkg) throw new Error('ANDROID_PACKAGE_NAME not set');

  const token = await accessToken();
  const url =
    `https://androidpublisher.googleapis.com/androidpublisher/v3/applications/` +
    `${encodeURIComponent(pkg)}/purchases/subscriptionsv2/tokens/` +
    `${encodeURIComponent(purchaseToken)}`;

  const res = await fetch(url, { headers: { authorization: `Bearer ${token}` } });
  const data = await res.json().catch(() => ({}));

  if (res.status === 400 || res.status === 404) {
    return { ok: false, reason: 'unknown_token', payload: data };
  }
  if (!res.ok) {
    throw new Error(`Play verify failed: ${data?.error?.message || res.status}`);
  }

  const line = (data.lineItems || [])[0] || {};
  const status = STATE_MAP[data.subscriptionState] || 'expired';
  const revoked = Boolean(data.canceledStateContext?.systemInitiatedCancellation) &&
    status === 'expired';

  return {
    ok: true,
    status,
    productId: line.productId || '',
    expiresAt: line.expiryTime ? new Date(line.expiryTime) : null,
    startedAt: data.startTime ? new Date(data.startTime) : null,
    autoRenewing: Boolean(line.autoRenewingPlan?.autoRenewEnabled),
    revoked,
    linkedPurchaseToken: data.linkedPurchaseToken || null,
    payload: data,
  };
}

async function acknowledge(purchaseToken, productId) {
  const pkg = process.env.ANDROID_PACKAGE_NAME;
  const token = await accessToken();
  const url =
    `https://androidpublisher.googleapis.com/androidpublisher/v3/applications/` +
    `${encodeURIComponent(pkg)}/purchases/subscriptions/` +
    `${encodeURIComponent(productId)}/tokens/${encodeURIComponent(purchaseToken)}:acknowledge`;
  const res = await fetch(url, {
    method: 'POST',
    headers: { authorization: `Bearer ${token}`, 'content-type': 'application/json' },
    body: '{}',
  });
  if (!res.ok && res.status !== 400) {
    const data = await res.json().catch(() => ({}));
    throw new Error(`Play acknowledge failed: ${data?.error?.message || res.status}`);
  }
}

module.exports = { verifyPurchase, acknowledge };
