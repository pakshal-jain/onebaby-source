import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:onebaby/shared/widgets/custome_app_bar.dart';
import '../baby_provider.dart';
import '../../growth/growth_chart_screen.dart'
    show GrowthMetric, GrowthMetricX, isPlausibleGrowthValue, logGrowthMeasurement;
import '../../../core/models/baby.dart';
import '../../../core/services/image_compress.dart';
import '../../../core/theme/colors.dart';
import '../../../l10n/generated/app_localizations.dart';

class BabyDetailsScreen extends ConsumerStatefulWidget {
  const BabyDetailsScreen({super.key});

  @override
  ConsumerState<BabyDetailsScreen> createState() =>
      _BabyDetailsScreenState();
}

class _BabyDetailsScreenState
    extends ConsumerState<BabyDetailsScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController =
  TextEditingController();

  final _weightController =
  TextEditingController();

  final _heightController =
  TextEditingController();

  final _headController =
  TextEditingController();

  DateTime? _selectedDob;
  String? _selectedGender;
  bool _isSaving = false;
  File? _photoFile;
  double? _initialWeightKg;
  double? _initialHeightCm;
  double? _initialHeadCm;
  String _weightUnit = 'kg';
  static const _lbsPerKg = 2.2046226218;
  bool? _isTwin;
  String? _bloodGroup;

  @override
  void initState() {
    super.initState();
    final baby = ref.read(babyProvider);
    if (baby == null) return;
    _nameController.text = baby.name;
    _selectedDob = baby.birthDate != null
        ? DateTime.tryParse(baby.birthDate!)
        : null;
    _selectedGender = baby.gender;
    _weightController.text = baby.weightKg?.toString() ?? '';
    _heightController.text = baby.heightCm?.toString() ?? '';
    _headController.text = baby.headCm?.toString() ?? '';
    _initialWeightKg = baby.weightKg;
    _initialHeightCm = baby.heightCm;
    _initialHeadCm = baby.headCm;
    _isTwin = baby.isTwin;
    _bloodGroup = baby.bloodGroup;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    _headController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final picker = ImagePicker();
    try {
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );
      if (picked != null && mounted) {
        setState(() => _photoFile = File(picked.path));
      }
    } catch (e) {
      if (mounted) {
        _showError(AppLocalizations.of(context).babyDetailsPhotoPickerError);
      }
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDob ?? now,
      firstDate: DateTime(now.year - 3),
      lastDate: now,
    );

    if (picked != null) {
      setState(() => _selectedDob = picked);
    }
  }

  Future<void> _pickBloodGroup() async {
    final l10n = AppLocalizations.of(context);
    final cs = Theme.of(context).colorScheme;

    const clearSentinel = '__clear__';

    final picked = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Row(
                children: [
                  Text(
                    l10n.babyDetailsBloodGroupLabel,
                    style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    l10n.babyDetailsOptionalTag,
                    style: Theme.of(ctx).textTheme.bodyMedium?.copyWith(
                          color: cs.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final g in kBloodGroups)
                    ChoiceChip(
                      label: Text(g),
                      selected: _bloodGroup == g,
                      onSelected: (_) => Navigator.pop(ctx, g),
                    ),
                ],
              ),
            ),
            if (_bloodGroup != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: TextButton(
                  onPressed: () => Navigator.pop(ctx, clearSentinel),
                  child: Text(l10n.babyDetailsBloodGroupNotSet),
                ),
              ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );

    if (picked == null || !mounted) return;
    setState(() => _bloodGroup = picked == clearSentinel ? null : picked);
  }

  Future<void> _submit() async {
    if (_selectedDob == null) {
      _showError(AppLocalizations.of(context).babyDetailsSelectDobError);
      return;
    }

    if (_selectedGender == null) {
      _showError(AppLocalizations.of(context).babyDetailsSelectGenderError);
      return;
    }

    double? weightKg = double.tryParse(_weightController.text);
    if (weightKg != null && _weightUnit == 'lbs') {
      weightKg = double.parse((weightKg / _lbsPerKg).toStringAsFixed(2));
    }
    final heightCm = double.tryParse(_heightController.text);
    final headCm = double.tryParse(_headController.text);

    final l10n = AppLocalizations.of(context);
    for (final check in [
      (GrowthMetric.weight, weightKg, l10n.babyDetailsWeightLabel, 'kg'),
      (GrowthMetric.height, heightCm, l10n.babyDetailsHeightLabel, 'cm'),
      (GrowthMetric.head, headCm, l10n.babyDetailsHeadCircumferenceLabel, 'cm'),
    ]) {
      final (metric, value, fieldLabel, unit) = check;
      if (value != null && !isPlausibleGrowthValue(metric, value)) {
        final (lo, hi) = metric.plausibleRange;
        _showError(
            l10n.trackerGrowthRangeError(fieldLabel, '$lo', '$hi', unit));
        return;
      }
    }

    setState(() => _isSaving = true);

    try {
      String? photoData = ref.read(babyProvider)?.photo;
      if (_photoFile != null) {
        try {
          final bytes = await compressImageBytes(await _photoFile!.readAsBytes());
          photoData = 'data:image/jpeg;base64,${base64Encode(bytes)}';
        } catch (_) {
        }
      }

      final baby = Baby(
        name: _nameController.text.trim().isEmpty
            ? AppLocalizations.of(context).babyDetailsDefaultBabyName
            : _nameController.text.trim(),
        birthDate: _selectedDob!.toIso8601String(),
        gender: _selectedGender,
        weightKg: weightKg,
        heightCm: heightCm,
        headCm: headCm,
        photo: photoData,
        isTwin: _isTwin,
        bloodGroup: _bloodGroup,
      );

      await ref.read(babyProvider.notifier).save(baby);

      for (final change in [
        (GrowthMetric.weight, weightKg, _initialWeightKg, 'kg'),
        (GrowthMetric.height, heightCm, _initialHeightCm, 'cm'),
        (GrowthMetric.head, headCm, _initialHeadCm, 'cm'),
      ]) {
        final (metric, value, previous, unit) = change;
        if (value != null && value != previous) {
          try {
            await logGrowthMeasurement(ref,
                metric: metric, value: value, unit: unit);
          } catch (_) {
          }
        }
      }

      if (mounted) context.go('/main');
    } catch (_) {
      if (mounted) {
        _showError(AppLocalizations.of(context).babyDetailsSaveError);
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    return CustomAppBar(title: l10n.babyDetailsAppBarTitle,
        subtitle: l10n.babyDetailsAppBarSubtitle,
        slivers: [

          SliverToBoxAdapter(
            child: Center(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 150,
                    width: 150,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: cs.onSecondary,
                    ),
                    child: _photoFile != null
                        ? Image.file(_photoFile!, fit: BoxFit.cover)
                        : Image.asset(
                            'assets/images/pageaftersignupbaby.png',
                            fit: BoxFit.cover,
                          ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: _pickPhoto,
                        borderRadius: BorderRadius.circular(24),
                        child: Container(
                          height: 45,
                          width: 45,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: cs.onSecondary,
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                                color: Colors.black.withOpacity(.08),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.camera_alt_rounded,
                            color: cs.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 30),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: _SoftCard(
                child: Row(
                  children: [
                    Container(
                      height: 45,

                      padding: EdgeInsetsGeometry.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: cs.primary.withOpacity(.1)
                      ),
                      child: SvgPicture.asset('assets/images/user.svg',color: cs.primary,),

                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.babyDetailsNameLabel,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: cs.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 5),
                          TextFormField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              isDense: true,
                              filled: false,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              focusedErrorBorder: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                              hintText: l10n.babyDetailsNameHint,
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 12),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: InkWell(
                onTap: _pickDate,
                borderRadius: BorderRadius.circular(34),
                child: _SoftCard(
                  child: Row(
                    children: [
                      Container(
                        height: 45,
                        padding: EdgeInsetsGeometry.all(8),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: cs.primary.withOpacity(.1)
                        ),
                        child: SvgPicture.asset('assets/images/calender-day-love-svgrepo-com.svg',),

                      ),

                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.babyDetailsBirthDateLabel,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: cs.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _selectedDob == null
                                  ? l10n.babyDetailsSelectDatePlaceholder
                                  : DateFormat('dd MMM yyyy')
                                  .format(_selectedDob!),
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: cs.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 12),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: _SoftCard(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.babyDetailsGenderLabel,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: _genderCard(
                            context,
                            icon: Icons.face_6,
                            label: l10n.babyDetailsGenderBoy,
                            selectedColor: const Color(0xFFDCE9F5),
                            selectedText: const Color(0xFF2E5C8A),
                            selected:
                            _selectedGender == "boy",
                            onTap: () {
                              setState(() {
                                _selectedGender = "boy";
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _genderCard(
                            context,
                            icon: Icons.face_3,
                            label: l10n.babyDetailsGenderGirl,
                            selectedColor: const Color(0xFFF7DEE4),
                            selectedText: const Color(0xFFB0506A),
                            selected:
                            _selectedGender == "girl",
                            onTap: () {
                              setState(() {
                                _selectedGender = "girl";
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 12),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: _SoftCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          l10n.babyDetailsTwinsLabel,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          l10n.babyDetailsOptionalTag,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.babyDetailsTwinsQuestion,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: _genderCard(
                            context,
                            icon: Icons.child_friendly_rounded,
                            label: l10n.babyDetailsTwinsYes,
                            selectedColor: const Color(0xFFE6E0F3),
                            selectedText: const Color(0xFF5B4B8A),
                            selected: _isTwin == true,
                            onTap: () => setState(
                                () => _isTwin = _isTwin == true ? null : true),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _genderCard(
                            context,
                            icon: Icons.child_care_rounded,
                            label: l10n.babyDetailsTwinsNo,
                            selectedColor: const Color(0xFFE3EFE4),
                            selectedText: const Color(0xFF3F6B45),
                            selected: _isTwin == false,
                            onTap: () => setState(() =>
                                _isTwin = _isTwin == false ? null : false),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 12),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: InkWell(
                onTap: _pickBloodGroup,
                borderRadius: BorderRadius.circular(34),
                child: _SoftCard(
                  child: Row(
                    children: [
                      Container(
                        height: 45,
                        width: 45,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: cs.primary.withOpacity(.1),
                        ),
                        child: Icon(
                          Icons.bloodtype_outlined,
                          color: cs.primary,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  l10n.babyDetailsBloodGroupLabel,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: cs.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  l10n.babyDetailsOptionalTag,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: cs.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _bloodGroup ??
                                  l10n.babyDetailsBloodGroupPlaceholder,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: _bloodGroup == null
                                    ? cs.onSurfaceVariant
                                    : cs.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: cs.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 12),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: _SoftCard(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          l10n.babyDetailsDimensionsLabel,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          l10n.babyDetailsOptionalTag,
                          style: TextStyle(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [

                        Expanded(
                          child: _dimensionField(
                            context,
                            title: l10n.babyDetailsHeightLabel,
                            unit: l10n.babyDetailsUnitCm,
                            controller: _heightController,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _dimensionField(
                            context,
                            title: l10n.babyDetailsWeightLabel,
                            unit: _weightUnit,
                            controller: _weightController,
                            unitWidget: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: _weightUnit,
                                isDense: true,
                                borderRadius: BorderRadius.circular(12),
                                items: [
                                  DropdownMenuItem(
                                      value: 'kg',
                                      child: Text(l10n.babyDetailsUnitKg)),
                                  DropdownMenuItem(
                                      value: 'lbs',
                                      child: Text(l10n.babyDetailsUnitLbs)),
                                ],
                                onChanged: (v) => setState(
                                    () => _weightUnit = v ?? 'kg'),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _dimensionField(
                      context,
                      title: l10n.babyDetailsHeadCircumferenceLabel,
                      unit: l10n.babyDetailsUnitCm,
                      controller: _headController,
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 28),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _isSaving ? null : _submit,
                    child: _isSaving
                        ? CircularProgressIndicator(
                      color: cs.primary,
                    )
                        : Text(
                      l10n.babyDetailsSaveButton,
                      style: const TextStyle(
                        fontSize: 18
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 18),
          ),

          SliverToBoxAdapter(
            child: Center(
              child: TextButton(
                onPressed: () => context.go('/main'),
                child: Text(
                  l10n.babyDetailsSkipButton,
                  style: TextStyle(
                    color: cs.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 40),
          ),
        ],);
  }

  Widget _genderCard(
      BuildContext context, {
        required String label,
        required IconData icon,
        required bool selected,
        required VoidCallback onTap,
        Color? selectedColor,
        Color? selectedText,
      }) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final accent = selectedText ?? cs.primary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(26),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        height: 54,
        decoration: BoxDecoration(
          color: selected
              ? (selectedColor ?? cs.primaryContainer)
              : cs.surface,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(
            color: selected
                ? accent.withOpacity(0.35)
                : cs.outlineVariant.withOpacity(0.4),
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: selected
                    ? accent.withOpacity(0.16)
                    : cs.surfaceContainerHighest,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 22,
                color: selected ? accent : cs.onSurfaceVariant,
              ),
            ),

            const SizedBox(width: 10),

            Text(
              label,
              style: theme.textTheme.titleMedium
                  ?.copyWith(
                fontWeight: FontWeight.w700,
                color: selected
                    ? accent
                    : cs.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _dimensionField(
      BuildContext context, {
        required String title,
        required String unit,
        required TextEditingController
        controller,
        Widget? unitWidget,
      }) {
    final theme =
    Theme.of(context);
    final cs =
        theme.colorScheme;

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment
          .start,
      children: [
        Text(
          title,
          style: TextStyle(
            color:
            cs.onSurfaceVariant,
            fontWeight:
            FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [

            Expanded(
              child: TextFormField(

                controller:
                controller,
                decoration:
                InputDecoration(

                  filled: false,
                  border:
                  InputBorder
                      .none,
                  hintText:
                  AppLocalizations.of(context).babyDetailsDimensionPlaceholder,
                ),
                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                  FontWeight
                      .w800,
                  color:
                  cs.onSurface,
                ),
              ),
            ),

            SizedBox(
              width: 10,
            ),
            unitWidget ??
                Text(
                  unit,
                  style: TextStyle(
                    color: cs
                        .onSurfaceVariant,
                  ),
                )
          ],
        )
      ],
    );
  }
}

class _SoftCard extends StatelessWidget {
  final Widget child;

  const _SoftCard({
    required this.child,
  });

  @override
  Widget build(
      BuildContext context) {
    final cs = Theme.of(context)
        .colorScheme;

    return Container(
      width: double.infinity,
      padding:
      const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color:
        cs.onSecondary,
        borderRadius:
        BorderRadius.circular(
            20),
      ),
      child: child,
    );
  }
}