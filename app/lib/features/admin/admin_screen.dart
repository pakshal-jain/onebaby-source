import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api/api_client.dart';
import '../../core/theme/designer_tokens.dart';
import '../../l10n/generated/app_localizations.dart';
import '../auth/auth_provider.dart';

const _kAdmin = Color(0xFFC26A4F);
const _kAdminDark = Color(0xFFB5603A);
const _kAdminLight = Color(0xFFD4896A);
Color get _kBg => td(const Color(0xFFF7EDE4), const Color(0xFF1C1613));
Color get _kSurface => td(Colors.white, const Color(0xFF2A211B));
Color get _kText => td(const Color(0xFF3D2010), const Color(0xFFF2E9DF));
const _kTextSoft = Color(0xFF8A7060);

final _statsProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  try {
    final data = await ApiClient().get('/api/admin/stats');
    return Map<String, dynamic>.from(data ?? {});
  } catch (_) {
    return {};
  }
});

final _usersProvider = FutureProvider<List<dynamic>>((ref) async {
  try {
    final data = await ApiClient().get('/api/admin/users');
    if (data is List) return data;
    if (data is Map) return List<dynamic>.from(data['users'] ?? []);
    return [];
  } catch (_) {
    return [];
  }
});

final _messagesProvider = FutureProvider<List<dynamic>>((ref) async {
  try {
    final data = await ApiClient().get('/api/admin/messages');
    if (data is List) return data;
    if (data is Map) return List<dynamic>.from(data['messages'] ?? []);
    return [];
  } catch (_) {
    return [];
  }
});

final _promptsProvider = FutureProvider<List<dynamic>>((ref) async {
  try {
    final data = await ApiClient().get('/api/admin/prompts');
    if (data is List) return data;
    if (data is Map) return List<dynamic>.from(data['prompts'] ?? []);
    return [];
  } catch (_) {
    return [];
  }
});

final _samplesProvider = FutureProvider<List<dynamic>>((ref) async {
  try {
    final data = await ApiClient().get('/api/admin/cry-samples');
    if (data is List) return data;
    if (data is Map) return List<dynamic>.from(data['samples'] ?? []);
    return [];
  } catch (_) {
    return [];
  }
});

final _toolsProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  Map<String, dynamic> _normalize(dynamic data) {
    if (data is! Map) return {};
    final m = Map<String, dynamic>.from(data);

    if (m['config'] is List) {
      List hiddenTools = [];
      Map customizations = {};
      for (final raw in (m['config'] as List)) {
        if (raw is! Map) continue;
        final row = Map<String, dynamic>.from(raw);
        final key = (row['key'] ?? '').toString();
        final body = row['body'];
        if (body is! String || body.isEmpty) continue;
        try {
          final parsed = jsonDecode(body);
          if (key == 'config_hidden_tools' || key == 'hidden_tools') {
            if (parsed is List) hiddenTools = parsed;
          } else if (key == 'config_tool_customizations' ||
              key == 'tool_customizations') {
            if (parsed is Map) customizations = parsed;
          }
        } catch (_) {
        }
      }
      return {
        'hiddenTools': hiddenTools,
        'customizations': customizations,
      };
    }

    return {
      ...m,
      'hiddenTools':
          m['hiddenTools'] ?? m['hidden_tools'] ?? m['hidden'] ?? [],
      'customizations':
          m['customizations'] ?? m['custom'] ?? m['customization'] ?? {},
    };
  }

  try {
    final data = await ApiClient().get('/api/admin/config');
    return _normalize(data);
  } catch (_) {
    try {
      final data = await ApiClient().get('/api/app/config/tools');
      return _normalize(data);
    } catch (_) {
      return {};
    }
  }
});

class AdminScreen extends ConsumerStatefulWidget {
  const AdminScreen({super.key});

  @override
  ConsumerState<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends ConsumerState<AdminScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _tabIndex = 0;

  List<_AdminTab> _tabs(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return [
      _AdminTab(icon: Icons.dashboard_rounded, label: l10n.adminTabDashboard),
      _AdminTab(icon: Icons.people_alt_rounded, label: l10n.adminTabUsers),
      _AdminTab(icon: Icons.chat_bubble_outline_rounded, label: l10n.adminTabMessages),
      _AdminTab(icon: Icons.psychology_rounded, label: l10n.adminTabPrompts),
      _AdminTab(icon: Icons.mic_rounded, label: l10n.adminTabSamples),
      _AdminTab(icon: Icons.build_rounded, label: l10n.adminTabTools),
    ];
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() => _tabIndex = _tabController.index);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    final user = auth.user;

    if (user == null || !user.isAdmin) {
      return Scaffold(
        backgroundColor: _kBg,
        appBar: AppBar(
          backgroundColor: _kBg,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new_rounded, color: _kText),
            onPressed: () => context.canPop() ? context.pop() : context.go('/main'),
          ),
          title: Text(
            AppLocalizations.of(context).adminPanelTitle,
            style: TextStyle(
              fontFamily: 'Nunito',
              fontWeight: FontWeight.w800,
              color: _kText,
            ),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.lock_rounded, size: 64, color: _kTextSoft),
              SizedBox(height: 16),
              Text(
                AppLocalizations.of(context).adminNoAccessTitle,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: _kText,
                ),
              ),
              SizedBox(height: 8),
              Text(
                AppLocalizations.of(context).adminAccessRequiredBody,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 15,
                  color: _kTextSoft,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: _kBg,
      body: NestedScrollView(
        headerSliverBuilder: (context, _) => [
          SliverAppBar(
            pinned: true,
            backgroundColor: _kBg,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios_new_rounded, color: _kText),
              onPressed: () => context.canPop() ? context.pop() : context.go('/main'),
            ),
            title: Text(
              AppLocalizations.of(context).adminPanelTitle,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: _kText,
              ),
            ),
            centerTitle: true,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(48),
              child: Container(
                color: _kBg,
                child: TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  indicatorColor: _kAdmin,
                  indicatorWeight: 3,
                  labelColor: _kAdmin,
                  unselectedLabelColor: _kTextSoft,
                  labelStyle: const TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  tabs: _tabs(context)
                      .map((t) => Tab(icon: Icon(t.icon, size: 18), text: t.label))
                      .toList(),
                ),
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: const [
            _DashboardTab(),
            _UsersTab(),
            _MessagesTab(),
            _PromptsTab(),
            _SamplesTab(),
            _ToolsTab(),
          ],
        ),
      ),
    );
  }
}

class _AdminTab {
  final IconData icon;
  final String label;
  const _AdminTab({required this.icon, required this.label});
}

class _DashboardTab extends ConsumerWidget {
  const _DashboardTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(_statsProvider);

    return statsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator(color: _kAdmin)),
      error: (e, _) => _ErrorView(message: e.toString()),
      data: (stats) {
        final l10n = AppLocalizations.of(context);
        final cards = [
          _StatCard(
            label: l10n.adminStatTotalUsers,
            value: '${stats['totalUsers'] ?? stats['users'] ?? 0}',
            icon: Icons.people_alt_rounded,
            color: _kAdmin,
          ),
          _StatCard(
            label: l10n.adminStatActiveUsers,
            value: '${stats['activeUsers'] ?? stats['active'] ?? 0}',
            icon: Icons.person_rounded,
            color: const Color(0xFF5BAF7A),
          ),
          _StatCard(
            label: l10n.adminStatMessages,
            value: '${stats['totalMessages'] ?? stats['messages'] ?? 0}',
            icon: Icons.chat_bubble_outline_rounded,
            color: const Color(0xFF4A90D9),
          ),
          _StatCard(
            label: l10n.adminStatCryAnalyses,
            value: '${stats['totalAnalyses'] ?? stats['analyses'] ?? 0}',
            icon: Icons.mic_rounded,
            color: _kAdminLight,
          ),
          _StatCard(
            label: l10n.adminStatPrompts,
            value: '${stats['totalPrompts'] ?? stats['prompts'] ?? 0}',
            icon: Icons.psychology_rounded,
            color: const Color(0xFF9C6FDE),
          ),
          _StatCard(
            label: l10n.adminStatCrySamples,
            value: '${stats['totalSamples'] ?? stats['samples'] ?? 0}',
            icon: Icons.library_music_rounded,
            color: const Color(0xFFE0A84F),
          ),
        ];

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [_kAdminDark, _kAdmin, _kAdminLight],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.admin_panel_settings_rounded,
                              color: Colors.white, size: 24),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          AppLocalizations.of(context).adminDashboardHeading,
                          style: const TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppLocalizations.of(context).adminPlatformOverviewSubtitle,
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 13,
                        color: Colors.white.withOpacity(0.85),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                AppLocalizations.of(context).adminPlatformStatsHeading,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: _kText,
                ),
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.5,
                children: cards,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _kSurface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.12),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: color,
                ),
              ),
              Text(
                label,
                style: const TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: _kTextSoft,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _UsersTab extends ConsumerStatefulWidget {
  const _UsersTab();

  @override
  ConsumerState<_UsersTab> createState() => _UsersTabState();
}

class _UsersTabState extends ConsumerState<_UsersTab> {
  String _search = '';
  String _roleFilter = 'all';

  @override
  Widget build(BuildContext context) {
    final usersAsync = ref.watch(_usersProvider);

    return usersAsync.when(
      loading: () => const Center(child: CircularProgressIndicator(color: _kAdmin)),
      error: (e, _) => _ErrorView(message: e.toString()),
      data: (users) {
        var filtered = users.where((u) {
          final name = (u['displayName'] ?? u['name'] ?? '').toString().toLowerCase();
          final email = (u['email'] ?? '').toString().toLowerCase();
          final q = _search.toLowerCase();
          final matchSearch = q.isEmpty || name.contains(q) || email.contains(q);
          final matchRole = _roleFilter == 'all' ||
              (_roleFilter == 'admin' && (u['isAdmin'] == true)) ||
              (_roleFilter == 'user' && (u['isAdmin'] != true)) ||
              (_roleFilter == 'banned' && (u['isBanned'] == true));
          return matchSearch && matchRole;
        }).toList();

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Column(
                children: [
                  TextField(
                    onChanged: (v) => setState(() => _search = v),
                    decoration: InputDecoration(
                      hintText: AppLocalizations.of(context).adminSearchUsersHint,
                      hintStyle: const TextStyle(fontFamily: 'Nunito', color: _kTextSoft),
                      prefixIcon: const Icon(Icons.search_rounded, color: _kTextSoft, size: 20),
                      filled: true,
                      fillColor: _kSurface,
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _FilterChip(label: AppLocalizations.of(context).adminFilterAll, value: 'all', selected: _roleFilter, onTap: (v) => setState(() => _roleFilter = v)),
                        const SizedBox(width: 8),
                        _FilterChip(label: AppLocalizations.of(context).adminFilterAdmins, value: 'admin', selected: _roleFilter, onTap: (v) => setState(() => _roleFilter = v)),
                        const SizedBox(width: 8),
                        _FilterChip(label: AppLocalizations.of(context).adminFilterUsers, value: 'user', selected: _roleFilter, onTap: (v) => setState(() => _roleFilter = v)),
                        const SizedBox(width: 8),
                        _FilterChip(label: AppLocalizations.of(context).adminFilterBanned, value: 'banned', selected: _roleFilter, onTap: (v) => setState(() => _roleFilter = v)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: filtered.isEmpty
                  ? _EmptyView(message: AppLocalizations.of(context).adminNoUsersFound)
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                      itemCount: filtered.length,
                      itemBuilder: (context, i) {
                        final u = filtered[i];
                        return _UserCard(
                          user: u,
                          onAction: () {
                            ref.invalidate(_usersProvider);
                          },
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}

class _UserCard extends ConsumerStatefulWidget {
  final Map<String, dynamic> user;
  final VoidCallback onAction;

  const _UserCard({required this.user, required this.onAction});

  @override
  ConsumerState<_UserCard> createState() => _UserCardState();
}

class _UserCardState extends ConsumerState<_UserCard> {
  bool _loading = false;

  Future<void> _setRole(String role) async {
    setState(() => _loading = true);
    try {
      await ApiClient().patch('/api/admin/users/${widget.user['_id'] ?? widget.user['id']}/role',
          data: {'role': role});
      widget.onAction();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).adminErrorWithMessage(e.toString()))));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _toggleBan() async {
    final id = widget.user['_id'] ?? widget.user['id'];
    final banned = widget.user['isBanned'] == true;
    setState(() => _loading = true);
    try {
      if (banned) {
        await ApiClient().post('/api/admin/users/$id/unban');
      } else {
        await ApiClient().post('/api/admin/users/$id/ban');
      }
      widget.onAction();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).adminErrorWithMessage(e.toString()))));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _deleteUser() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.adminDeleteUserTitle),
        content: Text(l10n.adminDeleteUserBody(
            (widget.user['displayName'] ?? widget.user['email']).toString())),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.adminCancelButton)),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.adminDeleteButton, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final id = widget.user['_id'] ?? widget.user['id'];
    setState(() => _loading = true);
    try {
      await ApiClient().delete('/api/admin/users/$id');
      widget.onAction();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).adminErrorWithMessage(e.toString()))));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final u = widget.user;
    final name = u['displayName'] ?? u['name'] ?? l10n.adminUnknownLabel;
    final email = u['email'] ?? '';
    final isAdmin = u['isAdmin'] == true;
    final isBanned = u['isBanned'] == true;
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _kSurface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: _kAdmin.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                initial,
                style: const TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: _kAdmin,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        name.toString(),
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: _kText,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (isAdmin) ...[
                      const SizedBox(width: 6),
                      _Badge(label: l10n.adminBadgeAdmin, color: _kAdmin),
                    ],
                    if (isBanned) ...[
                      const SizedBox(width: 6),
                      _Badge(label: l10n.adminBadgeBanned, color: Colors.red),
                    ],
                  ],
                ),
                Text(
                  email.toString(),
                  style: const TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 12,
                    color: _kTextSoft,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (_loading)
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2, color: _kAdmin),
            )
          else
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert_rounded, color: _kTextSoft, size: 20),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              onSelected: (v) {
                switch (v) {
                  case 'make_admin': _setRole('admin'); break;
                  case 'make_user': _setRole('user'); break;
                  case 'ban': _toggleBan(); break;
                  case 'delete': _deleteUser(); break;
                }
              },
              itemBuilder: (_) => [
                if (!isAdmin)
                  PopupMenuItem(value: 'make_admin', child: Text(l10n.adminMakeAdminAction)),
                if (isAdmin)
                  PopupMenuItem(value: 'make_user', child: Text(l10n.adminRemoveAdminAction)),
                PopupMenuItem(
                  value: 'ban',
                  child: Text(isBanned ? l10n.adminUnbanUserAction : l10n.adminBanUserAction),
                ),
                PopupMenuItem(
                  value: 'delete',
                  child: Text(l10n.adminDeleteButton, style: const TextStyle(color: Colors.red)),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _MessagesTab extends ConsumerStatefulWidget {
  const _MessagesTab();

  @override
  ConsumerState<_MessagesTab> createState() => _MessagesTabState();
}

class _MessagesTabState extends ConsumerState<_MessagesTab> {
  final Set<String> _selected = {};
  bool _selectMode = false;

  @override
  Widget build(BuildContext context) {
    final msgsAsync = ref.watch(_messagesProvider);
    final l10n = AppLocalizations.of(context);

    return msgsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator(color: _kAdmin)),
      error: (e, _) => _ErrorView(message: e.toString()),
      data: (msgs) => Column(
        children: [
          if (_selectMode)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: _kAdmin.withOpacity(0.08),
              child: Row(
                children: [
                  Text(
                    l10n.adminSelectedCount(_selected.length),
                    style: const TextStyle(
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w700,
                      color: _kAdmin,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: () => setState(() {
                      _selected.clear();
                      _selectMode = false;
                    }),
                    child: Text(l10n.adminCancelButton),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    icon: const Icon(Icons.delete_rounded, size: 16),
                    label: Text(l10n.adminDeleteButton, style: const TextStyle(fontFamily: 'Nunito')),
                    onPressed: _selected.isEmpty ? null : () => _bulkDelete(context),
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Text(
                  l10n.adminMessagesCount(msgs.length),
                  style: const TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _kTextSoft,
                  ),
                ),
                const Spacer(),
                if (!_selectMode)
                  TextButton.icon(
                    onPressed: () => setState(() => _selectMode = true),
                    icon: const Icon(Icons.checklist_rounded, size: 16, color: _kAdmin),
                    label: Text(
                      l10n.adminSelectAction,
                      style: const TextStyle(
                          fontFamily: 'Nunito',
                          fontWeight: FontWeight.w700,
                          color: _kAdmin),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: msgs.isEmpty
                ? _EmptyView(message: l10n.adminNoMessages)
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                    itemCount: msgs.length,
                    itemBuilder: (context, i) {
                      final m = msgs[i];
                      final id = (m['_id'] ?? m['id'] ?? '$i').toString();
                      final isSelected = _selected.contains(id);
                      return _MessageCard(
                        msg: m,
                        selected: isSelected,
                        selectMode: _selectMode,
                        onTap: _selectMode
                            ? () => setState(() {
                                  if (isSelected) _selected.remove(id);
                                  else _selected.add(id);
                                })
                            : null,
                        onDelete: () => _deleteMessage(context, id),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteMessage(BuildContext context, String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(context).adminDeleteMessageTitle),
        content: Text(AppLocalizations.of(context).adminDeleteMessageBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(AppLocalizations.of(context).adminCancelButton)),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(AppLocalizations.of(context).adminDeleteButton, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ApiClient().delete('/api/admin/messages/$id');
      ref.invalidate(_messagesProvider);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).adminErrorWithMessage(e.toString()))));
      }
    }
  }

  Future<void> _bulkDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(context).adminDeleteMessagesTitle),
        content: Text(AppLocalizations.of(context).adminDeleteMessagesBody(_selected.length)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(AppLocalizations.of(context).adminCancelButton)),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(AppLocalizations.of(context).adminDeleteButton, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ApiClient().post('/api/admin/messages/bulk-delete', data: {'ids': _selected.toList()});
      setState(() {
        _selected.clear();
        _selectMode = false;
      });
      ref.invalidate(_messagesProvider);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).adminErrorWithMessage(e.toString()))));
      }
    }
  }
}

class _MessageCard extends StatelessWidget {
  final Map<String, dynamic> msg;
  final bool selected;
  final bool selectMode;
  final VoidCallback? onTap;
  final VoidCallback onDelete;

  const _MessageCard({
    required this.msg,
    required this.selected,
    required this.selectMode,
    this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final role = (msg['role'] ?? 'user').toString();
    final content = (msg['content'] ?? '').toString();
    final user = msg['userId'] ?? msg['user'] ?? {};
    final userName = user is Map
        ? (user['displayName'] ?? user['name'] ?? l10n.adminUnknownLabel).toString()
        : user.toString();
    final isAssistant = role == 'assistant';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? _kAdmin.withOpacity(0.08) : _kSurface,
          borderRadius: BorderRadius.circular(16),
          border: selected ? Border.all(color: _kAdmin, width: 1.5) : null,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2)),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (selectMode)
              Padding(
                padding: const EdgeInsets.only(right: 10, top: 2),
                child: Icon(
                  selected ? Icons.check_circle_rounded : Icons.circle_outlined,
                  color: selected ? _kAdmin : _kTextSoft,
                  size: 20,
                ),
              ),
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: (isAssistant ? const Color(0xFF4A90D9) : _kAdmin).withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isAssistant ? Icons.smart_toy_rounded : Icons.person_rounded,
                size: 16,
                color: isAssistant ? const Color(0xFF4A90D9) : _kAdmin,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _Badge(
                        label: isAssistant ? l10n.adminBadgeAi : l10n.adminBadgeUser,
                        color: isAssistant ? const Color(0xFF4A90D9) : _kAdmin,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          userName,
                          style: const TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 12,
                            color: _kTextSoft,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    content.length > 120 ? '${content.substring(0, 120)}…' : content,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 13,
                      color: _kText,
                    ),
                  ),
                ],
              ),
            ),
            if (!selectMode)
              IconButton(
                icon: const Icon(Icons.delete_outline_rounded, color: Colors.red, size: 18),
                onPressed: onDelete,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              ),
          ],
        ),
      ),
    );
  }
}

class _PromptsTab extends ConsumerStatefulWidget {
  const _PromptsTab();

  @override
  ConsumerState<_PromptsTab> createState() => _PromptsTabState();
}

class _PromptsTabState extends ConsumerState<_PromptsTab> {
  @override
  Widget build(BuildContext context) {
    final promptsAsync = ref.watch(_promptsProvider);

    final l10n = AppLocalizations.of(context);
    return promptsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator(color: _kAdmin)),
      error: (e, _) => _ErrorView(message: e.toString()),
      data: (prompts) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Text(
                  l10n.adminPromptsCount(prompts.length),
                  style: const TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _kTextSoft,
                  ),
                ),
                const Spacer(),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kAdmin,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  ),
                  icon: const Icon(Icons.add_rounded, size: 16),
                  label: Text(l10n.adminNewButton, style: const TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w700)),
                  onPressed: () => _showPromptDialog(context),
                ),
              ],
            ),
          ),
          Expanded(
            child: prompts.isEmpty
                ? _EmptyView(message: l10n.adminNoPrompts)
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                    itemCount: prompts.length,
                    itemBuilder: (context, i) {
                      final p = prompts[i];
                      return _PromptCard(
                        prompt: p,
                        onEdit: () => _showPromptDialog(context, existing: p),
                        onDelete: () => _deletePrompt(context, p),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Future<void> _showPromptDialog(BuildContext context, {Map<String, dynamic>? existing}) async {
    final nameCtrl = TextEditingController(text: existing?['name'] ?? '');
    final contentCtrl = TextEditingController(text: existing?['content'] ?? '');
    final isEdit = existing != null;

    try {
      final l10n = AppLocalizations.of(context);
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(isEdit ? l10n.adminEditPromptTitle : l10n.adminNewPromptTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(labelText: l10n.adminNameFieldLabel),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: contentCtrl,
                decoration: InputDecoration(labelText: l10n.adminContentFieldLabel),
                maxLines: 4,
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.adminCancelButton)),
            TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.adminSaveButton)),
          ],
        ),
      );

      if (confirmed != true) return;
      try {
        if (isEdit) {
          await ApiClient().put(
            '/api/admin/prompts/${existing['_id'] ?? existing['id']}',
            data: {'name': nameCtrl.text, 'content': contentCtrl.text},
          );
        } else {
          await ApiClient().post(
            '/api/admin/prompts',
            data: {'name': nameCtrl.text, 'content': contentCtrl.text},
          );
        }
        ref.invalidate(_promptsProvider);
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).adminErrorWithMessage(e.toString()))));
        }
      }
    } finally {
      nameCtrl.dispose();
      contentCtrl.dispose();
    }
  }

  Future<void> _deletePrompt(BuildContext context, Map<String, dynamic> p) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.adminDeletePromptTitle),
        content: Text(l10n.adminDeletePromptBody((p['name'] ?? l10n.adminThisPromptFallback).toString())),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(AppLocalizations.of(context).adminCancelButton)),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(AppLocalizations.of(context).adminDeleteButton, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ApiClient().delete('/api/admin/prompts/${p['_id'] ?? p['id']}');
      ref.invalidate(_promptsProvider);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).adminErrorWithMessage(e.toString()))));
      }
    }
  }
}

class _PromptCard extends StatelessWidget {
  final Map<String, dynamic> prompt;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _PromptCard({required this.prompt, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = (prompt['name'] ?? l10n.adminUntitledLabel).toString();
    final content = (prompt['content'] ?? '').toString();
    final isActive = prompt['isActive'] != false;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _kSurface,
        borderRadius: BorderRadius.circular(16),
        border: isActive ? Border.all(color: _kAdmin.withOpacity(0.2)) : null,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFF9C6FDE).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.psychology_rounded, color: Color(0xFF9C6FDE), size: 16),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  name,
                  style: TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: _kText,
                  ),
                ),
              ),
              if (isActive) _Badge(label: l10n.adminBadgeActive, color: const Color(0xFF5BAF7A)),
              const SizedBox(width: 4),
              IconButton(
                icon: const Icon(Icons.edit_rounded, size: 16, color: _kAdmin),
                onPressed: onEdit,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline_rounded, size: 16, color: Colors.red),
                onPressed: onDelete,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              ),
            ],
          ),
          if (content.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              content.length > 100 ? '${content.substring(0, 100)}…' : content,
              style: const TextStyle(
                fontFamily: 'Nunito',
                fontSize: 12,
                color: _kTextSoft,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SamplesTab extends ConsumerStatefulWidget {
  const _SamplesTab();

  @override
  ConsumerState<_SamplesTab> createState() => _SamplesTabState();
}

class _SamplesTabState extends ConsumerState<_SamplesTab> {
  @override
  Widget build(BuildContext context) {
    final samplesAsync = ref.watch(_samplesProvider);

    final l10n = AppLocalizations.of(context);
    return samplesAsync.when(
      loading: () => const Center(child: CircularProgressIndicator(color: _kAdmin)),
      error: (e, _) => _ErrorView(message: e.toString()),
      data: (samples) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Text(
                  l10n.adminSamplesCount(samples.length),
                  style: const TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _kTextSoft,
                  ),
                ),
                const Spacer(),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _kAdmin,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  ),
                  icon: const Icon(Icons.add_rounded, size: 16),
                  label: Text(l10n.adminNewButton, style: const TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w700)),
                  onPressed: () => _showSampleDialog(context),
                ),
              ],
            ),
          ),
          Expanded(
            child: samples.isEmpty
                ? _EmptyView(message: l10n.adminNoCrySamples)
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                    itemCount: samples.length,
                    itemBuilder: (context, i) {
                      final s = samples[i];
                      return _SampleCard(
                        sample: s,
                        onEdit: () => _showSampleDialog(context, existing: s),
                        onDelete: () => _deleteSample(context, s),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Future<void> _showSampleDialog(BuildContext context, {Map<String, dynamic>? existing}) async {
    final labelCtrl = TextEditingController(text: existing?['label'] ?? '');
    final urlCtrl = TextEditingController(text: existing?['url'] ?? existing?['audioUrl'] ?? '');
    final notesCtrl = TextEditingController(text: existing?['notes'] ?? '');
    final isEdit = existing != null;

    try {
      final l10n = AppLocalizations.of(context);
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(isEdit ? l10n.adminEditSampleTitle : l10n.adminNewCrySampleTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: labelCtrl, decoration: InputDecoration(labelText: l10n.adminLabelFieldHint)),
              const SizedBox(height: 8),
              TextField(controller: urlCtrl, decoration: InputDecoration(labelText: l10n.adminAudioUrlFieldLabel)),
              const SizedBox(height: 8),
              TextField(controller: notesCtrl, decoration: InputDecoration(labelText: l10n.adminNotesFieldLabel), maxLines: 2),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.adminCancelButton)),
            TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.adminSaveButton)),
          ],
        ),
      );
      if (confirmed != true) return;
      try {
        if (isEdit) {
          await ApiClient().put(
            '/api/admin/cry-samples/${existing['_id'] ?? existing['id']}',
            data: {'label': labelCtrl.text, 'url': urlCtrl.text, 'notes': notesCtrl.text},
          );
        } else {
          await ApiClient().post(
            '/api/admin/cry-samples',
            data: {'label': labelCtrl.text, 'url': urlCtrl.text, 'notes': notesCtrl.text},
          );
        }
        ref.invalidate(_samplesProvider);
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).adminErrorWithMessage(e.toString()))));
        }
      }
    } finally {
      labelCtrl.dispose();
      urlCtrl.dispose();
      notesCtrl.dispose();
    }
  }

  Future<void> _deleteSample(BuildContext context, Map<String, dynamic> s) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.adminDeleteSampleTitle),
        content: Text(l10n.adminDeleteSampleBody((s['label'] ?? l10n.adminThisSampleFallback).toString())),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(AppLocalizations.of(context).adminCancelButton)),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(AppLocalizations.of(context).adminDeleteButton, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ApiClient().delete('/api/admin/cry-samples/${s['_id'] ?? s['id']}');
      ref.invalidate(_samplesProvider);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).adminErrorWithMessage(e.toString()))));
      }
    }
  }
}

class _SampleCard extends StatelessWidget {
  final Map<String, dynamic> sample;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _SampleCard({required this.sample, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final label = (sample['label'] ?? AppLocalizations.of(context).adminUnknownLabel).toString();
    final url = (sample['url'] ?? sample['audioUrl'] ?? '').toString();
    final notes = (sample['notes'] ?? '').toString();

    final labelColors = {
      'hunger': const Color(0xFFE0A84F),
      'pain': Colors.red,
      'tired': const Color(0xFF4A90D9),
      'discomfort': const Color(0xFF9C6FDE),
      'gas': const Color(0xFF5BAF7A),
    };
    final c = labelColors[label.toLowerCase()] ?? _kAdmin;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _kSurface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: c.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.mic_rounded, color: c, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: _kText,
                      ),
                    ),
                    const SizedBox(width: 6),
                    _Badge(label: label, color: c),
                  ],
                ),
                if (url.isNotEmpty)
                  Text(
                    url.length > 40 ? '${url.substring(0, 40)}…' : url,
                    style: const TextStyle(fontFamily: 'Nunito', fontSize: 11, color: _kTextSoft),
                  ),
                if (notes.isNotEmpty)
                  Text(
                    notes,
                    style: const TextStyle(fontFamily: 'Nunito', fontSize: 12, color: _kTextSoft),
                  ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_rounded, size: 16, color: _kAdmin),
            onPressed: onEdit,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded, size: 16, color: Colors.red),
            onPressed: onDelete,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          ),
        ],
      ),
    );
  }
}

class _ToolsTab extends ConsumerStatefulWidget {
  const _ToolsTab();

  @override
  ConsumerState<_ToolsTab> createState() => _ToolsTabState();
}

class _ToolsTabState extends ConsumerState<_ToolsTab> {
  Map<String, bool> _hidden = {};
  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    final toolsAsync = ref.watch(_toolsProvider);

    return toolsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator(color: _kAdmin)),
      error: (e, _) => _ErrorView(message: e.toString()),
      data: (config) {
        final l10n = AppLocalizations.of(context);
        final tools = config['tools'] as List? ?? _defaultTools(context);
        if (_hidden.isEmpty) {
          final hiddenList = config['hiddenTools'] as List? ?? [];
          for (final t in tools) {
            final id = (t['id'] ?? t['name'] ?? '').toString();
            _hidden[id] = hiddenList.contains(id);
          }
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _kAdmin.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: _kAdmin.withOpacity(0.15)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.build_rounded, color: _kAdmin, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.adminToggleToolVisibilityBody,
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: _kText,
                        ),
                      ),
                    ),
                    if (_saving)
                      const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2, color: _kAdmin),
                      )
                    else
                      TextButton(
                        onPressed: () => _saveHidden(context),
                        child: Text(
                          l10n.adminSaveButton,
                          style: const TextStyle(
                            fontFamily: 'Nunito',
                            fontWeight: FontWeight.w700,
                            color: _kAdmin,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ...tools.map((t) {
                final id = (t['id'] ?? t['name'] ?? '').toString();
                final label = (t['label'] ?? t['name'] ?? id).toString();
                final icon = _toolIcon(id);
                final isHidden = _hidden[id] ?? false;

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: _kSurface,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(7),
                        decoration: BoxDecoration(
                          color: (isHidden ? _kTextSoft : _kAdmin).withOpacity(0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          icon,
                          color: isHidden ? _kTextSoft : _kAdmin,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          label,
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isHidden ? _kTextSoft : _kText,
                          ),
                        ),
                      ),
                      Switch(
                        value: !isHidden,
                        onChanged: (v) => setState(() => _hidden[id] = !v),
                        activeColor: _kAdmin,
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Future<void> _saveHidden(BuildContext context) async {
    setState(() => _saving = true);
    try {
      final hiddenList =
          _hidden.entries.where((e) => e.value).map((e) => e.key).toList();
      await ApiClient().put(
        '/api/admin/config/hidden_tools',
        data: {
          'body': jsonEncode(hiddenList),
          'description': 'List of tool ids hidden from the home grid.',
        },
      );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).adminHiddenToolsSaved)),
        );
      }
      ref.invalidate(_toolsProvider);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).adminSaveHiddenToolsFailed(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  IconData _toolIcon(String id) {
    switch (id) {
      case 'cry_analyzer': return Icons.mic_rounded;
      case 'sleep_tracker': return Icons.bedtime_rounded;
      case 'tracker': return Icons.track_changes_rounded;
      case 'vaccination': return Icons.vaccines_rounded;
      case 'reminders': return Icons.notifications_active_rounded;
      case 'memories': return Icons.photo_album_rounded;
      case 'community': return Icons.people_rounded;
      case 'sounds': return Icons.music_note_rounded;
      case 'tips': return Icons.lightbulb_rounded;
      case 'water': return Icons.water_drop_rounded;
      default: return Icons.build_rounded;
    }
  }
}

List<Map<String, String>> _defaultTools(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return [
    {'id': 'cry_analyzer', 'label': l10n.adminDefaultToolCryAnalyzer},
    {'id': 'sleep_tracker', 'label': l10n.adminDefaultToolSleepTracker},
    {'id': 'tracker', 'label': l10n.adminDefaultToolDailyTracker},
    {'id': 'vaccination', 'label': l10n.adminDefaultToolVaccination},
    {'id': 'reminders', 'label': l10n.adminDefaultToolReminders},
    {'id': 'memories', 'label': l10n.adminDefaultToolMemories},
    {'id': 'community', 'label': l10n.adminDefaultToolCommunity},
    {'id': 'sounds', 'label': l10n.adminDefaultToolSoothingSounds},
    {'id': 'tips', 'label': l10n.adminDefaultToolTipsAdvice},
    {'id': 'water', 'label': l10n.adminDefaultToolWaterTracker},
  ];
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;

  const _Badge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Nunito',
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      );
}

class _FilterChip extends StatelessWidget {
  final String label;
  final String value;
  final String selected;
  final ValueChanged<String> onTap;

  const _FilterChip({
    required this.label,
    required this.value,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = value == selected;
    return GestureDetector(
      onTap: () => onTap(value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? _kAdmin : _kSurface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? _kAdmin : const Color(0xFFE0D5CC)),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Nunito',
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: isSelected ? Colors.white : _kTextSoft,
          ),
        ),
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  final String message;
  const _EmptyView({required this.message});

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.inbox_rounded, size: 48, color: _kTextSoft.withOpacity(0.5)),
            const SizedBox(height: 12),
            Text(
              message,
              style: const TextStyle(
                fontFamily: 'Nunito',
                fontSize: 15,
                color: _kTextSoft,
              ),
            ),
          ],
        ),
      );
}

class _ErrorView extends StatelessWidget {
  final String message;
  const _ErrorView({required this.message});

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline_rounded, size: 48, color: Colors.red),
              const SizedBox(height: 12),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontFamily: 'Nunito', fontSize: 13, color: _kTextSoft),
              ),
            ],
          ),
        ),
      );
}
