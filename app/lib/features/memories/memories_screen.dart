import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../core/api/api_client.dart';
import '../../core/services/image_compress.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/designer_tokens.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../shared/widgets/custome_app_bar.dart';
import '../auth/baby_provider.dart';

class _Memory {
  final String id;
  final String title;
  final String? note;
  final String? photoUrl;
  final DateTime date;
  final String? babyAgeLabel;

  const _Memory({
    required this.id,
    required this.title,
    this.note,
    this.photoUrl,
    required this.date,
    this.babyAgeLabel,
  });

  factory _Memory.fromJson(Map<String, dynamic> j) {
    return _Memory(
      id: j['_id']?.toString() ?? j['id']?.toString() ?? '',
      title: j['title']?.toString() ?? 'Memory',
      note: j['note']?.toString() ?? j['description']?.toString(),
      photoUrl: j['photoUrl']?.toString() ?? j['imageUrl']?.toString(),
      date: _parseDate(j['date'] ?? j['createdAt']),
      babyAgeLabel: j['babyAge']?.toString() ?? j['babyAgeLabel']?.toString(),
    );
  }

  static DateTime _parseDate(dynamic d) {
    if (d == null) return DateTime.now();
    try {
      return DateTime.parse(d.toString()).toLocal();
    } catch (_) {
      return DateTime.now();
    }
  }
}

final memoriesProvider =
StateNotifierProvider.autoDispose<_MemoriesNotifier, AsyncValue<List<_Memory>>>(
      (ref) => _MemoriesNotifier(),
);

class _MemoriesNotifier extends StateNotifier<AsyncValue<List<_Memory>>> {
  final _api = ApiClient();

  _MemoriesNotifier() : super(const AsyncValue.loading()) {
    fetch();
  }

  Future<void> fetch() async {
    state = const AsyncValue.loading();
    try {
      final res = await _api.get('/api/memories');
      final raw = res is List ? res : (res['memories'] ?? res['data'] ?? []);
      final list = (raw as List)
          .map((e) => _Memory.fromJson(e as Map<String, dynamic>))
          .toList()
        ..sort((a, b) => b.date.compareTo(a.date));
      state = AsyncValue.data(list);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<bool> addMemory({
    required String title,
    String? note,
    File? photo,
    required String? babyAgeLabel,
  }) async {
    try {
      String? photoData;
      if (photo != null) {
        final bytes = await compressImageBytes(await photo.readAsBytes());
        photoData = 'data:image/jpeg;base64,${base64Encode(bytes)}';
      }

      await _api.post('/api/memories', data: {
        'title': title.trim(),
        if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
        if (photoData != null) 'photoUrl': photoData,
        if (babyAgeLabel != null) 'babyAge': babyAgeLabel,
        'date': DateTime.now().toIso8601String(),
      });
      await fetch();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> deleteMemory(String id) async {
    try {
      await _api.delete('/api/memories/$id');
      await fetch();
      return true;
    } catch (_) {
      return false;
    }
  }
}

class MemoriesScreen extends ConsumerWidget {
  const MemoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final memoriesAsync = ref.watch(memoriesProvider);
    final baby = ref.watch(babyProvider);

    return CustomAppBar(
      subtitle: l10n.memoriesScreenSubtitle,
      title: l10n.memoriesScreenTitle,
      imageAsset: 'assets/images/designer/Final2_14-memories__3download.png',
      onBack: () => Navigator.maybePop(context),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        onPressed: () => _showAddMemorySheet(context, ref, baby?.ageDisplay(l10n)),
        icon: const Icon(Icons.add_photo_alternate_rounded, size: 20),
        label: Text(
          l10n.memoriesAddMemoryButton,
          style: const TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w800),
        ),
      ),
      slivers: [
        memoriesAsync.when(
          loading: () => const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) => SliverFillRemaining(
            child: _ErrorState(
              onRetry: () => ref.read(memoriesProvider.notifier).fetch(),
              scheme: scheme,
            ),
          ),
          data: (memories) {
            if (memories.isEmpty) {
              return SliverFillRemaining(
                hasScrollBody: false,
                child: MemoriesEmptyView(
                  onAdd: () => _showAddMemorySheet(context, ref, baby?.ageDisplay(l10n)),
                ),
              );
            }
            return SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.82,
                ),
                delegate: SliverChildBuilderDelegate(
                      (context, index) => _MemoryCard(
                        memory: memories[index],
                        scheme: scheme,
                        onDelete: () => _confirmDeleteMemory(context, ref, memories[index]),
                        onTap: () => _showMemoryDetail(context, memories[index],),
                      ),
                  childCount: memories.length,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Future<void> _confirmDeleteMemory(
      BuildContext context, WidgetRef ref, _Memory memory) async {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: scheme.surfaceContainerHigh,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n.memoriesDeleteConfirmTitle,
          style: TextStyle(
            fontFamily: 'Nunito',
            fontWeight: FontWeight.w900,
            color: scheme.onSurface,
          ),
        ),
        content: Text(
          l10n.memoriesDeleteConfirmBody(memory.title),
          style: TextStyle(fontFamily: 'Nunito', color: scheme.onSurfaceVariant),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              l10n.memoriesCancelButton,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontWeight: FontWeight.w700,
                color: scheme.primary,
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: scheme.error,
              foregroundColor: scheme.onError,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              l10n.memoriesDeleteButton,
              style: const TextStyle(fontFamily: 'Nunito', fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final ok = await ref.read(memoriesProvider.notifier).deleteMemory(memory.id);
    if (context.mounted) {
      final l10n2 = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(ok ? l10n2.memoriesDeletedToast : l10n2.memoriesDeleteFailedToast),
          behavior: SnackBarBehavior.floating,
          backgroundColor: ok ? scheme.primary : scheme.error,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  void _showAddMemorySheet(BuildContext context, WidgetRef ref, String? babyAge) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.3),
      builder: (_) => _AddMemorySheet(
        babyAge: babyAge,
        onAdd: (title, note, photo) async {
          final ok = await ref.read(memoriesProvider.notifier).addMemory(
            title: title,
            note: note,
            photo: photo,
            babyAgeLabel: babyAge,
          );
          if (context.mounted) {
            if (ok) Navigator.pop(context);
            final l10n = AppLocalizations.of(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(ok
                    ? l10n.memoriesSavedToast
                    : l10n.memoriesSaveFailedToast),
                behavior: SnackBarBehavior.floating,
                backgroundColor: ok ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.error,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            );
          }
        },
      ),
    );
  }
}
class _ErrorState extends StatelessWidget {
  final VoidCallback onRetry;
  final ColorScheme scheme;
  const _ErrorState({required this.onRetry, required this.scheme});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline_rounded, size: 48, color: scheme.onSurfaceVariant.withOpacity(0.4)),
          const SizedBox(height: 16),
          FilledButton.tonal(onPressed: onRetry, child: Text(AppLocalizations.of(context).memoriesRetryButton)),
        ],
      ),
    );
  }
}
class _EmptyState extends StatelessWidget {
  const _EmptyState();
  @override
  Widget build(BuildContext context) {
    return Center(child: Text(AppLocalizations.of(context).memoriesNoMemoriesYet));
  }
}

class _MemoryCard extends StatelessWidget {
  final _Memory memory;
  final ColorScheme scheme;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;

  const _MemoryCard({
    required this.memory,
    required this.scheme,
    this.onDelete,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('MMM d, yyyy').format(memory.date);

    return GestureDetector(
      onLongPress: onDelete,
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: scheme.outlineVariant.withOpacity(0.12)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: memory.photoUrl != null && memory.photoUrl!.isNotEmpty
                      ? _memoryImage(memory.photoUrl!)
                      : _placeholder(),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        memory.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: scheme.onSurface,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      if (memory.babyAgeLabel != null)
                        Container(
                          margin: const EdgeInsets.only(bottom: 2),
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: scheme.primary.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            memory.babyAgeLabel!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Nunito',
                              fontSize: 10,
                              color: scheme.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        )
                      else
                        const SizedBox(height: 14),
                      Text(
                        dateStr,
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: scheme.onSurfaceVariant.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (onDelete != null)
              Positioned(
                top: 8,
                right: 8,
                child: Material(
                  color: Colors.black.withOpacity(0.45),
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: onDelete,
                    child: const Padding(
                      padding: EdgeInsets.all(6),
                      child: Icon(
                        Icons.delete_outline_rounded,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _memoryImage(String url) {
    if (url.startsWith('data:image')) {
      try {
        final base64Part = url.split(',').last;
        return Image.memory(
          base64Decode(base64Part),
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _placeholder(),
        );
      } catch (_) {
        return _placeholder();
      }
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _placeholder(),
    );
  }

  Widget _placeholder() => Container(
    color: scheme.primary.withOpacity(0.05),
    child: Center(
      child: Text('📸', style: TextStyle(fontSize: 32, color: scheme.primary.withOpacity(0.4))),
    ),
  );
}
Future<void> _showMemoryDetail(BuildContext context, _Memory memory) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withOpacity(0.5),
    useSafeArea: true,
    builder: (ctx) => _MemoryDetailSheet(
      memory: memory,
      onDelete: () {
        Navigator.of(ctx).pop();
        _confirmDeleteMemory(ctx, memory);
      },
    ),
  );
}class _MemoryDetailSheet extends StatelessWidget {
  final _Memory memory;
  final VoidCallback? onDelete;

  const _MemoryDetailSheet({
    required this.memory,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final media = MediaQuery.of(context);
    final maxSheetHeight = media.size.height * 0.92;
    final dateStr = DateFormat('EEEE, MMMM d, yyyy').format(memory.date);

    return Padding(
      padding: EdgeInsets.only(bottom: media.viewInsets.bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxSheetHeight),
        child: Container(
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 10, bottom: 6),
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: scheme.onSurface.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
                child: Row(
                  children: [
                    _SheetIconButton(
                      icon: Icons.close_rounded,
                      scheme: scheme,
                      onTap: () => Navigator.of(context).pop(),
                    ),
                    const Spacer(),
                    if (onDelete != null)
                      _SheetIconButton(
                        icon: Icons.delete_outline_rounded,
                        scheme: scheme,
                        color: scheme.error,
                        onTap: onDelete!,
                      ),
                  ],
                ),
              ),

              Flexible(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (memory.photoUrl != null &&
                          memory.photoUrl!.isNotEmpty)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: AspectRatio(
                            aspectRatio: 4 / 3,
                            child: _MemoryPhoto(url: memory.photoUrl!),
                          ),
                        )
                      else
                        Container(
                          height: 140,
                          decoration: BoxDecoration(
                            color: scheme.primary.withOpacity(0.06),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Center(
                            child: Text(
                              '📸',
                              style: TextStyle(
                                fontSize: 48,
                                color: scheme.primary.withOpacity(0.4),
                              ),
                            ),
                          ),
                        ),

                      const SizedBox(height: 20),

                      Text(
                        memory.title,
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 26,
                          height: 1.2,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.5,
                          color: scheme.onSurface,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (memory.babyAgeLabel != null &&
                              memory.babyAgeLabel!.isNotEmpty)
                            _InfoChip(
                              icon: Icons.child_care_rounded,
                              label: memory.babyAgeLabel!,
                              bg: scheme.primary.withOpacity(0.08),
                              fg: scheme.primary,
                            ),
                          _InfoChip(
                            icon: Icons.calendar_today_rounded,
                            label: dateStr,
                            bg: scheme.surfaceContainerHighest,
                            fg: scheme.onSurfaceVariant,
                          ),
                        ],
                      ),

                      if (memory.note != null &&
                          memory.note!.trim().isNotEmpty) ...[
                        const SizedBox(height: 24),
                        Text(
                          'About this moment',
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.4,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color:
                              scheme.outlineVariant.withOpacity(0.15),
                            ),
                          ),
                          child: Text(
                            memory.note!,
                            style: TextStyle(
                              fontFamily: 'Nunito',
                              fontSize: 15,
                              height: 1.55,
                              color: scheme.onSurface,
                            ),
                          ),
                        ),
                      ],

                      const SizedBox(height: 28),

                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.check_rounded, size: 20),
                          label: const Text(
                            'Done',
                            style: TextStyle(
                              fontFamily: 'Nunito',
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          style: FilledButton.styleFrom(
                            padding:
                            const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<bool> _confirmDeleteMemory(BuildContext context, _Memory memory) async {
  final scheme = Theme.of(context).colorScheme;

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => Dialog(
      backgroundColor: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: scheme.error.withOpacity(0.10),
              ),
              child: Icon(
                Icons.delete_outline_rounded,
                color: scheme.error,
                size: 28,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Delete this memory?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: scheme.onSurface,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '"${memory.title}" will be permanently removed.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 13,
                height: 1.4,
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(ctx, false),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w700,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.pop(ctx, true),
                    style: FilledButton.styleFrom(
                      backgroundColor: scheme.error,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Delete',
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );

  return confirmed ?? false;
}
class _MemoryPhoto extends StatelessWidget {
  final String url;
  const _MemoryPhoto({required this.url});

  @override
  Widget build(BuildContext context) {
    if (url.startsWith('data:image')) {
      try {
        final base64Part = url.split(',').last;
        return Image.memory(
          base64Decode(base64Part),
          fit: BoxFit.cover,
          width: double.infinity,
          errorBuilder: (_, __, ___) => const _PhotoFallback(),
        );
      } catch (_) {
        return const _PhotoFallback();
      }
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      width: double.infinity,
      loadingBuilder: (ctx, child, progress) {
        if (progress == null) return child;
        return const _PhotoFallback(loading: true);
      },
      errorBuilder: (_, __, ___) => const _PhotoFallback(),
    );
  }
}

class _PhotoFallback extends StatelessWidget {
  final bool loading;
  const _PhotoFallback({this.loading = false});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      color: scheme.primary.withOpacity(0.06),
      alignment: Alignment.center,
      child: loading
          ? SizedBox(
        width: 28,
        height: 28,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: scheme.primary.withOpacity(0.5),
        ),
      )
          : Text(
        '📸',
        style: TextStyle(
          fontSize: 40,
          color: scheme.primary.withOpacity(0.4),
        ),
      ),
    );
  }
}

class _SheetIconButton extends StatelessWidget {
  final IconData icon;
  final ColorScheme scheme;
  final VoidCallback onTap;
  final Color? color;

  const _SheetIconButton({
    required this.icon,
    required this.scheme,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: scheme.surfaceContainerHighest,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(
            icon,
            size: 20,
            color: color ?? scheme.onSurface,
          ),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color bg;
  final Color fg;

  const _InfoChip({
    required this.icon,
    required this.label,
    required this.bg,
    required this.fg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fg),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Nunito',
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

class _AddMemorySheet extends StatefulWidget {
  final String? babyAge;
  final Future<void> Function(String title, String? note, File? photo) onAdd;

  const _AddMemorySheet({this.babyAge, required this.onAdd});

  @override
  State<_AddMemorySheet> createState() => _AddMemorySheetState();
}

class _AddMemorySheetState extends State<_AddMemorySheet> {
  final _titleCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();
  File? _pickedPhoto;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _choosePhotoSource() async {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: scheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.photo_camera_rounded, color: scheme.primary),
                title: Text(l10n.memoriesTakePhoto),
                onTap: () => Navigator.pop(ctx, ImageSource.camera),
              ),
              ListTile(
                leading: Icon(Icons.photo_library_rounded, color: scheme.primary),
                title: Text(l10n.memoriesChooseFromGallery),
                onTap: () => Navigator.pop(ctx, ImageSource.gallery),
              ),
            ],
          ),
        ),
      ),
    );
    if (source != null && mounted) await _pickPhoto(source);
  }

  Future<void> _pickPhoto(ImageSource source) async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: source,
        maxWidth: 1200,
        maxHeight: 1200,
        imageQuality: 85,
      );
      if (picked != null && mounted) {
        setState(() => _pickedPhoto = File(picked.path));
      }
    } catch (_) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        setState(() => _error = source == ImageSource.camera
            ? l10n.memoriesCameraError
            : l10n.memoriesGalleryPermissionError);
      }
    }
  }

  Future<void> _submit() async {
    final title = _titleCtrl.text.trim();
    if (title.isEmpty) {
      setState(() => _error = AppLocalizations.of(context).memoriesTitleRequiredError);
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    await widget.onAdd(title, _noteCtrl.text.trim().isEmpty ? null : _noteCtrl.text.trim(), _pickedPhoto);
    if (mounted) setState(() => _saving = false);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      ),
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 14,
        bottom: 24 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: scheme.outlineVariant.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Text(
                  l10n.memoriesAddNewMemoryTitle,
                  style: TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: scheme.onSurface,
                    letterSpacing: -0.5,
                  ),
                ),
                const Spacer(),
                if (widget.babyAge != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: scheme.primary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      widget.babyAge!,
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 12,
                        color: scheme.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),

            GestureDetector(
              onTap: _saving ? null : _choosePhotoSource,
              child: Container(
                height: 180,
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: scheme.outlineVariant.withOpacity(0.15),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: _pickedPhoto != null
                    ? Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.file(_pickedPhoto!, fit: BoxFit.cover),
                    Positioned(
                      right: 10,
                      top: 10,
                      child: GestureDetector(
                        onTap: () => setState(() => _pickedPhoto = null),
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: scheme.surface.withOpacity(0.8),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.close_rounded,
                            size: 16,
                            color: scheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
                    : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_photo_alternate_rounded,
                      size: 36,
                      color: scheme.primary,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.memoriesTapToAddPhoto,
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: scheme.onSurfaceVariant.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lock_outline_rounded,
                    size: 14,
                    color: scheme.onSurfaceVariant.withOpacity(0.6)),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    l10n.memoriesPhotoPrivacyNotice,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 11.5,
                      height: 1.35,
                      color: scheme.onSurfaceVariant.withOpacity(0.7),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            TextField(
              controller: _titleCtrl,
              textCapitalization: TextCapitalization.sentences,
              style: TextStyle(fontFamily: 'Nunito', fontSize: 15, color: scheme.onSurface),
              decoration: InputDecoration(
                labelText: l10n.memoriesTitleFieldLabel,
                hintText: l10n.memoriesTitleFieldHint,
                prefixIcon: const Icon(Icons.title_rounded, size: 20),
                filled: true,
                fillColor: scheme.surfaceContainerLow,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: scheme.primary.withOpacity(0.5), width: 1),
                ),
              ),
            ),
            const SizedBox(height: 14),

            TextField(
              controller: _noteCtrl,
              textCapitalization: TextCapitalization.sentences,
              minLines: 2,
              maxLines: 4,
              style: TextStyle(fontFamily: 'Nunito', fontSize: 15, color: scheme.onSurface),
              decoration: InputDecoration(
                labelText: l10n.memoriesNoteFieldLabel,
                hintText: l10n.memoriesNoteFieldHint,
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(bottom: 40),
                  child: Icon(Icons.notes_rounded, size: 20),
                ),
                alignLabelWithHint: true,
                filled: true,
                fillColor: scheme.surfaceContainerLow,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: scheme.primary.withOpacity(0.5), width: 1),
                ),
              ),
            ),

            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: scheme.error,
                ),
              ),
            ],

            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _saving ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: scheme.primary,
                foregroundColor: scheme.onPrimary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: _saving
                  ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: scheme.onPrimary,
                ),
              )
                  : Text(
                l10n.memoriesSaveMemoryButton,
                style: const TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}class MemoriesEmptyView extends StatelessWidget {
  const MemoriesEmptyView({super.key, this.onAdd});

  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            cs.surface,
            cs.surface.withOpacity(.96),
          ],
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [

            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: cs.onSecondary,
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.04),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [

                  Semantics(
                    button: true,
                    label: l10n.memoriesAddMemoryButton,
                    child: GestureDetector(
                      onTap: onAdd,
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      color: td(const Color(0xFFEBF3FE), const Color(0xFF243947)),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.1),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.add,
                      size: 48,
                      color: Color(0xFF2962FF),
                    ),
                  ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  Text(
                    l10n.memoriesEmptyTitle,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w900,
                      color: cs.onSurface,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    l10n.memoriesEmptyBody,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      height: 1.5,
                      color: cs.onSurface.withOpacity(.55),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            Container(
              padding: const EdgeInsets.symmetric(
                vertical: 28,
              ),
              decoration: BoxDecoration(
                color: cs.onSecondary,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.04),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _feature(
                      context,
                      Icons.favorite_border_rounded,
                      l10n.memoriesFeaturePrivateTitle,
                      const Color(0xFFF3BF55),
                      l10n.memoriesFeaturePrivateSubtitle,
                      svgAsset:
                          'assets/images/designer/Final2_14-memories__secure-shield-shield-svgrepo-com.svg',
                    ),
                  ),
                  Expanded(
                    child: _feature(
                      context,
                      Icons.cloud_done_outlined,
                      l10n.memoriesFeatureBackupTitle,
                      const Color(0xFF8FD650),
                      l10n.memoriesFeatureBackupSubtitle,
                      svgAsset:
                          'assets/images/designer/Final2_14-memories__cloud-storage-svgrepo-com.svg',
                    ),
                  ),
                  Expanded(
                    child: _feature(
                      context,
                      Icons.calendar_month_outlined,
                      l10n.memoriesFeatureTimelineTitle,
                      const Color(0xFF72B7E6),
                      l10n.memoriesFeatureTimelineSubtitle,
                      svgAsset:
                          'assets/images/designer/Final2_14-memories__calender-day-love-svgrepo-com.svg',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  static Widget _circleBtn(
      BuildContext context,
      IconData icon, {
        bool filled = false,
      }) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      width: 58,
      height: 58,
      decoration: BoxDecoration(
        color: filled ? cs.primary : cs.surface,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: filled ? cs.onPrimary : cs.onSurface,
      ),
    );
  }

  static Widget _feature(
      BuildContext context,
      IconData icon,
      String title,
      Color color,
      String subtitle, {
        String? svgAsset,
      }) {
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color.withOpacity(.18),
              shape: BoxShape.circle,
            ),
            child: svgAsset != null
                ? SvgPicture.asset(
                    svgAsset,
                    colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                  )
                : Icon(icon, color: color),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: cs.onSurface.withOpacity(.55),
            ),
          ),
        ],
      ),
    );
  }
}