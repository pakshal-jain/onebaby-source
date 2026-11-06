const express = require('express');
const helmet = require('helmet');
const cors = require('cors');
const compression = require('compression');
const morgan = require('morgan');
const rateLimit = require('express-rate-limit');
const path = require('path');

const env = require('./config/env');
const routes = require('./routes');
const { notFound, errorHandler } = require('./middleware/errorHandler');

const app = express();

app.set('trust proxy', 1);
app.use(helmet());
app.use(compression());
app.use(express.json({ limit: '1mb' }));
app.use(express.urlencoded({ extended: true }));

app.use(
  cors({
    origin: env.corsOrigin === '*' ? true : env.corsOrigin.split(',').map((s) => s.trim()),
    credentials: true,
  }),
);

if (env.nodeEnv !== 'test') {
  app.use(morgan(env.nodeEnv === 'production' ? 'combined' : 'dev'));
}

const authLimiter = rateLimit({
  windowMs: 15 * 60 * 1000,
  max: 20,
  standardHeaders: true,
  legacyHeaders: false,
  message: { error: 'Too many auth attempts. Please try again in 15 minutes.' },
});
app.use('/api/auth/login', authLimiter);
app.use('/api/auth/signup', authLimiter);
app.use('/api/auth/forgot-password', authLimiter);
app.use('/api/auth/reset-password', authLimiter);
app.use('/api/auth/social', authLimiter);
app.use('/api/auth/otp/verify', authLimiter);

const otpSendLimiter = rateLimit({
  windowMs: 15 * 60 * 1000,
  max: 5,
  standardHeaders: true,
  legacyHeaders: false,
  message: { error: 'Too many OTP requests. Please try again in 15 minutes.' },
});
app.use('/api/auth/otp/send', otpSendLimiter);

const cryWriteLimiter = rateLimit({
  windowMs: 60 * 1000,
  max: 5,
  standardHeaders: true,
  legacyHeaders: false,
  message: { error: 'Too many cry analyses. Please wait a minute and try again.' },
});
app.use(['/api/cry'], (req, res, next) => {
  if (req.method === 'POST') return cryWriteLimiter(req, res, next);
  next();
});

const writeLimiter = rateLimit({
  windowMs: 60 * 1000,
  max: 60,
  standardHeaders: true,
  legacyHeaders: false,
  message: { error: 'You are sending requests too fast. Please slow down.' },
});
app.use(['/api/tracker', '/api/community', '/api/reminders', '/api/memories', '/api/baby'], (req, res, next) => {
  if (req.method === 'GET') return next();
  return writeLimiter(req, res, next);
});

app.use('/assets', express.static(path.join(__dirname, '../admin/assets')));

app.get('/admin-panel', (req, res, next) => {
  res.setHeader('Content-Security-Policy',
    "default-src 'self'; " +
    "script-src 'self' 'unsafe-inline'; " +
    "style-src 'self' 'unsafe-inline' https://fonts.googleapis.com; " +
    "font-src 'self' https://fonts.gstatic.com; " +
    "connect-src 'self'; " +
    "img-src 'self' data:; " +
    "object-src 'none'; " +
    "base-uri 'none'; " +
    "form-action 'self'; " +
    "frame-ancestors 'none';"
  );
  res.sendFile(path.join(__dirname, '../admin/panel.html'));
});

app.get(['/privacy', '/privacy-policy', '/privacy.html'], (req, res) => {
  res.setHeader('Content-Security-Policy', "default-src 'self'; style-src 'self' 'unsafe-inline'; img-src 'self' data:;");
  res.sendFile(path.join(__dirname, '../admin/privacy.html'));
});
app.get(['/terms', '/terms-and-conditions', '/terms.html'], (req, res) => {
  res.setHeader('Content-Security-Policy', "default-src 'self'; style-src 'self' 'unsafe-inline'; img-src 'self' data:;");
  res.sendFile(path.join(__dirname, '../admin/terms.html'));
});
app.get(['/delete-account', '/account-deletion', '/delete-account.html'], (req, res) => {
  res.setHeader('Content-Security-Policy', "default-src 'self'; style-src 'self' 'unsafe-inline'; img-src 'self' data:;");
  res.sendFile(path.join(__dirname, '../admin/delete-account.html'));
});

app.use('/api', routes);

app.use(notFound);
app.use(errorHandler);

module.exports = app;
