import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/theme/designer_tokens.dart';
import '../../l10n/generated/app_localizations.dart';

class UpdateRequiredScreen extends StatelessWidget {
  const UpdateRequiredScreen({
    super.key,
    required this.storeUrl,
    this.message = '',
  });

  final String storeUrl;
  final String message;

  Future<void> _openStore(BuildContext context) async {
    final uri = Uri.parse(storeUrl);
    try {
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok && context.mounted) _showFailure(context);
    } catch (_) {
      if (context.mounted) _showFailure(context);
    }
  }

  void _showFailure(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Theme.of(context).colorScheme.error,
        content: Text(AppLocalizations.of(context).updateRequiredStoreError),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brown = td(const Color(0xFF3A2A24), const Color(0xFFF2E9DF));
    final sub = td(const Color(0xFF6B6B6B), const Color(0xFFB4A79A));

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: td(const Color(0xFFF5EEE6), const Color(0xFF171310)),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/images/app_icon_onebaby.png',
                    width: 96,
                    height: 96,
                    errorBuilder: (_, __, ___) =>
                        Icon(Icons.system_update_rounded, size: 88, color: brown),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    AppLocalizations.of(context).updateRequiredTitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: brown,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    message.isNotEmpty
                        ? message
                        : AppLocalizations.of(context).updateRequiredBody,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 15,
                      height: 1.45,
                      fontWeight: FontWeight.w600,
                      color: sub,
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _openStore(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFA88560),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        AppLocalizations.of(context).updateRequiredButton,
                        style: const TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
