import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/api/api_client.dart';
import '../../core/models/baby.dart';
import '../../core/storage/storage_service.dart';
import 'auth_provider.dart';

final babyProvider = StateNotifierProvider<BabyNotifier, Baby?>((ref) {
  final notifier = BabyNotifier();
  ref.listen<AuthState>(authProvider, (prev, next) {
    final wasAuthed = prev?.isAuthenticated ?? false;
    if (next.isAuthenticated && !wasAuthed) {
      notifier.reload();
    } else if (!next.isAuthenticated && wasAuthed) {
      notifier.clear();
    }
  });
  return notifier;
});

class BabyNotifier extends StateNotifier<Baby?> {
  final _api = ApiClient();
  final _storage = StorageService();

  BabyNotifier() : super(null) {
    _load();
  }

  Baby _preserveLocalOnlyFields(Baby fromServer, Baby? fallback) {
    if (fallback == null) return fromServer;
    return fromServer.copyWith(
      isTwin: fromServer.isTwin ?? fallback.isTwin,
      bloodGroup: fromServer.bloodGroup ?? fallback.bloodGroup,
    );
  }

  Future<void> _load() async {
    final local = await _storage.getBaby();
    final localBaby = local != null ? Baby.fromJson(local) : null;
    if (localBaby != null) state = localBaby;
    try {
      final res = await _api.get('/api/baby');
      if (res != null) {
        final baby = _preserveLocalOnlyFields(
          Baby.fromJson(res['baby'] ?? res),
          localBaby,
        );
        await _storage.saveBaby(baby.toJson());
        state = baby;
      }
    } catch (_) {}
  }

  Future<void> save(Baby baby) async {
    try {
      final res = await _api.put('/api/baby', data: baby.toJson());
      final saved =
          _preserveLocalOnlyFields(Baby.fromJson(res['baby'] ?? res), baby);
      await _storage.saveBaby(saved.toJson());
      state = saved;
    } catch (_) {
      await _storage.saveBaby(baby.toJson());
      state = baby;
    }
  }

  Future<void> update(Baby baby) => save(baby);

  Future<void> reload() => _load();

  void clear() {
    _storage.removeBaby();
    state = null;
  }
}
