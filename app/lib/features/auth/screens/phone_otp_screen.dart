
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../auth_provider.dart';
import '../baby_provider.dart';
import '../../../core/models/baby.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/designer_tokens.dart';
import '../../../shared/widgets/screen_bg.dart';
import '../../../l10n/generated/app_localizations.dart';

class PhoneOtpScreen extends ConsumerStatefulWidget {
  const PhoneOtpScreen({super.key});

  @override
  ConsumerState<PhoneOtpScreen> createState() => _PhoneOtpScreenState();
}

class _PhoneOtpScreenState extends ConsumerState<PhoneOtpScreen> {
  final _phoneCtrl = TextEditingController();
  final _otpCtrl = TextEditingController();
  final _phoneFocus = FocusNode();
  final _otpFocus = FocusNode();

  bool _sending = false;
  bool _verifying = false;
  String? _verificationId;
  String _sentTo = '';
  int _resendIn = 0;
  Timer? _resendTimer;

  static Color get _brown => td(const Color(0xFF3A2A24), const Color(0xFFF2E9DF));
  static const _caramel = Color(0xFFA88560);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _verificationId == null) _phoneFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    _phoneCtrl.dispose();
    _otpCtrl.dispose();
    _phoneFocus.dispose();
    _otpFocus.dispose();
    super.dispose();
  }

  void _startResendCooldown() {
    _resendTimer?.cancel();
    setState(() => _resendIn = 60);
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return t.cancel();
      if (_resendIn <= 1) {
        t.cancel();
        setState(() => _resendIn = 0);
      } else {
        setState(() => _resendIn--);
      }
    });
  }

  void _snack(String msg, {bool error = true}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg,
          style: const TextStyle(
              fontFamily: 'Nunito', fontWeight: FontWeight.w600)),
      backgroundColor:
          error ? Theme.of(context).colorScheme.error : AppColors.primary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ));
  }

  Future<void> _sendOtp() async {
    final phone = _phoneCtrl.text.replaceAll(RegExp(r'\D'), '');
    if (phone.length != 10) {
      _snack(AppLocalizations.of(context).phoneOtpInvalidNumber);
      return;
    }
    setState(() => _sending = true);
    try {
      final id = await ref.read(authProvider.notifier).sendOtp(phone);
      if (!mounted) return;
      setState(() {
        _verificationId = id;
        _sentTo = phone;
        _otpCtrl.clear();
      });
      _startResendCooldown();
      _snack(AppLocalizations.of(context).phoneOtpCodeSentTo(phone), error: false);
      _otpFocus.requestFocus();
    } on Exception catch (e) {
      _snack(e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<void> _verify() async {
    final code = _otpCtrl.text.trim();
    if (code.length != 6 || _verificationId == null) return;
    setState(() => _verifying = true);
    try {
      await ref.read(authProvider.notifier).verifyOtp(
            phone: _sentTo,
            verificationId: _verificationId!,
            code: code,
          );
      if (!mounted) return;

      Baby? baby = ref.read(babyProvider);
      if (baby == null) {
        await ref.read(babyProvider.notifier).reload();
        if (!mounted) return;
        baby = ref.read(babyProvider);
      }

      context.go(baby == null ? '/baby-details' : '/main');
    } on Exception catch (e) {
      _snack(e.toString().replaceFirst('Exception: ', ''));
      _otpCtrl.clear();
      _otpFocus.requestFocus();
    } finally {
      if (mounted) setState(() => _verifying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final otpStage = _verificationId != null;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ScreenBg(
        variant: 'auth',
        child: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight - 40),
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(Icons.arrow_back_ios_new_rounded,
                      color: _brown, size: 20),
                  onPressed: () {
                    if (_verificationId != null) {
                      setState(() {
                        _verificationId = null;
                        _otpCtrl.clear();
                        _resendTimer?.cancel();
                        _resendIn = 0;
                      });
                      return;
                    }
                    if (Navigator.of(context).canPop()) {
                      Navigator.of(context).pop(false);
                    } else {
                      context.go('/language');
                    }
                  },
                ),
              ),

              const SizedBox(height: 4),
              Center(
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'One ',
                        style: GoogleFonts.poppins(
                          fontSize: 44,
                          fontWeight: FontWeight.w800,
                          color: td(const Color(0xFF3A2A24),
                              const Color(0xFFF2E9DF)),
                        ),
                      ),
                      TextSpan(
                        text: 'Baby',
                        style: GoogleFonts.poppins(
                          fontSize: 44,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFFB8744B),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Center(
                child: Text(
                  AppLocalizations.of(context).splashTagline,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: td(const Color(0xFF8C7766),
                        const Color(0xFFA99A8B)),
                    letterSpacing: 4,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Center(
                child: Image.asset(
                  'assets/images/designer/final1_2-signup__asset.png',
                  width: 180,
                  height: 180,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => Image.asset(
                    'assets/images/baby-mascot.jpeg',
                    width: 180,
                    height: 180,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              Text(
                otpStage
                    ? AppLocalizations.of(context).phoneOtpEnterCodeTitle
                    : AppLocalizations.of(context).phoneOtpLoginTitle,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: _brown,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                otpStage
                    ? AppLocalizations.of(context).phoneOtpSentCodeSubtitle(_sentTo)
                    : AppLocalizations.of(context).phoneOtpLoginSubtitle,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _brown.withOpacity(0.55),
                ),
              ),
              const SizedBox(height: 28),

              if (!otpStage) ...[
                Container(
                  decoration: BoxDecoration(
                    color: td(Colors.white, const Color(0xFF2A211B)),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: td(const Color(0xFFE8DDD0), const Color(0xFF3E332A))),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Text(
                        '🇮🇳 +91',
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: _brown,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(width: 1, height: 28, color: td(const Color(0xFFE8DDD0), const Color(0xFF3E332A))),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _phoneCtrl,
                          focusNode: _phoneFocus,
                          autofocus: true,
                          keyboardType: TextInputType.phone,
                          maxLength: 10,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: _brown,
                            letterSpacing: 1.2,
                          ),
                          decoration: InputDecoration(
                            hintText: AppLocalizations.of(context).phoneOtpMobileNumberHint,
                            counterText: '',
                            border: InputBorder.none,
                          ),
                          onSubmitted: (_) => _sendOtp(),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                _PrimaryPill(
                  label: AppLocalizations.of(context).phoneOtpSendCodeButton,
                  busy: _sending,
                  onTap: _sendOtp,
                ),
              ] else ...[
                GestureDetector(
                  onTap: () => _otpFocus.requestFocus(),
                  child: AbsorbPointer(
                    child: Stack(
                      children: [
                        Opacity(
                          opacity: 0,
                          child: TextField(
                            controller: _otpCtrl,
                            focusNode: _otpFocus,
                            autofocus: true,
                            keyboardType: TextInputType.number,
                            maxLength: 6,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            onChanged: (v) {
                              setState(() {});
                              if (v.length == 6) _verify();
                            },
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(6, (i) {
                            final ch = i < _otpCtrl.text.length
                                ? _otpCtrl.text[i]
                                : '';
                            final active = i == _otpCtrl.text.length;
                            return Container(
                              width: 46,
                              height: 56,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: td(Colors.white, const Color(0xFF2A211B)),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: active
                                      ? _caramel
                                      : td(const Color(0xFFE8DDD0), const Color(0xFF3E332A)),
                                  width: active ? 2 : 1,
                                ),
                              ),
                              child: Text(
                                ch,
                                style: TextStyle(
                                  fontFamily: 'Nunito',
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  color: _brown,
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                _PrimaryPill(
                  label: AppLocalizations.of(context).phoneOtpVerifyContinueButton,
                  busy: _verifying,
                  onTap: _verify,
                ),
                const SizedBox(height: 18),
                Center(
                  child: _resendIn > 0
                      ? Text(
                          AppLocalizations.of(context).phoneOtpResendCodeInSeconds(_resendIn),
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: _brown.withOpacity(0.45),
                          ),
                        )
                      : TextButton(
                          onPressed: _sending ? null : _sendOtp,
                          child: Text(
                            AppLocalizations.of(context).phoneOtpResendCodeButton,
                            style: const TextStyle(
                              fontFamily: 'Nunito',
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: _caramel,
                            ),
                          ),
                        ),
                ),
                const SizedBox(height: 6),
                Center(
                  child: TextButton(
                    onPressed: () => setState(() {
                      _verificationId = null;
                      _otpCtrl.clear();
                      _resendTimer?.cancel();
                      _resendIn = 0;
                    }),
                    child: Text(
                      AppLocalizations.of(context).phoneOtpChangeNumberButton,
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: _brown.withOpacity(0.6),
                      ),
                    ),
                  ),
                ),
              ],
            ],
            ),
          ),
          ),
        ),
        ),
      ),
    );
  }
}

class _PrimaryPill extends StatelessWidget {
  final String label;
  final bool busy;
  final VoidCallback onTap;
  const _PrimaryPill({
    required this.label,
    required this.busy,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: busy ? null : onTap,
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFFC8A87E),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        child: busy
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2.5),
              )
            : Text(
                label,
                style: const TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
      ),
    );
  }
}
