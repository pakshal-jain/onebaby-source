import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../core/api/api_client.dart';

@immutable
class Entitlement {
  final bool entitled;
  final String? plan;
  final DateTime? expiresAt;
  final bool autoRenewing;

  final bool loading;

  final bool unknown;

  final bool trialActive;

  final DateTime? trialEndsAt;

  const Entitlement({
    this.entitled = false,
    this.plan,
    this.expiresAt,
    this.autoRenewing = false,
    this.loading = true,
    this.unknown = false,
    this.trialActive = false,
    this.trialEndsAt,
  });

  const Entitlement.free()
      : entitled = false,
        plan = null,
        expiresAt = null,
        autoRenewing = false,
        loading = false,
        unknown = false,
        trialActive = false,
        trialEndsAt = null;

  factory Entitlement.fromJson(Map<String, dynamic> j) {
    final subs = (j['subscriptions'] as List?) ?? const [];
    final live = subs.cast<Map<String, dynamic>>().where(
          (s) => s['entitled'] == true,
        );
    final first = live.isEmpty ? null : live.first;
    final trial = (j['trial'] as Map?)?.cast<String, dynamic>();
    return Entitlement(
      entitled: j['entitled'] == true,
      plan: first?['plan'] as String?,
      expiresAt: first?['expiresAt'] != null
          ? DateTime.tryParse(first!['expiresAt'].toString())
          : null,
      autoRenewing: first?['autoRenewing'] == true,
      trialActive: trial?['active'] == true,
      trialEndsAt: trial?['endsAt'] != null
          ? DateTime.tryParse(trial!['endsAt'].toString())
          : null,
      loading: false,
    );
  }

  int get trialDaysLeft {
    if (!trialActive || trialEndsAt == null) return 0;
    final ms = trialEndsAt!.difference(DateTime.now()).inMilliseconds;
    return ms <= 0 ? 0 : (ms / 86400000).ceil();
  }
}

@immutable
class SubscriptionProducts {
  final String monthly;
  final String annual;
  const SubscriptionProducts({required this.monthly, required this.annual});

  Set<String> get ids => {monthly, annual}..removeWhere((e) => e.isEmpty);
}

class SubscriptionState {
  final Entitlement entitlement;
  final List<ProductDetails> products;
  final bool storeAvailable;
  final bool purchasePending;
  final String? error;

  const SubscriptionState({
    this.entitlement = const Entitlement(),
    this.products = const [],
    this.storeAvailable = false,
    this.purchasePending = false,
    this.error,
  });

  SubscriptionState copyWith({
    Entitlement? entitlement,
    List<ProductDetails>? products,
    bool? storeAvailable,
    bool? purchasePending,
    String? error,
    bool clearError = false,
  }) =>
      SubscriptionState(
        entitlement: entitlement ?? this.entitlement,
        products: products ?? this.products,
        storeAvailable: storeAvailable ?? this.storeAvailable,
        purchasePending: purchasePending ?? this.purchasePending,
        error: clearError ? null : (error ?? this.error),
      );

  ProductDetails? byId(String id) {
    for (final p in products) {
      if (p.id == id) return p;
    }
    return null;
  }
}

class SubscriptionNotifier extends StateNotifier<SubscriptionState> {
  SubscriptionNotifier(this._api) : super(const SubscriptionState()) {
    _init();
  }

  final ApiClient _api;
  final InAppPurchase _iap = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _sub;
  SubscriptionProducts? _productIds;

  Future<void> _init() async {
    _sub = _iap.purchaseStream.listen(
      _onPurchases,
      onError: (Object e) => state = state.copyWith(error: e.toString()),
    );
    await refresh();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  Future<void> refresh() async {
    try {
      final res = await _api.get('/api/subscription');
      final data = (res is Map) ? res.cast<String, dynamic>() : <String, dynamic>{};
      final products = (data['products'] as Map?)?.cast<String, dynamic>() ?? {};
      _productIds = SubscriptionProducts(
        monthly: (products['monthly'] ?? '').toString(),
        annual: (products['annual'] ?? '').toString(),
      );
      state = state.copyWith(
        entitlement: Entitlement.fromJson(data),
        clearError: true,
      );
    } catch (e) {
      state = state.copyWith(
        entitlement: const Entitlement(loading: false, unknown: true),
      );
    }
    await _loadProducts();
  }

  Future<void> _loadProducts() async {
    final ids = _productIds?.ids ?? const <String>{};
    if (ids.isEmpty) return;
    final available = await _iap.isAvailable();
    if (!available) {
      state = state.copyWith(storeAvailable: false);
      return;
    }
    final response = await _iap.queryProductDetails(ids);
    state = state.copyWith(
      storeAvailable: true,
      products: response.productDetails,
    );
  }

  Future<void> buy(ProductDetails product) async {
    state = state.copyWith(purchasePending: true, clearError: true);
    final param = PurchaseParam(productDetails: product);
    try {
      await _iap.buyNonConsumable(purchaseParam: param);
    } catch (e) {
      state = state.copyWith(purchasePending: false, error: e.toString());
    }
  }

  Future<void> restore() async {
    state = state.copyWith(purchasePending: true, clearError: true);
    try {
      await _iap.restorePurchases();
    } catch (e) {
      state = state.copyWith(purchasePending: false, error: e.toString());
    }
    await refresh();
    state = state.copyWith(purchasePending: false);
  }

  Future<void> _onPurchases(List<PurchaseDetails> purchases) async {
    for (final p in purchases) {
      switch (p.status) {
        case PurchaseStatus.pending:
          state = state.copyWith(purchasePending: true);
          break;

        case PurchaseStatus.error:
        case PurchaseStatus.canceled:
          state = state.copyWith(
            purchasePending: false,
            error: p.status == PurchaseStatus.canceled ? null : p.error?.message,
          );
          break;

        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          await _verifyWithServer(p);
          break;
      }

      if (p.pendingCompletePurchase) {
        await _iap.completePurchase(p);
      }
    }
  }

  Future<void> _verifyWithServer(PurchaseDetails p) async {
    final token = Platform.isIOS
        ? (p.purchaseID ?? p.verificationData.serverVerificationData)
        : p.verificationData.serverVerificationData;

    try {
      await _api.post('/api/subscription/verify', data: {
        'platform': Platform.isIOS ? 'ios' : 'android',
        'purchaseToken': token,
        'productId': p.productID,
      });
      await refresh();
      state = state.copyWith(purchasePending: false, clearError: true);
    } catch (e) {
      state = state.copyWith(
        purchasePending: false,
        error: 'verification_pending',
      );
    }
  }
}

final subscriptionProvider =
    StateNotifierProvider<SubscriptionNotifier, SubscriptionState>(
  (ref) => SubscriptionNotifier(ApiClient()),
);

final isPremiumProvider = Provider<bool>((ref) {
  final s = ref.watch(subscriptionProvider).entitlement;
  if (s.loading || s.unknown) return true;
  return s.entitled;
});
