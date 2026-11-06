import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:intl/intl.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../shared/widgets/custome_app_bar.dart';
import 'subscription_service.dart';

const int kFreeHistoryDays = 7;

class PaywallScreen extends ConsumerStatefulWidget {
  const PaywallScreen({super.key});

  @override
  ConsumerState<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends ConsumerState<PaywallScreen> {
  String? _selectedId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final state = ref.watch(subscriptionProvider);
    final ent = state.entitlement;

    _selectedId ??= _preferredId(state);

    return RefreshIndicator(
      color: scheme.primary,
      onRefresh: () => ref.read(subscriptionProvider.notifier).refresh(),
      child: CustomAppBar(
        title: l10n.premiumTitle,
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                if (ent.entitled)
                  _activeCard(context, ent, scheme, l10n)
                else ...[
                  Text(
                    l10n.premiumSubtitle,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.4,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _benefits(context, scheme, l10n),
                  const SizedBox(height: 24),
                  if (!state.storeAvailable)
                    _notice(scheme, l10n.premiumStoreUnavailable)
                  else
                    ..._planCards(context, state, scheme, l10n),
                  if (state.error == 'verification_pending')
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: _notice(scheme, l10n.premiumVerificationPending),
                    ),
                  const SizedBox(height: 20),
                  _subscribeButton(context, state, scheme, l10n),
                ],
                const SizedBox(height: 12),
                Center(
                  child: TextButton(
                    onPressed: state.purchasePending
                        ? null
                        : () => ref.read(subscriptionProvider.notifier).restore(),
                    child: Text(l10n.premiumRestoreButton),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.premiumManageNote,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11.5, color: scheme.onSurfaceVariant),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  String? _preferredId(SubscriptionState s) {
    if (s.products.isEmpty) return null;
    final sorted = [...s.products]..sort((a, b) => b.price.compareTo(a.price));
    return sorted.first.id;
  }

  Widget _benefits(BuildContext c, ColorScheme scheme, AppLocalizations l10n) {
    final items = [
      (Icons.graphic_eq_rounded, l10n.premiumFeatureCry),
      (Icons.bedtime_rounded, l10n.premiumFeatureSleep),
      (Icons.show_chart_rounded, l10n.premiumFeatureGrowth),
      (Icons.folder_shared_rounded, l10n.premiumFeatureRecords),
      (Icons.history_rounded, l10n.premiumFeatureHistory),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (icon, label) in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, size: 20, color: scheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(label, style: const TextStyle(fontSize: 14, height: 1.35)),
                ),
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.only(left: 32),
          child: Text(
            l10n.premiumFreeHistoryNote(kFreeHistoryDays),
            style: TextStyle(fontSize: 11.5, color: scheme.onSurfaceVariant),
          ),
        ),
      ],
    );
  }

  List<Widget> _planCards(
    BuildContext context,
    SubscriptionState state,
    ColorScheme scheme,
    AppLocalizations l10n,
  ) {
    final products = [...state.products]..sort((a, b) => b.rawPrice.compareTo(a.rawPrice));
    return [
      for (var i = 0; i < products.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _planCard(
            context: context,
            product: products[i],
            selected: _selectedId == products[i].id,
            highlight: i == 0 && products.length > 1,
            scheme: scheme,
            l10n: l10n,
          ),
        ),
    ];
  }

  Widget _planCard({
    required BuildContext context,
    required ProductDetails product,
    required bool selected,
    required bool highlight,
    required ColorScheme scheme,
    required AppLocalizations l10n,
  }) {
    return Semantics(
      inMutuallyExclusiveGroup: true,
      selected: selected,
      button: true,
      child: InkWell(
        onTap: () => setState(() => _selectedId = product.id),
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? scheme.primary : scheme.outlineVariant,
              width: selected ? 2 : 1,
            ),
            color: selected ? scheme.primary.withValues(alpha: 0.06) : null,
          ),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_unchecked_rounded,
                size: 22,
                color: selected ? scheme.primary : scheme.outline,
              ),
              const SizedBox(width: 12),
              Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title.isNotEmpty ? product.title : product.id,
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                  ),
                  if (product.description.isNotEmpty)
                    Text(
                      product.description,
                      style: TextStyle(fontSize: 11.5, color: scheme.onSurfaceVariant),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  product.price,
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                ),
                if (highlight)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(
                      l10n.premiumBestValue,
                      style: TextStyle(fontSize: 10, color: scheme.onPrimary),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _subscribeButton(
    BuildContext context,
    SubscriptionState state,
    ColorScheme scheme,
    AppLocalizations l10n,
  ) {
    final product = _selectedId == null ? null : state.byId(_selectedId!);
    final enabled = product != null && !state.purchasePending && state.storeAvailable;
    return SizedBox(
      height: 52,
      child: FilledButton(
        onPressed: enabled
            ? () => ref.read(subscriptionProvider.notifier).buy(product)
            : null,
        child: state.purchasePending
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Text(l10n.premiumSubscribeButton),
      ),
    );
  }

  Widget _activeCard(
    BuildContext context,
    Entitlement ent,
    ColorScheme scheme,
    AppLocalizations l10n,
  ) {
    final df = DateFormat.yMMMMd(Localizations.localeOf(context).toLanguageTag());
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.verified_rounded, color: scheme.primary),
              const SizedBox(width: 10),
              Text(
                l10n.premiumActiveTitle,
                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
              ),
            ],
          ),
          if (ent.expiresAt != null) ...[
            const SizedBox(height: 8),
            Text(
              ent.autoRenewing
                  ? l10n.premiumRenewsOn(df.format(ent.expiresAt!))
                  : l10n.premiumEndsOn(df.format(ent.expiresAt!)),
              style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
            ),
          ],
        ],
      ),
    );
  }

  Widget _notice(ColorScheme scheme, String text) => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(text, style: const TextStyle(fontSize: 12.5, height: 1.35)),
      );
}
