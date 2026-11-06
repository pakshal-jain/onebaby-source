import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/services/image_compress.dart';
import '../../core/theme/designer_tokens.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../shared/widgets/custome_app_bar.dart';

String _categoryLabel(BuildContext context, String category) {
  final l10n = AppLocalizations.of(context);
  switch (category) {
    case 'All':
      return l10n.ehrCategoryAll;
    case 'Doctor visit':
      return l10n.ehrCategoryDoctorVisit;
    case 'Prescription':
      return l10n.ehrCategoryPrescription;
    case 'Allergy':
      return l10n.ehrCategoryAllergy;
    case 'Lab results':
      return l10n.ehrCategoryLabResults;
    default:
      return category;
  }
}

class EhrScreen extends ConsumerStatefulWidget {
  const EhrScreen({super.key});

  @override
  ConsumerState<EhrScreen> createState() => _EhrScreenState();
}

class _EhrScreenState extends ConsumerState<EhrScreen> {
  static const _kPrefsKey = 'obaby:ehr_records';

  List<_EhrRecord> _records = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }
  static const List<String> _categories = [
    'All',
    'Doctor visit',
    'Prescription',
    'Allergy',
    'Lab results',
  ];
  String _selectedCategory = 'All';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_kPrefsKey) ?? [];
    if (!mounted) return;
    setState(() {
      _records = raw.map((s) => _EhrRecord.decode(s)).whereType<_EhrRecord>().toList();
      _loading = false;
    });
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kPrefsKey, _records.map((r) => r.encode()).toList());
  }

  Future<void> _addOrEdit({_EhrRecord? existing}) async {
    final res = await showDialog<_EhrRecord>(
      context: context,
      builder: (_) => _EditDialog(initial: existing),
    );
    if (res == null) return;
    setState(() {
      if (existing != null) {
        final idx = _records.indexOf(existing);
        if (idx >= 0) _records[idx] = res;
      } else {
        _records.insert(0, res);
      }
    });
    await _save();
  }

  Future<void> _delete(_EhrRecord r) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final l10n = AppLocalizations.of(dialogContext);
        return AlertDialog(
          title: Text(l10n.ehrDeleteRecordTitle),
          content: Text(l10n.ehrDeleteRecordBody(r.title)),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(l10n.trackerCancelButton)),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(l10n.ehrDeleteButton, style: const TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
    if (ok != true) return;
    setState(() => _records.remove(r));
    await _save();
  }

  Future<void> _downloadAttachment(_EhrRecord r) async {
    final l10n = AppLocalizations.of(context);
    if (!r.hasAttachment) return;
    try {
      final bytes = base64Decode(r.attachmentData!.split(',').last);
      final name = r.attachmentName ?? 'attachment';
      final path = await FilePicker.platform.saveFile(
        dialogTitle: l10n.ehrDownloadDialogTitle,
        fileName: name,
        bytes: bytes,
      );
      if (!mounted) return;
      if (path == null) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.ehrDownloadSuccess)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.ehrDownloadFailed)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    final filteredRecords = _selectedCategory == 'All'
        ? _records
        : _records.where((r) => r.category == _selectedCategory).toList();
    return CustomAppBar(
      title: l10n.ehrScreenTitle,
      subtitle: l10n.ehrScreenSubtitle,
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: const Color(0xFFE58A5A),
          onPressed: () => _addOrEdit(),
          icon: const Icon(Icons.add, color: Colors.white),
          label: Text(l10n.ehrAddButton, style: const TextStyle(color: Colors.white)),
        )    ,
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: td(const Color(0xFFFBF8F4), const Color(0xFF221B16)),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: td(const Color(0xFFE9DED1), const Color(0xFF3E332A)),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.verified_user_outlined,
                          size: 16, color: Color(0xFFE58A5A)),
                      const SizedBox(width: 8),
                      Text(
                        l10n.ehrDataProtectedBanner,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: td(const Color(0xFF8E857D), const Color(0xFFA99A8B)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: scheme.primary.withOpacity(.1),
                borderRadius: BorderRadius.circular(15),
              ),
              padding: const EdgeInsets.all(4),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 4),
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  final isSelected = _selectedCategory == category;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: isSelected ? scheme.primary: Colors.transparent,
                        borderRadius: BorderRadius.circular(12 ),
                        boxShadow: isSelected
                            ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          )
                        ]
                            : null,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        _categoryLabel(context, category),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                          color: isSelected ? Colors.white : td(const Color(0xFF6B6258), const Color(0xFFB4A79A)),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 8)),
        if (_loading)
          const SliverFillRemaining(
            child: Center(child: CircularProgressIndicator()),
          )
        else if (filteredRecords.isEmpty)
          SliverFillRemaining(
            child: _EmptyState(
              onAdd: () => _addOrEdit(),
              isEmptyDueToFilter: _selectedCategory != 'All',
            ),
          )
        else
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final r = filteredRecords[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                  child: _RecordCard(
                    record: r,
                    onEdit: () => _addOrEdit(existing: r),
                    onDelete: () => _delete(r),
                    onDownload: () => _downloadAttachment(r),
                  ),
                );
              },
              childCount: filteredRecords.length,
            ),
          ),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: td(const Color(0xFFFBF8F4), const Color(0xFF221B16)),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: td(const Color(0xFFE9DED1), const Color(0xFF3E332A)),
                  width: 1,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: td(const Color(0xFFF7F1E8), const Color(0xFF322820)),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.shield_outlined,
                      size: 22,
                      color: Color(0xFFE58A5A),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.ehrPrivacyFooterTitle,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: td(const Color(0xFF3A2A24), const Color(0xFFF2E9DF)),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.ehrPrivacyFooterBody,
                          style: TextStyle(
                            fontSize: 12,
                            height: 1.4,
                            color: td(const Color(0xFF8E857D), const Color(0xFFA99A8B)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SliverToBoxAdapter(
          child: SizedBox(height: 100),
        ),
      ],
    );
  }
}

class _EhrRecord {
  final String title;
  final String category;
  final String details;
  final DateTime date;
  final String? attachmentData;
  final String? attachmentName;

  _EhrRecord({
    required this.title,
    required this.category,
    required this.details,
    required this.date,
    this.attachmentData,
    this.attachmentName,
  });

  bool get hasAttachment =>
      attachmentData != null && attachmentData!.isNotEmpty;
  bool get attachmentIsImage =>
      hasAttachment && attachmentData!.startsWith('data:image');

  static String _migrateCategory(String c) {
    switch (c) {
      case 'Test result':
        return 'Lab results';
      case 'Vaccination':
      case 'Note':
        return 'Doctor visit';
      default:
        return c;
    }
  }

  String encode() => jsonEncode({
        'title': title,
        'category': category,
        'details': details,
        'date': date.toIso8601String(),
        if (attachmentData != null) 'attachmentData': attachmentData,
        if (attachmentName != null) 'attachmentName': attachmentName,
      });

  static _EhrRecord? decode(String s) {
    try {
      final m = jsonDecode(s) as Map<String, dynamic>;
      return _EhrRecord(
        title: (m['title'] ?? '').toString(),
        category: _migrateCategory((m['category'] ?? 'Doctor visit').toString()),
        details: (m['details'] ?? '').toString(),
        date: DateTime.tryParse((m['date'] ?? '').toString()) ?? DateTime.now(),
        attachmentData: m['attachmentData']?.toString(),
        attachmentName: m['attachmentName']?.toString(),
      );
    } catch (_) {
      final parts = s.split('|');
      if (parts.length < 4) return null;
      return _EhrRecord(
        title: parts[0],
        category: _migrateCategory(parts[1]),
        details: parts[2],
        date: DateTime.tryParse(parts[3]) ?? DateTime.now(),
      );
    }
  }
}

class _RecordCard extends StatelessWidget {
  final _EhrRecord record;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onDownload;

  const _RecordCard({
    required this.record,
    required this.onEdit,
    required this.onDelete,
    required this.onDownload,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Material(
      color: td(Colors.white, const Color(0xFF2A211B)),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onEdit,
        onLongPress: onDelete,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: td(const Color(0xFFFFE9DC), const Color(0xFF452F1E)),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Icon(_iconFor(record.category), color: const Color(0xFFC26A4F)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      record.title,
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: td(const Color(0xFF1F1B16), const Color(0xFFF2E9DF))),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${_categoryLabel(context, record.category)}  ·  ${_fmtDate(record.date)}',
                      style: TextStyle(fontSize: 12, color: td(const Color(0xFF6B6258), const Color(0xFFB4A79A))),
                    ),
                    if (record.details.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        record.details,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13, color: td(const Color(0xFF3D2010), const Color(0xFFF2E9DF))),
                      ),
                    ],
                    if (record.hasAttachment) ...[
                      const SizedBox(height: 6),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            record.attachmentIsImage
                                ? Icons.image_outlined
                                : Icons.attach_file_rounded,
                            size: 14,
                            color: const Color(0xFFC26A4F),
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              record.attachmentName ?? l10n.ehrAttachmentFallback,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFC26A4F),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: onDownload,
                            child: Icon(
                              Icons.download_rounded,
                              size: 16,
                              color: const Color(0xFFC26A4F),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              if (record.attachmentIsImage)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: GestureDetector(
                    onTap: () => showDialog(
                      context: context,
                      builder: (_) => Dialog(
                        child: InteractiveViewer(
                          child: Image.memory(
                            base64Decode(
                                record.attachmentData!.split(',').last),
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => const Padding(
                              padding: EdgeInsets.all(32),
                              child: Icon(Icons.broken_image_outlined),
                            ),
                          ),
                        ),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.memory(
                        base64Decode(record.attachmentData!.split(',').last),
                        width: 44,
                        height: 44,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const SizedBox(),
                      ),
                    ),
                  ),
                ),
              Icon(Icons.chevron_right, color: td(const Color(0xFF8A7060), const Color(0xFFA99A8B)), size: 18),
            ],
          ),
        ),
      ),
    );
  }

  IconData _iconFor(String cat) {
    switch (cat) {
      case 'Doctor visit':
        return Icons.medical_services_outlined;
      case 'Prescription':
        return Icons.medication_outlined;
      case 'Allergy':
        return Icons.warning_amber_outlined;
      case 'Lab results':
        return Icons.science_outlined;
      default:
        return Icons.notes_outlined;
    }
  }

  String _fmtDate(DateTime d) =>
      '${d.day}/${d.month.toString().padLeft(2, "0")}/${d.year}';
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onAdd;
  final bool isEmptyDueToFilter;

  const _EmptyState({
    required this.onAdd,
    this.isEmptyDueToFilter = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: td(const Color(0xFFFFE9DC), const Color(0xFF452F1E)),
                borderRadius: BorderRadius.circular(48),
              ),
              child: const Icon(Icons.folder_open, size: 44, color: Color(0xFFC26A4F)),
            ),
            const SizedBox(height: 18),
            Text(
              isEmptyDueToFilter ? l10n.ehrNoMatchingRecordsTitle : l10n.ehrNoRecordsYetTitle,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: td(const Color(0xFF1F1B16), const Color(0xFFF2E9DF))),
            ),
            const SizedBox(height: 6),
            Text(
              isEmptyDueToFilter
                  ? l10n.ehrTryDifferentFilterBody
                  : l10n.ehrEmptyStateBody,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: td(const Color(0xFF6B6258), const Color(0xFFB4A79A)), height: 1.4),
            ),
            if (!isEmptyDueToFilter) ...[
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add),
                label: Text(l10n.ehrAddFirstRecordButton),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC26A4F),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _EditDialog extends StatefulWidget {
  final _EhrRecord? initial;
  const _EditDialog({this.initial});

  @override
  State<_EditDialog> createState() => _EditDialogState();
}

class _EditDialogState extends State<_EditDialog> {
  late final TextEditingController _title;
  late final TextEditingController _details;
  late String _category;
  late DateTime _date;
  String? _attachmentData;
  String? _attachmentName;

  static const _categories = [
    'Doctor visit',
    'Prescription',
    'Allergy',
    'Lab results',
  ];

  static const _needsAttachment = {'Prescription', 'Lab results'};

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.initial?.title ?? '');
    _details = TextEditingController(text: widget.initial?.details ?? '');
    final initialCat = widget.initial?.category ?? 'Doctor visit';
    _category = _categories.contains(initialCat) ? initialCat : 'Doctor visit';
    _date = widget.initial?.date ?? DateTime.now();
    _attachmentData = widget.initial?.attachmentData;
    _attachmentName = widget.initial?.attachmentName;
  }

  @override
  void dispose() {
    _title.dispose();
    _details.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _attachImage() async {
    try {
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 80,
      );
      if (picked == null || !mounted) return;
      final bytes = await compressImageBytes(await picked.readAsBytes());
      if (!mounted) return;
      setState(() {
        _attachmentData = 'data:image/jpeg;base64,${base64Encode(bytes)}';
        _attachmentName = picked.name;
      });
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(AppLocalizations.of(context).ehrGalleryPermissionError)));
      }
    }
  }

  Future<void> _attachDocument() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png'],
        withData: true,
      );
      final file = result?.files.firstOrNull;
      if (file == null || file.bytes == null || !mounted) return;
      if (file.bytes!.length > 5 * 1024 * 1024) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(AppLocalizations.of(context).ehrFileTooLargeError)));
        return;
      }
      final ext = (file.extension ?? '').toLowerCase();
      var mime = switch (ext) {
        'pdf' => 'application/pdf',
        'doc' => 'application/msword',
        'docx' =>
          'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
        'png' => 'image/png',
        'jpg' || 'jpeg' => 'image/jpeg',
        _ => 'application/octet-stream',
      };
      var bytes = file.bytes!;
      if (mime.startsWith('image/')) {
        final compressed = await compressImageBytes(bytes);
        if (!identical(compressed, bytes)) {
          bytes = compressed;
          mime = 'image/jpeg';
        }
      }
      if (!mounted) return;
      setState(() {
        _attachmentData = 'data:$mime;base64,${base64Encode(bytes)}';
        _attachmentName = file.name;
      });
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppLocalizations.of(context).ehrPickDocumentError)));
      }
    }
  }

  void _save() {
    final l10n = AppLocalizations.of(context);
    final t = _title.text.trim();
    if (t.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.ehrTitleRequiredError)),
      );
      return;
    }
    if (_needsAttachment.contains(_category) &&
        (_attachmentData == null || _attachmentData!.isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(l10n.ehrAttachmentRequiredError(_categoryLabel(context, _category))),
      ));
      return;
    }
    Navigator.pop(
      context,
      _EhrRecord(
        title: t,
        category: _category,
        details: _details.text.trim(),
        date: _date,
        attachmentData: _attachmentData,
        attachmentName: _attachmentName,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(widget.initial == null ? l10n.ehrNewRecordTitle : l10n.ehrEditRecordTitle),
      content: SizedBox(
        width: 360,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _title,
                decoration: InputDecoration(
                  labelText: l10n.ehrTitleFieldLabel,
                  hintText: l10n.ehrTitleFieldHint,
                  border: const OutlineInputBorder(),
                ),
                autofocus: true,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _category,
                decoration: InputDecoration(
                  labelText: l10n.ehrCategoryFieldLabel,
                  border: const OutlineInputBorder(),
                ),
                items: _categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(_categoryLabel(context, c))))
                    .toList(),
                onChanged: (v) => setState(() => _category = v ?? _category),
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: _pickDate,
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: l10n.ehrDateFieldLabel,
                    border: const OutlineInputBorder(),
                  ),
                  child: Text(
                    '${_date.day}/${_date.month.toString().padLeft(2, "0")}/${_date.year}',
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _details,
                decoration: InputDecoration(
                  labelText: l10n.ehrDetailsFieldLabel,
                  hintText: l10n.ehrDetailsFieldHint,
                  border: const OutlineInputBorder(),
                ),
                maxLines: 4,
              ),
              const SizedBox(height: 16),

              Text(
                _needsAttachment.contains(_category)
                    ? l10n.ehrAttachmentRequiredLabel
                    : l10n.ehrAttachmentOptionalLabel,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: td(const Color(0xFF6B6258), const Color(0xFFB4A79A)),
                ),
              ),
              const SizedBox(height: 8),
              if (_attachmentData != null) ...[
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: td(const Color(0xFFFBF4EC), const Color(0xFF2E241D)),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: td(const Color(0xFFE9DED1), const Color(0xFF3E332A))),
                  ),
                  child: Row(
                    children: [
                      if (_attachmentData!.startsWith('data:image'))
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.memory(
                            base64Decode(_attachmentData!.split(',').last),
                            width: 44,
                            height: 44,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(
                                Icons.broken_image_outlined,
                                color: Color(0xFFC26A4F)),
                          ),
                        )
                      else
                        const Icon(Icons.description_outlined,
                            size: 36, color: Color(0xFFC26A4F)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _attachmentName ?? l10n.ehrAttachedFileFallback,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w600),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded, size: 20),
                        onPressed: () => setState(() {
                          _attachmentData = null;
                          _attachmentName = null;
                        }),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
              ],
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _attachImage,
                      icon: const Icon(Icons.photo_outlined, size: 18),
                      label: Text(l10n.ehrPhotoButton),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFC26A4F),
                        side: BorderSide(color: td(const Color(0xFFE9DED1), const Color(0xFF3E332A))),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _attachDocument,
                      icon: const Icon(Icons.upload_file_outlined, size: 18),
                      label: Text(l10n.ehrDocumentButton),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFC26A4F),
                        side: BorderSide(color: td(const Color(0xFFE9DED1), const Color(0xFF3E332A))),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.trackerCancelButton)),
        ElevatedButton(
          onPressed: _save,
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC26A4F), foregroundColor: Colors.white),
          child: Text(l10n.trackerSaveButton),
        ),
      ],
    );
  }
}
