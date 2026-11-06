import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/api/api_client.dart';
import '../../core/theme/designer_tokens.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../shared/widgets/custome_app_bar.dart';

const _categories = [
  '0–3 months',
  '3–6 months',
  '6–12 months',
  'Sleep',
];

List<String> _categoryLabels(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return [
    l10n.communityCategoryZeroToThreeMonths,
    l10n.communityCategoryThreeToSixMonths,
    l10n.communityCategorySixToTwelveMonths,
    l10n.communityCategorySleep,
  ];
}

class CommunityPost {
  final String id;
  final String userId;

  final String name;
  final String text;
  final DateTime createdAt;
  final int likes;
  final bool liked;

  final bool mine;
  final String category;
  final List<CommunityReply> replies;

  const CommunityPost({
    required this.id,
    required this.userId,
    required this.name,
    required this.text,
    required this.createdAt,
    required this.likes,
    required this.liked,
    required this.mine,
    required this.category,
    this.replies = const [],
  });

  factory CommunityPost.fromJson(Map<String, dynamic> json) {
    final replyJson = json['replies'] as List? ?? const [];
    final likesRaw = json['likesCount'] ?? json['likes'];
    final int likesCount = likesRaw is int
        ? likesRaw
        : (likesRaw is List ? likesRaw.length : 0);

    return CommunityPost(
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
      userId: json['userId']?.toString() ?? '',
      name: (json['name'] ?? '').toString().trim(),
      text: (json['text'] ?? '').toString(),
      createdAt:
          DateTime.tryParse(json['createdAt']?.toString() ?? '')?.toLocal() ??
              DateTime.now(),
      likes: likesCount,
      liked: json['liked'] == true,
      mine: json['mine'] == true,
      category: _categories.contains(json['category'])
          ? json['category'] as String
          : _categories.first,
      replies: replyJson
          .whereType<Map>()
          .map((e) => CommunityReply.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }

  CommunityPost copyWith({int? likes, bool? liked}) => CommunityPost(
        id: id,
        userId: userId,
        name: name,
        text: text,
        createdAt: createdAt,
        likes: likes ?? this.likes,
        liked: liked ?? this.liked,
        mine: mine,
        category: category,
        replies: replies,
      );
}

class CommunityReply {
  final String id;
  final String name;
  final String text;
  final DateTime createdAt;

  const CommunityReply({
    required this.id,
    required this.name,
    required this.text,
    required this.createdAt,
  });

  factory CommunityReply.fromJson(Map<String, dynamic> json) {
    return CommunityReply(
      id: json['_id']?.toString() ?? '',
      name: (json['name'] ?? '').toString().trim(),
      text: (json['text'] ?? '').toString(),
      createdAt:
          DateTime.tryParse(json['createdAt']?.toString() ?? '')?.toLocal() ??
              DateTime.now(),
    );
  }
}

final communityProvider = StateNotifierProvider.autoDispose<CommunityNotifier, AsyncValue<List<CommunityPost>>>(
      (ref) => CommunityNotifier(),
);

class CommunityPostRejected implements Exception {
  const CommunityPostRejected();
}

class CommunityNotifier extends StateNotifier<AsyncValue<List<CommunityPost>>> {
  final ApiClient _api = ApiClient();

  static const rulesAcceptedKey = 'community_rules_accepted_v1';

  CommunityNotifier() : super(const AsyncLoading()) {
    fetch();
  }

  Future<void> fetch() async {
    try {
      final res = await _api.get('/api/community');
      final messages = (res is Map && res['messages'] is List)
          ? res['messages'] as List
          : const [];
      final posts = messages
          .whereType<Map>()
          .map((e) => CommunityPost.fromJson(Map<String, dynamic>.from(e)))
          .where((p) => p.id.isNotEmpty)
          .toList();
      if (mounted) state = AsyncData(posts);
    } catch (e, st) {
      if (mounted && state.value == null) state = AsyncError(e, st);
    }
  }

  Future<void> send(String text, {String? category}) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    try {
      await _api.post(
        '/api/community',
        data: {
          'text': trimmed,
          'room': 'global',
          if (category != null && category.isNotEmpty) 'category': category,
        },
      );
      await fetch();
    } catch (e) {
      await fetch();
      if (e is DioException) {
        final data = e.response?.data;
        if (data is Map && data['code'] == 'objectionable_content') {
          throw const CommunityPostRejected();
        }
      }
      rethrow;
    }
  }

  Future<void> retry() async {
    state = const AsyncLoading();
    await fetch();
  }

  Future<void> like(String postId) async {
    if (postId.isEmpty) return;
    final current = state.value;
    if (current != null) {
      state = AsyncData(current.map((post) {
        if (post.id != postId) return post;
        final wasLiked = post.liked;
        return post.copyWith(
          liked: !wasLiked,
          likes: wasLiked ? (post.likes - 1).clamp(0, 1 << 31) : post.likes + 1,
        );
      }).toList());
    }
    try {
      await _api.post('/api/community/$postId/react', data: {'type': 'like'});
    } catch (_) {}
    await fetch();
  }

  Future<void> delete(String postId) async {
    final current = state.value;
    if (current != null) {
      state = AsyncData(current.where((p) => p.id != postId).toList());
    }
    try {
      await _api.delete('/api/community/$postId');
    } finally {
      await fetch();
    }
  }

  Future<void> report(String postId) async {
    await _api.post('/api/community/$postId/report', data: {});
    final current = state.value;
    if (current != null) {
      state = AsyncData(current.where((p) => p.id != postId).toList());
    }
  }

  Future<void> block(String userId) async {
    if (userId.isEmpty) throw StateError('post has no author to block');
    await _api.post('/api/community/block/$userId', data: {});
    final current = state.value;
    if (current != null) {
      state = AsyncData(current.where((p) => p.userId != userId).toList());
    }
  }
}

String _displayName(BuildContext context, String name) =>
    name.isNotEmpty ? name : AppLocalizations.of(context).communityAnonymousName;

String _getInitials(String name) {
  final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
  if (parts.isEmpty) return '?';
  if (parts.length >= 2) {
    return (parts[0].characters.first + parts[1].characters.first).toUpperCase();
  }
  return parts[0].characters.first.toUpperCase();
}

String _timeAgo(BuildContext context, DateTime time) {
  final l10n = AppLocalizations.of(context);
  final diff = DateTime.now().difference(time);
  if (diff.inMinutes < 1) return l10n.notificationsTimeJustNow;
  if (diff.inHours < 1) return l10n.notificationsTimeMinutesAgo(diff.inMinutes);
  if (diff.inDays < 1) return l10n.notificationsTimeHoursAgo(diff.inHours);
  return l10n.notificationsTimeDaysAgo(diff.inDays);
}

class CommunityScreen extends ConsumerStatefulWidget {
  const CommunityScreen({super.key});

  @override
  ConsumerState<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends ConsumerState<CommunityScreen> {
  final _textCtrl = TextEditingController();
  int selectedTab = 0;
  final expandedReplies = <String>{};
  bool _sending = false;

  void _toast(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(behavior: SnackBarBehavior.floating, content: Text(message)),
    );
  }

  Future<void> _onPostAction(CommunityPost post, _PostAction action) async {
    final l10n = AppLocalizations.of(context);
    final notifier = ref.read(communityProvider.notifier);
    switch (action) {
      case _PostAction.delete:
        final ok = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l10n.communityDeleteConfirmTitle),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.settingsCancelButton),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.settingsDeleteButton),
              ),
            ],
          ),
        );
        if (ok != true) return;
        try {
          await notifier.delete(post.id);
        } catch (_) {
          _toast(l10n.cryAnalyzerGenericError);
        }
      case _PostAction.report:
        try {
          await notifier.report(post.id);
          _toast(l10n.communityReportedToast);
        } catch (_) {
          _toast(l10n.cryAnalyzerGenericError);
        }
      case _PostAction.block:
        try {
          await notifier.block(post.userId);
          _toast(l10n.communityBlockedToast);
        } catch (_) {
          _toast(l10n.cryAnalyzerGenericError);
        }
    }
  }

  Future<bool> _ensureRulesAccepted() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(CommunityNotifier.rulesAcceptedKey) == true) return true;
    if (!mounted) return false;
    final l10n = AppLocalizations.of(context);
    final agreed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.communityRulesTitle),
        content: SingleChildScrollView(child: Text(l10n.communityRulesBody)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.settingsCancelButton),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.communityRulesAgree),
          ),
        ],
      ),
    );
    if (agreed != true) return false;
    await prefs.setBool(CommunityNotifier.rulesAcceptedKey, true);
    return true;
  }

  @override
  void dispose() {
    _textCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color bgColor = td(const Color(0xFFFEFCF7), const Color(0xFF1C1613));
    final Color cardColor = td(Colors.white, const Color(0xFF2A211B));
    final Color softPinkBg = td(const Color(0xFFFDF6F6), const Color(0xFF2A2320));
    final Color textDark = td(const Color(0xFF1D1D1D), const Color(0xFFF2E9DF));
    final Color textGrey = td(const Color(0xFF7D7D7D), const Color(0xFF9C8D7E));
    final Color inactivePillBorder = td(const Color(0xFFEAEAEA), const Color(0xFF3A322B));
    final Color activePillColor = td(const Color(0xFFEBE0F3), const Color(0xFF332A3D));
    final Color activePillText = td(const Color(0xFF4C2B65), const Color(0xFFD9C2EC));
    const Color iconGrey = Color(0xFF949494);
    const Color purpleSend = Color(0xFFB59BD7);
    const Color loveRed = Color(0xFFE64A4A);

    final scheme = Theme.of(context).colorScheme;
    final postsAsync = ref.watch(communityProvider);
    final l10n = AppLocalizations.of(context);
    final categoryLabels = _categoryLabels(context);

    return CustomAppBar(
      title: l10n.communityScreenTitle,
      onBack: () => Navigator.pop(context),
      imageAsset: 'assets/images/designer/final1_16-community__communitypagebaby.png',
      subtitle: '',
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(_categories.length, (index) {
                  final isSelected = selectedTab == index;
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(30),
                      onTap: () => setState(() => selectedTab = index),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? activePillColor : td(Colors.white, const Color(0xFF2A211B)),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: isSelected ? Colors.transparent : inactivePillBorder,
                            width: 1.5,
                          ),
                        ),
                        child: Text(
                          categoryLabels[index],
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? activePillText : textDark,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),

        postsAsync.when(
          loading: () => SliverFillRemaining(
            child: Center(child: CircularProgressIndicator(color: activePillText)),
          ),
          error: (_, __) => SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l10n.communityLoadError, style: TextStyle(color: textGrey)),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => ref.read(communityProvider.notifier).retry(),
                    child: Text(l10n.communityRetryButton),
                  ),
                ],
              ),
            ),
          ),
          data: (posts) {
            final filtered = posts
                .where((e) => e.category == _categories[selectedTab])
                .toList();

            return SliverFillRemaining(
              hasScrollBody: true,
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: filtered.isEmpty
                          ? RefreshIndicator(
                              onRefresh: () => ref.read(communityProvider.notifier).fetch(),
                              child: ListView(
                                children: [
                                  const SizedBox(height: 48),
                                  Icon(Icons.forum_outlined, size: 44, color: textGrey),
                                  const SizedBox(height: 12),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 32),
                                    child: Text(
                                      l10n.communityEmptyState,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(color: textGrey, fontSize: 15, height: 1.4),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : RefreshIndicator(
                              onRefresh: () => ref.read(communityProvider.notifier).fetch(),
                              child: ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final post = filtered[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: _PostCard(
                              post: post,
                              expanded: expandedReplies.contains(post.id),
                              cardColor: cardColor,
                              softPinkBg: softPinkBg,
                              textDark: textDark,
                              textGrey: textGrey,
                              iconGrey: iconGrey,
                              loveRed: loveRed,
                              activePillText: activePillText,
                              onExpand: () {
                                setState(() {
                                  if (expandedReplies.contains(post.id)) {
                                    expandedReplies.remove(post.id);
                                  } else {
                                    expandedReplies.add(post.id);
                                  }
                                });
                              },
                              onLike: () {
                                ref.read(communityProvider.notifier).like(post.id);
                              },
                              onAction: (action) => _onPostAction(post, action),
                            ),
                          );
                        },
                      ),
                            ),
                    ),
                  ),

                  Container(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
                      color: bgColor,
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _textCtrl,
                              enabled: !_sending,
                              maxLength: 2000,
                              maxLines: 4,
                              minLines: 1,
                              textCapitalization: TextCapitalization.sentences,
                              style: TextStyle(color: textDark),
                              decoration: InputDecoration(
                                hintText: l10n.communityComposerHint,
                                hintStyle: TextStyle(color: td(const Color(0xFF9E9E9E), const Color(0xFF9C8D7E)), fontSize: 15),
                                border: InputBorder.none,
                                counterText: '',
                                isDense: true,
                                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),

                          GestureDetector(
                            onTap: () async {
                              final text = _textCtrl.text.trim();
                              if (text.isEmpty || _sending) return;
                              setState(() => _sending = true);
                              try {
                                if (!await _ensureRulesAccepted()) return;
                                await ref
                                    .read(communityProvider.notifier)
                                    .send(text,
                                        category: _categories[selectedTab]);
                              } catch (e) {
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      behavior: SnackBarBehavior.floating,
                                      content: Text(e is CommunityPostRejected
                                          ? l10n.communityPostRejected
                                          : l10n.communityPostFailed),
                                    ),
                                  );
                                }
                                return;
                              } finally {
                                if (mounted) setState(() => _sending = false);
                              }
                              _textCtrl.clear();
                            },
                            child: Container(
                              width: 38,
                              height: 38,
                              decoration: const BoxDecoration(
                                color: purpleSend,
                                shape: BoxShape.circle,
                              ),
                              child: _sending
                                  ? const Padding(
                                      padding: EdgeInsets.all(10),
                                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                    )
                                  : const Icon(
                                      Icons.send_rounded,
                                      color: Colors.white,
                                      size: 18,
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}

enum _PostAction { delete, report, block }

class _PostCard extends StatelessWidget {
  final CommunityPost post;
  final bool expanded;
  final VoidCallback onExpand;
  final VoidCallback onLike;
  final ValueChanged<_PostAction> onAction;
  final Color cardColor;
  final Color softPinkBg;
  final Color textDark;
  final Color textGrey;
  final Color iconGrey;
  final Color loveRed;
  final Color activePillText;

  const _PostCard({
    required this.post,
    required this.expanded,
    required this.onExpand,
    required this.onLike,
    required this.onAction,
    required this.cardColor,
    required this.softPinkBg,
    required this.textDark,
    required this.textGrey,
    required this.iconGrey,
    required this.loveRed,
    required this.activePillText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _Avatar(initials: _getInitials(_displayName(context, post.name))),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _displayName(context, post.name),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _timeAgo(context, post.createdAt),
                      style: TextStyle(
                        fontSize: 12,
                        color: textGrey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<_PostAction>(
                icon: Icon(Icons.more_horiz_rounded, color: iconGrey, size: 22),
                color: cardColor,
                onSelected: onAction,
                itemBuilder: (context) {
                  final l10n = AppLocalizations.of(context);
                  if (post.mine) {
                    return [
                      PopupMenuItem(
                        value: _PostAction.delete,
                        child: Text(l10n.communityMenuDelete, style: TextStyle(color: textDark)),
                      ),
                    ];
                  }
                  return [
                    PopupMenuItem(
                      value: _PostAction.report,
                      child: Text(l10n.communityMenuReport, style: TextStyle(color: textDark)),
                    ),
                    if (post.userId.isNotEmpty)
                      PopupMenuItem(
                        value: _PostAction.block,
                        child: Text(l10n.communityMenuBlock, style: TextStyle(color: textDark)),
                      ),
                  ];
                },
              ),
            ],
          ),

          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.only(left: 48),
            child: Text(
              post.text,
              style: TextStyle(
                height: 1.4,
                fontSize: 15,
                color: textDark,
              ),
            ),
          ),

          const SizedBox(height: 14),

          Padding(
            padding: const EdgeInsets.only(left: 48),
            child: Row(
              children: [
                InkWell(
                  onTap: onLike,
                  borderRadius: BorderRadius.circular(20),
                  child: Row(
                    children: [
                      Icon(
                        post.liked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        size: 18,
                        color: post.liked ? loveRed : iconGrey,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${post.likes}',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: post.liked ? loveRed : textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          if (post.replies.isNotEmpty) ...[
            const SizedBox(height: 16),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(left: 48, right: 0),
                  decoration: BoxDecoration(
                    color: softPinkBg,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: _ReplyCard(reply: post.replies.first, textDark: textDark, textGrey: textGrey),
                ),

                if (post.replies.length > 1)
                  Padding(
                    padding: const EdgeInsets.only(left: 48, top: 8),
                    child: InkWell(
                      onTap: onExpand,
                      borderRadius: BorderRadius.circular(8),
                      child: Text(
                        expanded
                            ? AppLocalizations.of(context).communityHideReplies
                            : AppLocalizations.of(context)
                                .communityViewMoreReplies(post.replies.length - 1),
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: expanded ? textGrey : activePillText,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),

                if (expanded)
                  ...post.replies.skip(1).map(
                        (reply) => Padding(
                      padding: const EdgeInsets.only(left: 48, top: 0),
                      child: _ReplyCard(reply: reply, textDark: textDark, textGrey: textGrey),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ReplyCard extends StatelessWidget {
  final CommunityReply reply;
  final Color textDark;
  final Color textGrey;

  const _ReplyCard({
    required this.reply,
    required this.textDark,
    required this.textGrey,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Avatar(initials: _getInitials(_displayName(context, reply.name)), size: 26),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      _displayName(context, reply.name),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _timeAgo(context, reply.createdAt),
                      style: TextStyle(
                        fontSize: 11,
                        color: textGrey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  reply.text,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: textDark,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String initials;
  final double size;

  const _Avatar({
    required this.initials,
    this.size = 32,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;

    switch (initials) {
      case 'DP':
        bgColor = const Color(0xFFC8F0D6);
        textColor = const Color(0xFF127A4B);
        break;
      case 'SK':
        bgColor = const Color(0xFFFADDE1);
        textColor = const Color(0xFFD14A5A);
        break;
      case 'AP':
        bgColor = const Color(0xFFFFF2CA);
        textColor = const Color(0xFFC78724);
        break;
      case 'JL':
        bgColor = const Color(0xFFE4E0F6);
        textColor = const Color(0xFF6D59B6);
        break;
      default:
        bgColor = const Color(0xFFF3F4F6);
        textColor = const Color(0xFF4B5563);
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: size * 0.40,
            color: textColor,
          ),
        ),
      ),
    );
  }
}