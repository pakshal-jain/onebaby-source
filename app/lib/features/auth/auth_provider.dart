import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/api/api_client.dart';
import '../../core/models/user.dart';
import '../../core/services/notification_service.dart';
import '../../core/storage/storage_service.dart';
import 'baby_provider.dart';
import '../milestones/milestones_screen.dart' show milestonesDoneProvider;
import '../vaccination/vaccination_screen.dart' show vaccinesDoneProvider;
import '../reminders/reminders_screen.dart' show remindersProvider;

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

void resetSessionProviders(WidgetRef ref) {
  ref.invalidate(babyProvider);
  ref.invalidate(remindersProvider);
  ref.invalidate(vaccinesDoneProvider);
  ref.invalidate(milestonesDoneProvider);
}

class AuthState {
  final AppUser? user;
  final bool loading;
  final String? error;

  const AuthState({this.user, this.loading = false, this.error});

  bool get isAuthenticated => user != null;

  AuthState copyWith({AppUser? user, bool? loading, String? error}) => AuthState(
        user: user ?? this.user,
        loading: loading ?? this.loading,
        error: error,
      );
}

class AuthNotifier extends StateNotifier<AuthState> {
  final _api = ApiClient();
  final _storage = StorageService();

  static String _friendlyError(Object e) {
    if (e is DioException) {
      final code = e.response?.statusCode;
      final serverMsg = e.response?.data is Map
          ? (e.response!.data['error']?.toString() ?? '')
          : '';
      if (code == 400) return serverMsg.isNotEmpty ? serverMsg : 'Please check your details and try again.';
      if (code == 401) {
        return serverMsg.isNotEmpty
            ? serverMsg
            : 'That code is incorrect or has expired. Please try again.';
      }
      if (code == 409) return serverMsg.isNotEmpty ? serverMsg : 'That account already exists.';
      if (code != null && code >= 500) {
        return 'Server is having trouble. Please try again shortly.';
      }
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.connectionError:
          return 'Network error. Check your connection and try again.';
        default:
          return 'Something went wrong. Please try again.';
      }
    }
    return 'Something went wrong. Please try again.';
  }

  AuthNotifier() : super(const AuthState(loading: true)) {
    _restore();
  }

  Future<void> _restore() async {
    final token = await _storage.getToken();
    if (token == null) {
      await _storage.removeUser();
      state = const AuthState();
      return;
    }

    final cached = await _storage.getUser();
    if (cached != null) {
      state = AuthState(user: AppUser.fromJson(cached));
    }

    try {
      final data = await _api.get('/api/auth/me');
      final user = AppUser.fromJson(data['user'] ?? data);
      await _storage.saveUser(user.toJson());
      state = AuthState(user: user);
      return;
    } catch (e) {
      final isUnauthorized =
          e is DioException && e.response?.statusCode == 401;
      if (isUnauthorized) {
        await _storage.removeToken();
        await _storage.removeUser();
        state = const AuthState();
        return;
      }
      if (state.user != null) {
        state = state.copyWith(
          loading: false,
          error: 'Could not refresh session',
        );
      } else {
        state = const AuthState();
      }
    }
  }

  Future<AuthState> _persistSession(Map<String, dynamic> res) async {
    await _storage.saveToken(res['token']);
    final user = AppUser.fromJson(res['user'] ?? res);
    await _storage.saveUser(user.toJson());
    return AuthState(user: user);
  }

  Future<String> sendOtp(String phone, {String countryCode = '91'}) async {
    try {
      final res = await _api.post('/api/auth/otp/send', data: {
        'phone': phone,
        'countryCode': countryCode,
      });
      final id = res['verificationId']?.toString();
      if (id == null || id.isEmpty) throw Exception('no verificationId');
      return id;
    } on DioException catch (e) {
      final msg = (e.response?.data is Map)
          ? (e.response!.data['error']?.toString() ?? '')
          : '';
      throw Exception(msg.isNotEmpty ? msg : _friendlyError(e));
    }
  }

  Future<void> verifyOtp({
    required String phone,
    required String verificationId,
    required String code,
    String countryCode = '91',
  }) async {
    state = state.copyWith(loading: true, error: null);
    try {
      final res = await _api.post('/api/auth/otp/verify', data: {
        'phone': phone,
        'countryCode': countryCode,
        'verificationId': verificationId,
        'code': code,
      });
      state = await _persistSession(res);
    } on DioException catch (e) {
      final msg = (e.response?.data is Map)
          ? (e.response!.data['error']?.toString() ?? '')
          : '';
      state = state.copyWith(loading: false);
      throw Exception(msg.isNotEmpty ? msg : _friendlyError(e));
    } on Exception catch (e) {
      state = state.copyWith(loading: false);
      throw Exception(_friendlyError(e));
    }
  }

  Future<void> logout() async {
    await NotificationService().cancelAll();
    await _storage.clearAllExceptDeviceSettings();
    state = const AuthState();
  }

  Future<void> refresh() async {
    try {
      final token = await _storage.getToken();
      if (token != null) {
        final data = await _api.get('/api/auth/me');
        final user = AppUser.fromJson(data['user'] ?? data);
        await _storage.saveUser(user.toJson());
        state = AuthState(user: user);
      }
    } catch (_) {}
  }
}
