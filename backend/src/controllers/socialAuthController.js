
const crypto = require('crypto');
const jwt = require('jsonwebtoken');
const env = require('../config/env');
const User = require('../models/User');
const { signToken } = require('../middleware/auth');
const asyncHandler = require('../utils/asyncHandler');

async function verifyGoogleToken(idToken) {
  const res = await fetch(
    `https://oauth2.googleapis.com/tokeninfo?id_token=${encodeURIComponent(idToken)}`,
  );
  if (!res.ok) throw new Error('Google token rejected');
  const p = await res.json();

  const allowed = (process.env.GOOGLE_CLIENT_IDS || '')
    .split(',')
    .map((s) => s.trim())
    .filter(Boolean);
  if (allowed.length && !allowed.includes(p.aud)) {
    throw new Error('Google token audience mismatch');
  }
  if (p.email_verified !== 'true' && p.email_verified !== true) {
    throw new Error('Google email not verified');
  }
  if (Number(p.exp) * 1000 < Date.now()) throw new Error('Google token expired');

  return {
    email: String(p.email).toLowerCase().trim(),
    name: p.name || '',
    avatar: p.picture || '',
  };
}

let _appleKeys = null;
let _appleKeysAt = 0;

async function appleKeyFor(kid) {
  if (!_appleKeys || Date.now() - _appleKeysAt > 3600_000) {
    const res = await fetch('https://appleid.apple.com/auth/keys');
    if (!res.ok) throw new Error('Could not fetch Apple keys');
    _appleKeys = (await res.json()).keys;
    _appleKeysAt = Date.now();
  }
  const jwk = _appleKeys.find((k) => k.kid === kid);
  if (!jwk) throw new Error('Apple key not found');
  return crypto
    .createPublicKey({ key: jwk, format: 'jwk' })
    .export({ type: 'spki', format: 'pem' });
}

async function verifyAppleToken(identityToken) {
  const decoded = jwt.decode(identityToken, { complete: true });
  if (!decoded) throw new Error('Malformed Apple token');
  const pem = await appleKeyFor(decoded.header.kid);
  const p = jwt.verify(identityToken, pem, {
    algorithms: ['RS256'],
    issuer: 'https://appleid.apple.com',
    audience: process.env.APPLE_BUNDLE_ID || undefined,
  });
  const email = (p.email || `${p.sub}@privaterelay.appleid.com`).toLowerCase();
  return { email, name: '', avatar: '', appleSub: p.sub };
}

exports.social = asyncHandler(async (req, res) => {
  const { provider, idToken, displayName } = req.body;
  if (!provider || !idToken) {
    return res.status(400).json({ error: 'provider and idToken are required' });
  }

  let info;
  try {
    if (provider === 'google') info = await verifyGoogleToken(idToken);
    else if (provider === 'apple') info = await verifyAppleToken(idToken);
    else return res.status(400).json({ error: 'Unknown provider' });
  } catch (e) {
    return res.status(401).json({ error: 'Sign-in could not be verified' });
  }

  let user = await User.findOne({ email: info.email });
  if (!user) {
    user = new User({
      email: info.email,
      displayName: displayName || info.name || '',
      avatarUrl: info.avatar || '',
      provider,
    });
  }
  if (user.isBanned) return res.status(403).json({ error: 'Account is banned' });
  user.lastLoginAt = new Date();
  await user.save();
  res.json({ token: signToken(user), user: user.toPublic() });
});

const MC_BASE = 'https://cpaas.messagecentral.com';
let _mcToken = null;
let _mcTokenAt = 0;

async function mcAuthToken() {
  if (_mcToken && Date.now() - _mcTokenAt < 6 * 24 * 3600_000) return _mcToken;
  const cid = process.env.MC_CUSTOMER_ID;
  const key = process.env.MC_KEY;
  if (!cid || !key) throw new Error('Message Central not configured');
  const res = await fetch(
    `${MC_BASE}/auth/v1/authentication/token?customerId=${encodeURIComponent(cid)}` +
      `&key=${encodeURIComponent(key)}&scope=NEW&country=91`,
    { headers: { accept: '*/*' } },
  );
  if (!res.ok) throw new Error('Message Central auth failed');
  const data = await res.json();
  if (!data.token) throw new Error('Message Central auth failed');
  _mcToken = data.token;
  _mcTokenAt = Date.now();
  return _mcToken;
}

function normalisePhone(raw, countryCode) {
  const digits = String(raw || '').replace(/\D/g, '');
  const cc = String(countryCode || '91').replace(/\D/g, '');
  if (!digits || digits.length < 6 || digits.length > 14) return null;
  return { cc, number: digits, e164: `+${cc}${digits}` };
}

const MSG91_BASE = 'https://control.msg91.com/api/v5';

function msg91Configured() {
  return Boolean(process.env.MSG91_AUTHKEY && process.env.MSG91_TEMPLATE_ID);
}

function msg91Mobile(p) {
  return `${p.cc}${p.number}`;
}

async function msg91Send(p) {
  if (!msg91Configured()) throw new Error('MSG91 not configured');
  const params = new URLSearchParams({
    template_id: process.env.MSG91_TEMPLATE_ID,
    mobile: msg91Mobile(p),
    otp_expiry: process.env.MSG91_OTP_EXPIRY || '10',
    otp_length: '6',
  });
  const res = await fetch(`${MSG91_BASE}/otp?${params.toString()}`, {
    method: 'POST',
    headers: { authkey: process.env.MSG91_AUTHKEY, accept: 'application/json' },
  });
  const data = await res.json().catch(() => ({}));
  if (!res.ok || data?.type !== 'success') {
    throw new Error(`MSG91 send failed: ${data?.message || res.status}`);
  }
  return String(data.request_id || data.message || '');
}

async function msg91Verify(e164, code) {
  if (!msg91Configured()) throw new Error('MSG91 not configured');
  const params = new URLSearchParams({
    otp: String(code),
    mobile: String(e164).replace(/^\+/, ''),
  });
  const res = await fetch(`${MSG91_BASE}/otp/verify?${params.toString()}`, {
    headers: { authkey: process.env.MSG91_AUTHKEY, accept: 'application/json' },
  });
  const data = await res.json().catch(() => ({}));
  if (data?.type === 'success') return true;
  const msg = String(data?.message || '').toLowerCase();
  if (msg.includes('otp not match') || msg.includes('invalid') || msg.includes('expire')) {
    return false;
  }
  if (!res.ok) throw new Error(`MSG91 verify unavailable: ${res.status}`);
  return false;
}

const VID_TTL_MS = 15 * 60 * 1000;

function vidSignature(body) {
  return crypto.createHmac('sha256', env.jwtSecret).update(body).digest('base64url');
}

function sealVerification({ provider, providerId, e164 }) {
  const body = Buffer.from(
    JSON.stringify({
      v: 2,
      provider,
      providerId: String(providerId || ''),
      e164,
      exp: Date.now() + VID_TTL_MS,
    }),
  ).toString('base64url');
  return `${body}.${vidSignature(body)}`;
}

function openVerification(ticket) {
  const [body, sig] = String(ticket || '').split('.');
  if (!body || !sig) return null;

  const expected = vidSignature(body);
  if (sig.length !== expected.length) return null;
  if (!crypto.timingSafeEqual(Buffer.from(sig), Buffer.from(expected))) return null;

  let claims;
  try {
    claims = JSON.parse(Buffer.from(body, 'base64url').toString('utf8'));
  } catch (e) {
    return null;
  }
  if (!claims.e164) return null;
  if (!Number.isFinite(claims.exp) || claims.exp < Date.now()) return null;

  if (claims.v === 1) {
    if (!claims.mcId) return null;
    return { provider: 'mc', providerId: String(claims.mcId), e164: String(claims.e164) };
  }
  if (claims.v !== 2 || !claims.provider) return null;
  return {
    provider: String(claims.provider),
    providerId: String(claims.providerId || ''),
    e164: String(claims.e164),
  };
}

const REVIEWER_PHONE = '9999999999';
const REVIEWER_OTP = '122100';
const REVIEWER_VERIFICATION_ID = 'reviewer-fixed-otp';

exports.otpSend = asyncHandler(async (req, res) => {
  const p = normalisePhone(req.body.phone, req.body.countryCode);
  if (!p) return res.status(400).json({ error: 'Enter a valid phone number' });

  if (p.number === REVIEWER_PHONE) {
    return res.json({ verificationId: REVIEWER_VERIFICATION_ID });
  }

  if (msg91Configured()) {
    try {
      const requestId = await msg91Send(p);
      return res.json({
        verificationId: sealVerification({
          provider: 'msg91',
          providerId: requestId,
          e164: p.e164,
        }),
      });
    } catch (e) {
      console.error('[otpSend] MSG91 failed, falling back to Message Central:', e.message);
    }
  }

  let token;
  try {
    token = await mcAuthToken();
  } catch (e) {
    return res.status(503).json({ error: 'OTP service unavailable. Try again later.' });
  }

  const r = await fetch(
    `${MC_BASE}/verification/v3/send?countryCode=${p.cc}&flowType=SMS&mobileNumber=${p.number}` +
      '&otpLength=6',
    { method: 'POST', headers: { authToken: token } },
  );
  const data = await r.json().catch(() => ({}));
  const verificationId = data?.data?.verificationId;
  if (!r.ok || !verificationId) {
    return res.status(502).json({ error: 'Could not send OTP. Check the number and try again.' });
  }
  res.json({
    verificationId: sealVerification({
      provider: 'mc',
      providerId: verificationId,
      e164: p.e164,
    }),
  });
});

exports.otpVerify = asyncHandler(async (req, res) => {
  const { verificationId, code, displayName } = req.body;
  const p = normalisePhone(req.body.phone, req.body.countryCode);
  if (!p || !verificationId || !code) {
    return res.status(400).json({ error: 'phone, verificationId and code are required' });
  }

  let verifiedE164;

  const isReviewer = p.number === REVIEWER_PHONE;
  if (isReviewer) {
    if (verificationId !== REVIEWER_VERIFICATION_ID || String(code) !== REVIEWER_OTP) {
      return res.status(401).json({ error: 'Incorrect or expired code' });
    }
    verifiedE164 = p.e164;
  } else {
    const ticket = openVerification(verificationId);
    if (!ticket) {
      return res.status(401).json({ error: 'Incorrect or expired code' });
    }
    if (ticket.e164 !== p.e164) {
      return res.status(401).json({ error: 'Incorrect or expired code' });
    }

    if (ticket.provider === 'msg91') {
      let ok;
      try {
        ok = await msg91Verify(ticket.e164, code);
      } catch (e) {
        console.error('[otpVerify] MSG91 unavailable:', e.message);
        return res.status(503).json({ error: 'OTP service unavailable. Try again later.' });
      }
      if (!ok) return res.status(401).json({ error: 'Incorrect or expired code' });
    } else {
      let token;
      try {
        token = await mcAuthToken();
      } catch (e) {
        return res.status(503).json({ error: 'OTP service unavailable. Try again later.' });
      }

      const r = await fetch(
        `${MC_BASE}/verification/v3/validateOtp?verificationId=${encodeURIComponent(ticket.providerId)}` +
          `&code=${encodeURIComponent(code)}`,
        { headers: { authToken: token } },
      );
      const data = await r.json().catch(() => ({}));
      const status = data?.data?.verificationStatus;
      if (!r.ok || status !== 'VERIFICATION_COMPLETED') {
        return res.status(401).json({ error: 'Incorrect or expired code' });
      }
    }
    verifiedE164 = ticket.e164;
  }

  let user = await User.findOne({ phone: verifiedE164 });
  if (!user) {
    user = new User({
      phone: verifiedE164,
      displayName: displayName || '',
      provider: 'phone',
    });
  }

  if (isReviewer && user.role !== 'user') {
    const otherAdmins = await User.countDocuments({
      role: 'admin',
      _id: { $ne: user._id },
    });
    if (otherAdmins === 0) {
      console.error(
        '[otpVerify] reviewer phone resolves to the only admin account ' +
          `(${user._id}); refusing login. Create a second admin, then move ` +
          'the reviewer number to a dedicated non-admin account.',
      );
      return res.status(503).json({ error: 'This test account is not available. Contact support.' });
    }
    user.role = 'user';
  }

  if (user.isBanned) return res.status(403).json({ error: 'Account is banned' });
  user.lastLoginAt = new Date();
  await user.save();
  res.json({ token: signToken(user), user: user.toPublic() });
});
