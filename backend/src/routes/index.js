const router = require('express').Router();
const { requireAuth, requireAdmin } = require('../middleware/auth');

const auth = require('../controllers/authController');
const socialAuth = require('../controllers/socialAuthController');
const baby = require('../controllers/babyController');
const cry = require('../controllers/cryController');
const cryAnalyze = require('../controllers/cryAnalyzeController');
const tracker = require('../controllers/trackerController');
const reminder = require('../controllers/reminderController');
const memory = require('../controllers/memoryController');
const community = require('../controllers/communityController');
const group = require('../controllers/groupController');
const admin = require('../controllers/adminController');
const prompt = require('../controllers/promptController');
const crySample = require('../controllers/crySampleController');
const subscription = require('../controllers/subscriptionController');

const { requirePremium } = subscription;

router.get('/health', (req, res) => res.json({ ok: true, ts: Date.now() }));

router.post('/auth/signup', auth.signup);
router.post('/auth/login', auth.login);
router.post('/auth/forgot-password', auth.forgotPassword);
router.post('/auth/reset-password', auth.resetPassword);
router.post('/auth/social', socialAuth.social);
router.post('/auth/otp/send', socialAuth.otpSend);
router.post('/auth/otp/verify', socialAuth.otpVerify);

router.get('/auth/me', requireAuth, auth.me);
router.patch('/auth/me', requireAuth, auth.updateMe);
router.post('/auth/password', requireAuth, auth.changePassword);
router.delete('/auth/me', requireAuth, auth.deleteMe);

router.get('/baby', requireAuth, baby.getBaby);
router.put('/baby', requireAuth, baby.upsertBaby);
router.delete('/baby', requireAuth, baby.deleteBaby);

router.post('/subscription/webhook/play', subscription.playWebhook);
router.post('/subscription/webhook/apple', subscription.appleWebhook);
router.get('/subscription', requireAuth, subscription.status);
router.post('/subscription/verify', requireAuth, subscription.verify);

router.get('/cry', requireAuth, cry.listCryLogs);
router.post('/cry', requireAuth, cry.createCryLog);
router.post('/cry/analyze', requireAuth, requirePremium, cryAnalyze.analyze);
router.patch('/cry/:id/feedback', requireAuth, cryAnalyze.feedback);
router.delete('/cry/:id', requireAuth, cry.deleteCryLog);

router.get('/tracker', requireAuth, tracker.listEntries);
router.post('/tracker', requireAuth, tracker.createEntry);
router.put('/tracker/:id', requireAuth, tracker.updateEntry);
router.delete('/tracker/:id', requireAuth, tracker.deleteEntry);

router.get('/reminders', requireAuth, reminder.list);
router.post('/reminders', requireAuth, reminder.create);
router.patch('/reminders/:id', requireAuth, reminder.update);
router.delete('/reminders/:id', requireAuth, reminder.remove);

router.get('/memories', requireAuth, memory.list);
router.post('/memories', requireAuth, memory.create);
router.delete('/memories/:id', requireAuth, memory.remove);

router.get('/community', requireAuth, community.list);
router.post('/community', requireAuth, community.send);
router.post('/community/:id/react', requireAuth, community.react);
router.delete('/community/:id', requireAuth, community.remove);
router.post('/community/block/:userId', requireAuth, community.block);
router.delete('/community/block/:userId', requireAuth, community.unblock);
router.post('/community/:id/report', requireAuth, community.report);

router.get('/groups', requireAuth, group.list);
router.post('/groups', requireAuth, group.create);
router.post('/groups/:id/join', requireAuth, group.toggleJoin);

router.get('/prompts/:key', requireAuth, prompt.getPublic);

router.get('/admin/stats', requireAuth, requireAdmin, admin.stats);
router.get('/admin/activity', requireAuth, requireAdmin, admin.recentActivity);
router.get('/admin/analytics', requireAuth, requireAdmin, admin.analytics);
router.get('/admin/groups', requireAuth, requireAdmin, admin.listGroupsAdmin);
router.delete('/admin/groups/:id', requireAuth, requireAdmin, admin.deleteGroup);
router.get('/admin/users', requireAuth, requireAdmin, admin.listUsers);
router.get('/admin/users/export', requireAuth, requireAdmin, admin.exportUsers);
router.get('/admin/users/:id', requireAuth, requireAdmin, admin.getUser);
router.patch('/admin/users/:id/role', requireAuth, requireAdmin, admin.setRole);
router.post('/admin/users/:id/ban', requireAuth, requireAdmin, admin.banUser);
router.post('/admin/users/:id/unban', requireAuth, requireAdmin, admin.unbanUser);
router.delete('/admin/users/:id', requireAuth, requireAdmin, admin.deleteUser);
router.get('/admin/messages', requireAuth, requireAdmin, admin.listMessages);
router.delete('/admin/messages/:id', requireAuth, requireAdmin, admin.deleteMessage);
router.post('/admin/messages/bulk-delete', requireAuth, requireAdmin, admin.bulkDeleteMessages);
router.get('/admin/config', requireAuth, requireAdmin, admin.listConfig);
router.put('/admin/config/:key', requireAuth, requireAdmin, admin.setConfig);
router.delete('/admin/config/:key', requireAuth, requireAdmin, admin.deleteConfig);

router.get('/admin/prompts',       requireAuth, requireAdmin, prompt.list);
router.get('/admin/prompts/:key',  requireAuth, requireAdmin, prompt.get);
router.post('/admin/prompts',      requireAuth, requireAdmin, prompt.create);
router.put('/admin/prompts/:key',  requireAuth, requireAdmin, prompt.update);
router.delete('/admin/prompts/:key', requireAuth, requireAdmin, prompt.remove);

router.get('/admin/cry-samples',       requireAuth, requireAdmin, crySample.list);
router.get('/admin/cry-samples/:id',   requireAuth, requireAdmin, crySample.get);
router.post('/admin/cry-samples',      requireAuth, requireAdmin, crySample.create);
router.patch('/admin/cry-samples/:id', requireAuth, requireAdmin, crySample.update);
router.delete('/admin/cry-samples/:id', requireAuth, requireAdmin, crySample.remove);

router.get('/cry-samples/active', requireAuth, crySample.listActive);

router.get('/app/config/hidden-tools', admin.getHiddenTools);

router.get('/app/config/tools', admin.getToolsConfig);

router.get('/app/config/version', admin.getAppVersionConfig);

module.exports = router;
