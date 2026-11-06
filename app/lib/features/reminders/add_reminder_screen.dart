import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/api/api_client.dart';
import '../../core/services/notification_service.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/designer_tokens.dart';
import '../../shared/widgets/custome_app_bar.dart';
import '../../l10n/generated/app_localizations.dart';
import 'reminders_screen.dart' show remindersProvider;

class AddReminderScreen extends ConsumerStatefulWidget {
  const AddReminderScreen({super.key});

  @override
  ConsumerState<AddReminderScreen> createState() => _AddReminderScreenState();
}

class _AddReminderScreenState extends ConsumerState<AddReminderScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _noteController = TextEditingController();

  TimeOfDay _selectedTime = TimeOfDay.now();
  DateTime _selectedDate = DateTime.now();
  bool _repeat = false;
  String _repeatInterval = 'daily';
  bool _saving = false;

  static const _kEnabledKey = 'obaby:reminder_categories_enabled';
  Set<String> _enabledCategories = {};

  @override
  void initState() {
    super.initState();
    _titleController.addListener(() => setState(() {}));
    _loadEnabled();
  }

  Future<void> _loadEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_kEnabledKey) ?? [];
    if (mounted) setState(() => _enabledCategories = list.toSet());
  }

  Future<void> _cancelCategoryNotifications(String categoryTitle) async {
    try {
      final reminders = ref.read(remindersProvider).valueOrNull ?? [];
      final t = categoryTitle.toLowerCase();
      for (final r in reminders) {
        final id = r.id;
        if (id != null && r.title.toLowerCase().contains(t)) {
          await NotificationService().cancelReminder(id);
        }
      }
    } catch (_) {
    }
  }

  Future<void> _setEnabled(String category, bool value) async {
    setState(() {
      if (value) {
        _enabledCategories = {..._enabledCategories, category};
      } else {
        _enabledCategories = {..._enabledCategories}..remove(category);
      }
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kEnabledKey, _enabledCategories.toList());
  }

  String _selectedRepeat = 'Never';

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final scheme = Theme.of(context).colorScheme;
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: scheme.copyWith(
            primary: scheme.primary,
            onPrimary: scheme.onPrimary,
            surface: scheme.surface,
            onSurface: scheme.onSurface,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  Future<void> _pickDate() async {
    final scheme = Theme.of(context).colorScheme;
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: scheme.copyWith(
            primary: scheme.primary,
            onPrimary: scheme.onPrimary,
            surface: scheme.surface,
            onSurface: scheme.onSurface,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  DateTime _combinedDateTime() {
    return DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );
  }

  Map<String, dynamic>? _extractReminderDoc(dynamic res) {
    if (res is Map<String, dynamic>) {
      final inner = res['reminder'] ?? res['data'];
      if (inner is Map<String, dynamic>) return inner;
      return res;
    }
    return null;
  }

  Future<void> _save({StateSetter? setDialogState}) async {
    if (_saving) return;
    if (!_formKey.currentState!.validate()) return;

    void markSaving(bool v) {
      _saving = v;
      if (mounted) setState(() {});
      try {
        setDialogState?.call(() {});
      } catch (_) {
      }
    }

    final dt = _combinedDateTime();
    final isRepeat =
        _selectedRepeat.toLowerCase() != 'never' && _selectedRepeat.isNotEmpty;
    if (!isRepeat && dt.isBefore(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(AppLocalizations.of(context).addReminderPastTimeError),
        ),
      );
      return;
    }

    markSaving(true);
    try {
      final title = _titleController.text.trim();
      final note = _noteController.text.trim().isEmpty ? null : _noteController.text.trim();
      final timeIso = dt.toIso8601String();

      final repeatValue = isRepeat ? _selectedRepeat.toLowerCase() : 'none';
      final res = await ApiClient().post('/api/reminders', data: {
        'title': title,
        'note': note,
        'time': timeIso,
        'repeat': repeatValue,
        'repeatInterval': repeatValue == 'none' ? null : repeatValue,
        'active': true,
      });

      final Map<String, dynamic>? doc = _extractReminderDoc(res);
      final String? newId = doc?['_id']?.toString() ?? doc?['id']?.toString();
      final DateTime when = DateTime.tryParse(
            (doc?['time'] as String?) ?? timeIso,
          ) ??
          dt;
      if (newId != null && newId.isNotEmpty) {
        await NotificationService().requestPermission();
        await NotificationService().scheduleReminder(
          id: newId,
          title: title,
          body: note,
          when: when,
          repeat: repeatValue,
        );
      }

      if (mounted) {
        final scheme = Theme.of(context).colorScheme;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(AppLocalizations.of(context).addReminderSavedMessage),
          behavior: SnackBarBehavior.floating,
          backgroundColor: scheme.primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ));
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) {
        final scheme = Theme.of(context).colorScheme;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(AppLocalizations.of(context).addReminderSaveFailedError),
          behavior: SnackBarBehavior.floating,
          backgroundColor: scheme.error,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ));
      }
    } finally {
      markSaving(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final safeBottom = MediaQuery.of(context).padding.bottom;

    return CustomAppBar(
      title: AppLocalizations.of(context).addReminderScreenTitle,
      onBack: () => Navigator.of(context).pop(),
      subtitle: AppLocalizations.of(context).addReminderScreenSubtitle,
      imageAsset: 'assets/images/clock.png',
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildListCard(
                  icon: Icons.medication,
                  svgAsset:
                      'assets/images/designer/Final2_13-reminders__medicine-bottle-svgrepo-com.svg',
                  iconBg: td(const Color(0xFFE8F8E5), const Color(0xFF233123)),
                  iconColor: const Color(0xFF4CAF50),
                  title: AppLocalizations.of(context).addReminderCategoryMedicineTitle,
                  subtitle: AppLocalizations.of(context).addReminderCategoryMedicineSubtitle,
                  categoryKey: 'medicine',
                  onTap: () => _openReminderDialog(
                      AppLocalizations.of(context).addReminderCategoryMedicineTitle, scheme),
                ),
                const SizedBox(height: 16),

                _buildListCard(
                  icon: Icons.local_dining,
                  svgAsset:
                      'assets/images/designer/Final2_13-reminders__bottle.svg',
                  iconBg: td(const Color(0xFFEAF4FF), const Color(0xFF243947)),
                  iconColor: td(const Color(0xFF2563EB), const Color(0xFF7FA6F2)),
                  title: AppLocalizations.of(context).addReminderCategoryFeedTitle,
                  subtitle: AppLocalizations.of(context).addReminderCategoryFeedSubtitle,
                  categoryKey: 'feed',
                  onTap: () => _openReminderDialog(
                      AppLocalizations.of(context).addReminderCategoryFeedTitle, scheme),
                ),
                const SizedBox(height: 16),

                _buildListCard(
                  icon: Icons.nightlight_round,
                  iconBg: td(const Color(0xFFFFF2E8), const Color(0xFF3F2D1F)),
                  iconColor: const Color(0xFFF59E0B),
                  title: AppLocalizations.of(context).addReminderCategorySleepTitle,
                  subtitle: AppLocalizations.of(context).addReminderCategorySleepSubtitle,
                  categoryKey: 'sleep',
                  onTap: () => _openReminderDialog(
                      AppLocalizations.of(context).addReminderCategorySleepTitle, scheme),
                ),
                const SizedBox(height: 16),

                _buildListCard(
                  icon: Icons.medical_information,
                  svgAsset:
                      'assets/images/designer/Final2_13-reminders__stethoscope-svgrepo-com.svg',
                  iconBg: td(const Color(0xFFF1EBFF), const Color(0xFF332C4E)),
                  iconColor: td(const Color(0xFF7C3AED), const Color(0xFFA983F2)),
                  title: AppLocalizations.of(context).addReminderCategoryDoctorTitle,
                  subtitle: AppLocalizations.of(context).addReminderCategoryDoctorSubtitle,
                  categoryKey: 'doctor',
                  onTap: () => _openReminderDialog(
                      AppLocalizations.of(context).addReminderCategoryDoctorTitle, scheme),
                ),
                const SizedBox(height: 16),

                _buildListCard(
                  icon: Icons.add,
                  iconBg: const Color(0xFFF5F5F5),
                  iconColor: const Color(0xFFF57C00),
                  title: AppLocalizations.of(context).addReminderCategoryCustomTitle,
                  subtitle: AppLocalizations.of(context).addReminderCategoryCustomSubtitle,
                  categoryKey: 'custom',
                  onTap: () => _openReminderDialog(
                      AppLocalizations.of(context).addReminderCategoryCustomDialogTitle, scheme,
                      titleEmpty: true),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildListCard({
    required IconData icon,
    String? svgAsset,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String subtitle,
    required Future<bool?> Function() onTap,
    String? categoryKey,
  }) {
    final bool isEnabled =
        categoryKey != null && _enabledCategories.contains(categoryKey);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: td(Colors.white, const Color(0xFF2A211B)),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: iconBg,
                shape: BoxShape.circle,
              ),
              child: svgAsset != null
                  ? SvgPicture.asset(
                      svgAsset,
                      colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
                    )
                  : Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: td(Colors.black, const Color(0xFFF2E9DF)),
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: td(Colors.grey.shade600, const Color(0xFFB4A79A)),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            if (categoryKey != null)
              Switch.adaptive(
                value: isEnabled,
                onChanged: (v) async {
                  _setEnabled(categoryKey, v);
                  if (v) {
                    final saved = await onTap();
                    if (saved != true) _setEnabled(categoryKey, false);
                  } else {
                    _cancelCategoryNotifications(title);
                  }
                },
                activeColor: const Color(0xFFD29B62),
                inactiveTrackColor: td(const Color(0xFFE8E2DA), const Color(0xFF453A2F)),
              )
            else
              const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Future<bool?> _openReminderDialog(String defaultTitle, ColorScheme scheme, {bool titleEmpty=false}) {
    _titleController.text = titleEmpty?'':defaultTitle;
    _noteController.clear();
    _selectedDate = DateTime.now();
    _selectedTime = TimeOfDay.now();
    _selectedRepeat = 'Never';
    _saving = false;

    return showDialog<bool>(
      barrierDismissible: false,
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => Dialog(
          backgroundColor: const Color(0xFFFBF4EC),
          insetPadding: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          'assets/images/designer/Final2_13-reminders__a217ba0d-2af5-471b-be9d-098d86abb606.jpg',
                          height: 130,
                          width: double.infinity,
                          fit: BoxFit.contain,
                        ),
                      ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: IconButton(
                          onPressed: _saving
                              ? null
                              : () => Navigator.of(context).pop(false),
                          icon: Icon(Icons.close_rounded,
                              size: 22, color: td(const Color(0xFF8A8A8A), const Color(0xFF9C8D7E))),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    AppLocalizations.of(context).addReminderDialogTitle,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),

                  if (titleEmpty) ...[
                    TextFormField(
                      controller: _titleController,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).addReminderScheduleTitleLabel,
                        prefixIcon: const Icon(Icons.alarm_rounded),
                        filled: true,
                        fillColor: td(Colors.white, const Color(0xFF2A211B)),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      validator: (v) => v == null || v.trim().isEmpty
                          ? AppLocalizations.of(context).addReminderTitleRequiredError
                          : null,
                    ),
                    const SizedBox(height: 12),
                  ],

                  _detailCard(
                    iconBg: td(const Color(0xFFE8F8E5), const Color(0xFF233123)),
                    icon: Icons.calendar_month_rounded,
                    iconColor: const Color(0xFF4CAF50),
                    label: AppLocalizations.of(context).addReminderDateLabel,
                    value: DateFormat('d MMM yyyy, EEEE').format(_selectedDate),
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _selectedDate,
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 365)),
                      );
                      if (picked != null) setDialogState(() => _selectedDate = picked);
                    },
                  ),
                  const SizedBox(height: 12),

                  _detailCard(
                    iconBg: td(const Color(0xFFEAF4FF), const Color(0xFF243947)),
                    icon: Icons.access_time_rounded,
                    iconColor: td(const Color(0xFF2563EB), const Color(0xFF7FA6F2)),
                    label: AppLocalizations.of(context).addReminderTimeLabel,
                    value: _selectedTime.format(context),
                    onTap: () async {
                      final picked = await showTimePicker(context: context, initialTime: _selectedTime);
                      if (picked != null) setDialogState(() => _selectedTime = picked);
                    },
                  ),
                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: td(Colors.white, const Color(0xFF2A211B)),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 6),
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFF2E5),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.sticky_note_2_outlined, size: 18, color: Color(0xFFF57C00)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextFormField(
                            controller: _noteController,
                            maxLines: 2,
                            minLines: 1,
                            decoration: InputDecoration(
                              labelText: AppLocalizations.of(context).addReminderCustomNoteLabel,
                              hintText: AppLocalizations.of(context).addReminderCustomNoteHint,
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: td(Colors.white, const Color(0xFF2A211B)),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: DropdownButtonFormField<String>(
                      value: _selectedRepeat,
                      style: TextStyle(color: td(Colors.black, const Color(0xFFF2E9DF))),
                      dropdownColor: td(Colors.white, const Color(0xFF2A211B)),
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).addReminderRepeatLabel,
                        labelStyle: TextStyle(color: td(const Color(0xFF6B7280), const Color(0xFFB4A79A))),
                        icon: const Icon(Icons.repeat_rounded, color: Color(0xFF7C3AED)),
                        border: InputBorder.none,
                      ),
                      items: [
                        ('Never', AppLocalizations.of(context).addReminderRepeatNever),
                        ('Daily', AppLocalizations.of(context).addReminderRepeatDaily),
                        ('Weekly', AppLocalizations.of(context).addReminderRepeatWeekly),
                        ('Monthly', AppLocalizations.of(context).addReminderRepeatMonthly),
                      ].map((e) => DropdownMenuItem(value: e.$1, child: Text(e.$2))).toList(),
                      onChanged: (v) => setDialogState(() => _selectedRepeat = v!),
                    ),
                  ),
                  const SizedBox(height: 20),

                  FilledButton(
                    onPressed: _saving ? null : () {
                      if (_formKey.currentState!.validate()) {
                        _save(setDialogState: setDialogState);
                      }
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFC8956C),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: _saving
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : Text(AppLocalizations.of(context).addReminderSaveButton,
                            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _detailCard({
    required Color iconBg,
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: td(Colors.white, const Color(0xFF2A211B)),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
              child: Icon(icon, size: 18, color: iconColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: td(Colors.black, const Color(0xFFF2E9DF)))),
                  const SizedBox(height: 2),
                  Text(value, style: TextStyle(fontSize: 12.5, color: td(Colors.grey.shade600, const Color(0xFFB4A79A)), fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 20, color: td(Colors.grey.shade400, const Color(0xFF9C8D7E))),
          ],
        ),
      ),
    );
  }

  Widget _dialogPicker({required String label, required String value, required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, size: 20),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        ),
        child: Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
      ),
    );
  }
  Widget _buildSectionLabel(String label, ColorScheme scheme) => Text(
    label,
    style: TextStyle(fontFamily: 'Nunito', fontSize: 13, fontWeight: FontWeight.w800, color: scheme.onSurfaceVariant),
  );

  InputDecoration _inputDecoration(ColorScheme scheme, {required String hint, required IconData icon, bool isNote = false}) => InputDecoration(
    hintText: hint,
    prefixIcon: Padding(padding: EdgeInsets.only(bottom: isNote ? 24 : 0), child: Icon(icon, size: 20)),
    filled: true,
    fillColor: scheme.onSecondary,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
  );

  Widget _expandedPicker({required String label, required String buttonLabel, required IconData icon, required ColorScheme scheme, required VoidCallback onTap}) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionLabel(label, scheme),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(color: scheme.onSecondary, borderRadius: BorderRadius.circular(16)),
            child: Row(children: [Icon(icon, size: 18, color: scheme.primary), const SizedBox(width: 8), Text(buttonLabel)]),
          ),
        ),
      ],
    ),
  );

  String _repeatType = 'Daily';

  final List<String> _repeatOptions = [
    'Daily',
    'Weekly',
  ];
  Widget _repeatContainer(ColorScheme scheme) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: scheme.onSecondary,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(
        color: scheme.outlineVariant.withOpacity(0.12),
      ),
    ),
    child: Column(
      children: [
        Row(
          children: [
            Icon(
              Icons.repeat_rounded,
              color: scheme.primary,
              size: 18,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                AppLocalizations.of(context).addReminderRepeatScheduleLabel,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Switch.adaptive(
              value: _repeat,
              onChanged: (v) => setState(() => _repeat = v),
            ),
          ],
        ),

        if (_repeat) ...[
          const SizedBox(height: 16),

          DropdownButtonFormField<String>(
            value: _repeatType,
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context).addReminderRepeatTypeLabel,
              prefixIcon: const Icon(Icons.schedule),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            items: _repeatOptions.map((item) {
              return DropdownMenuItem(
                value: item,
                child: Text(item),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => _repeatType = value);
              }
            },
          ),
        ],
      ],
    ),
  );

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }
}

class _PickerButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final ColorScheme scheme;
  final VoidCallback onTap;

  const _PickerButton({
    required this.icon,
    required this.label,
    required this.scheme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: scheme.outlineVariant.withOpacity(0.12)),
        ),
        child: Row(
          children: [
            Icon(icon, color: scheme.primary, size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: scheme.onSurface,
                ),
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant.withOpacity(0.5), size: 18),
          ],
        ),
      ),
    );
  }
}