import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../api/api_client.dart';

@immutable
class AppUpdateStatus {
  final bool required;

  final bool available;

  final String storeUrl;

  final String message;

  const AppUpdateStatus({
    this.required = false,
    this.available = false,
    this.storeUrl = '',
    this.message = '',
  });

  static const none = AppUpdateStatus();
}

class AppUpdateService {
  AppUpdateService({ApiClient? api}) : _api = api ?? ApiClient();

  final ApiClient _api;

  Future<AppUpdateStatus> check() async {
    try {
      final info = await PackageInfo.fromPlatform();
      final current = int.tryParse(info.buildNumber.trim());
      if (current == null) return AppUpdateStatus.none;

      final res = await _api.get('/api/app/config/version');
      if (res is! Map) return AppUpdateStatus.none;

      final minBuild = _asInt(res['minBuild']);
      final latestBuild = _asInt(res['latestBuild']);
      final storeUrl = (res['storeUrl'] ?? '').toString();
      final message = (res['message'] ?? '').toString();

      if (storeUrl.isEmpty) return AppUpdateStatus.none;

      return AppUpdateStatus(
        required: minBuild > 0 && current < minBuild,
        available: latestBuild > 0 && current < latestBuild,
        storeUrl: storeUrl,
        message: message,
      );
    } catch (_) {
      return AppUpdateStatus.none;
    }
  }

  static int _asInt(dynamic v) {
    if (v is int) return v;
    if (v is num) return v.toInt();
    return int.tryParse('$v') ?? 0;
  }
}

final appUpdateStatusProvider =
    StateProvider<AppUpdateStatus>((ref) => AppUpdateStatus.none);
