import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api/api_client.dart';
import '../../shared/widgets/custome_app_bar.dart';
import '../../l10n/generated/app_localizations.dart';

class _AppNotification {
  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final _NotifType type;
  final bool read;

  const _AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.type,
    this.read = false,
  });

  factory _AppNotification.fromJson(Map<String, dynamic> j) {
    return _AppNotification(
      id: j['_id'] ?? j['id'] ?? '',
      title: j['title'] ?? '',
      body: j['body'] ?? j['message'] ?? '',
      createdAt: DateTime.tryParse(j['createdAt'] ?? j['timestamp'] ?? '') ?? DateTime.now(),
      type: _NotifType.fromString(j['type'] ?? ''),
      read: j['read'] ?? false,
    );
  }
}

enum _NotifType {
  reminder,
  tip,
  milestone,
  system,
  feed,
  sleep;

  static _NotifType fromString(String s) {
    switch (s.toLowerCase()) {
      case 'reminder':
        return _NotifType.reminder;
      case 'tip':
        return _NotifType.tip;
      case 'milestone':
        return _NotifType.milestone;
      case 'feed':
        return _NotifType.feed;
      case 'sleep':
        return _NotifType.sleep;
      default:
        return _NotifType.system;
    }
  }

  IconData get icon {
    switch (this) {
      case _NotifType.reminder:
        return Icons.alarm_rounded;
      case _NotifType.tip:
        return Icons.lightbulb_outline_rounded;
      case _NotifType.milestone:
        return Icons.star_rounded;
      case _NotifType.feed:
        return Icons.local_drink_rounded;
      case _NotifType.sleep:
        return Icons.bedtime_rounded;
      case _NotifType.system:
        return Icons.notifications_rounded;
    }
  }
}

final _notificationsProvider = FutureProvider.autoDispose<List<_AppNotification>>((ref) async {
  try {
    final api = ApiClient();
    final res = await api.get('/api/notifications');
    final list = (res['notifications'] ?? res as List? ?? []) as List;
    return list
        .map((e) => _AppNotification.fromJson(e as Map<String, dynamic>))
        .toList();
  } catch (_) {
    return <_AppNotification>[];
  }
});

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifsAsync = ref.watch(_notificationsProvider);
    final scheme = Theme.of(context).colorScheme;

    Widget stateBody() {
      return notifsAsync.when(
        loading: () => ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(top: 80),
          children: const [Center(child: CircularProgressIndicator())],
        ),
        error: (_, __) => ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.only(top: 80),
          children: [
            _ErrorState(onRetry: () => ref.invalidate(_notificationsProvider)),
          ],
        ),
        data: (notifs) {
          if (notifs.isEmpty) {
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(top: 80),
              children: const [_EmptyState()],
            );
          }
          return _NotificationsList(notifications: notifs);
        },
      );
    }

    return CustomAppBar(
      title: AppLocalizations.of(context).notificationsScreenTitle,
      slivers: [
        SliverFillRemaining(
          hasScrollBody: true,
          child: RefreshIndicator(
            color: scheme.primary,
            onRefresh: () async => ref.invalidate(_notificationsProvider),
            child: stateBody(),
          ),
        ),
      ],
    );
  }
}

class _NotificationsList extends StatelessWidget {
  final List<_AppNotification> notifications;
  const _NotificationsList({required this.notifications});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      itemCount: notifications.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, i) => _NotificationTile(notification: notifications[i]),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final _AppNotification notification;

  const _NotificationTile({required this.notification});

  String _timeAgo(BuildContext context, DateTime dt) {
    final l10n = AppLocalizations.of(context);
    final diff = DateTime.now().difference(dt);
    if (diff.inSeconds < 60) return l10n.notificationsTimeJustNow;
    if (diff.inMinutes < 60) return l10n.notificationsTimeMinutesAgo(diff.inMinutes);
    if (diff.inHours < 24) return l10n.notificationsTimeHoursAgo(diff.inHours);
    if (diff.inDays == 1) return l10n.notificationsTimeYesterday;
    if (diff.inDays < 7) return l10n.notificationsTimeDaysAgo(diff.inDays);
    return l10n.notificationsTimeWeeksAgo((diff.inDays / 7).floor());
  }

  Color _getTypeColor(_NotifType type, ColorScheme scheme) {
    switch (type) {
      case _NotifType.reminder:
        return scheme.tertiary;
      case _NotifType.tip:
        return scheme.secondary;
      case _NotifType.milestone:
        return scheme.primary;
      case _NotifType.feed:
        return scheme.tertiary;
      case _NotifType.sleep:
        return scheme.primary;
      case _NotifType.system:
        return scheme.onSurfaceVariant;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final typeColor = _getTypeColor(notification.type, scheme);

    void openTarget() {
      switch (notification.type) {
        case _NotifType.reminder:
          context.push('/reminders');
          break;
        case _NotifType.tip:
          context.push('/tips');
          break;
        case _NotifType.milestone:
          context.push('/milestones');
          break;
        case _NotifType.feed:
        case _NotifType.sleep:
          context.push('/tracker');
          break;
        case _NotifType.system:
          break;
      }
    }

    return InkWell(
      onTap: openTarget,
      borderRadius: BorderRadius.circular(24),
      child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: notification.read
              ? scheme.outlineVariant.withOpacity(0.4)
              : typeColor.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: typeColor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(notification.type.icon, color: typeColor, size: 26),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        notification.title,
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 16,
                          fontWeight: notification.read ? FontWeight.w600 : FontWeight.w800,
                          color: scheme.onSurface,
                        ),
                      ),
                    ),
                    if (!notification.read)
                      Container(
                        width: 9,
                        height: 9,
                        decoration: BoxDecoration(
                          color: typeColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  notification.body,
                  style: TextStyle(
                    fontSize: 13.5,
                    height: 1.4,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  _timeAgo(context, notification.createdAt),
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: typeColor.withOpacity(0.85),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }
}

class _LoadingList extends StatelessWidget {
  const _LoadingList({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      itemCount: 6,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, __) => Container(
        height: 110,
        decoration: BoxDecoration(
          color: scheme.surfaceContainer,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: scheme.outlineVariant.withOpacity(0.4)),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: scheme.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.notifications_off_outlined,
                color: scheme.primary,
                size: 48,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              AppLocalizations.of(context).notificationsEmptyTitle,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: scheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              AppLocalizations.of(context).notificationsEmptyBody,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.5,
                height: 1.45,
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 32),
            OutlinedButton.icon(
              onPressed: () => context.push('/reminders'),
              icon: Icon(Icons.alarm_add_rounded, color: scheme.primary),
              label: Text(AppLocalizations.of(context).notificationsSetReminderButton),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: scheme.primary, width: 1.5),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final VoidCallback onRetry;
  const _ErrorState({required this.onRetry, super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.wifi_off_rounded, color: scheme.error, size: 64),
            const SizedBox(height: 20),
            Text(
              AppLocalizations.of(context).notificationsErrorTitle,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: scheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context).notificationsErrorBody,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(AppLocalizations.of(context).notificationsTryAgainButton),
              style: ElevatedButton.styleFrom(
                backgroundColor: scheme.primary,
                foregroundColor: scheme.onPrimary,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}