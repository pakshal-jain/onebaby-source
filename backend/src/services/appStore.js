
const crypto = require('crypto');
const jwt = require('jsonwebtoken');

const PROD_BASE = 'https://api.storekit.itunes.apple.com';
const SANDBOX_BASE = 'https://api.storekit-sandbox.itunes.apple.com';

const APPLE_ROOT_G3_SPKI_SHA256 =
  'AGSs/N0Zg9d1aSHqjXTv0kEdBB4bLdxYRq7bwPZDNK4=';

function baseUrl() {
  return process.env.APPLE_IAP_SANDBOX === '1' ? SANDBOX_BASE : PROD_BASE;
}

function privateKey() {
  const key = process.env.APPLE_IAP_PRIVATE_KEY;
  if (!key) throw new Error('APPLE_IAP_PRIVATE_KEY not set');
  return key.replace(/\\n/g, '\n');
}

function authToken() {
  const keyId = process.env.APPLE_IAP_KEY_ID;
  const issuerId = process.env.APPLE_IAP_ISSUER_ID;
  const bundleId = process.env.APPLE_BUNDLE_ID_IAP;
  if (!keyId || !issuerId || !bundleId) {
    throw new Error('Apple IAP key id / issuer id / bundle id not set');
  }
  const now = Math.floor(Date.now() / 1000);
  return jwt.sign(
    {
      iss: issuerId,
      iat: now,
      exp: now + 1800,
      aud: 'appstoreconnect-v1',
      bid: bundleId,
    },
    privateKey(),
    { algorithm: 'ES256', keyid: keyId },
  );
}

function derToPem(b64der, label) {
  const body = b64der.match(/.{1,64}/g).join('\n');
  return `-----BEGIN ${label}-----\n${body}\n-----END ${label}-----\n`;
}

function verifyJws(signed) {
  const decoded = jwt.decode(signed, { complete: true });
  if (!decoded) throw new Error('Malformed Apple JWS');

  const x5c = decoded.header?.x5c;
  if (!Array.isArray(x5c) || x5c.length < 2) {
    throw new Error('Apple JWS missing certificate chain');
  }

  const certs = x5c.map((c) => new crypto.X509Certificate(derToPem(c, 'CERTIFICATE')));

  const root = certs[certs.length - 1];
  const rootSpki = crypto
    .createHash('sha256')
    .update(root.publicKey.export({ type: 'spki', format: 'der' }))
    .digest('base64');
  if (rootSpki !== APPLE_ROOT_G3_SPKI_SHA256) {
    throw new Error('Apple JWS root certificate is not Apple Root CA - G3');
  }

  const now = new Date();
  for (let i = 0; i < certs.length; i += 1) {
    const cert = certs[i];
    if (new Date(cert.validFrom) > now || new Date(cert.validTo) < now) {
      throw new Error('Apple JWS certificate out of validity window');
    }
    const issuer = certs[i + 1];
    if (issuer && !cert.verify(issuer.publicKey)) {
      throw new Error('Apple JWS certificate chain does not verify');
    }
  }

  return jwt.verify(signed, certs[0].publicKey, { algorithms: ['ES256'] });
}

const STATUS_MAP = {
  1: 'active',
  2: 'expired',
  3: 'in_grace',
  4: 'in_grace',
  5: 'revoked',
};

async function verifyTransaction(transactionId) {
  const url = `${baseUrl()}/inApps/v1/subscriptions/${encodeURIComponent(transactionId)}`;
  const res = await fetch(url, {
    headers: { authorization: `Bearer ${authToken()}` },
  });

  if (res.status === 404) return { ok: false, reason: 'unknown_transaction' };
  if (!res.ok) {
    const body = await res.text().catch(() => '');
    throw new Error(`Apple verify failed: ${res.status} ${body.slice(0, 200)}`);
  }

  const data = await res.json();
  const item = (data.data || [])[0]?.lastTransactions?.[0];
  if (!item) return { ok: false, reason: 'no_transaction' };

  const tx = verifyJws(item.signedTransactionInfo);
  const renewal = item.signedRenewalInfo ? verifyJws(item.signedRenewalInfo) : {};

  if (tx.bundleId && tx.bundleId !== process.env.APPLE_BUNDLE_ID_IAP) {
    return { ok: false, reason: 'bundle_mismatch' };
  }

  const status = STATUS_MAP[item.status] || 'expired';
  return {
    ok: true,
    status: tx.revocationDate ? 'revoked' : status,
    productId: tx.productId || '',
    expiresAt: tx.expiresDate ? new Date(tx.expiresDate) : null,
    startedAt: tx.originalPurchaseDate ? new Date(tx.originalPurchaseDate) : null,
    autoRenewing: renewal.autoRenewStatus === 1,
    revoked: Boolean(tx.revocationDate),
    originalTransactionId: tx.originalTransactionId || transactionId,
    payload: { transaction: tx, renewal },
  };
}

module.exports = { verifyTransaction, verifyJws };
