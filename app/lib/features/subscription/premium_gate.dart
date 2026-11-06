import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/generated/app_localizations.dart';
import 'subscription_service.dart';

class PremiumGate extends ConsumerWidget {
  const PremiumGate({
    super.key,
    required this.child,
    this.featureName,
  });

  final Widget child;

  final String? featureName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(isPremiumProvider)) return child;
    return PremiumLockedView(featureName: featureName);
  }
}

class PremiumLockedView extends StatelessWidget {
  const PremiumLockedView({super.key, this.featureName});

  final String? featureName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: scheme.surface,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.lock_rounded, size: 44, color: scheme.primary),
                const SizedBox(height: 16),
                Text(
                  l10n.premiumLockedTitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                if (featureName != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    featureName!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.5,
                      height: 1.4,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
                const SizedBox(height: 22),
                SizedBox(
                  height: 48,
                  child: FilledButton(
                    onPressed: () => context.push('/premium'),
                    child: Text(l10n.premiumLockedCta),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
