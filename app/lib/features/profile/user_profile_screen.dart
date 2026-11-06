import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/api/api_client.dart';
import '../../core/models/user.dart';
import '../../core/services/image_compress.dart';
import '../../core/theme/colors.dart';
import '../../l10n/generated/app_localizations.dart';
import '../auth/auth_provider.dart';

final _userProfileFormProvider =
    StateNotifierProvider.autoDispose<_UserProfileFormNotifier, _UserProfileFormState>(
  (ref) {
    final user = ref.read(authProvider).user;
    return _UserProfileFormNotifier(user);
  },
);

class _UserProfileFormState {
  final String displayName;
  final String? photoUrl;
  final File? pickedImage;
  final bool saving;
  final String? error;
  final bool success;

  const _UserProfileFormState({
    this.displayName = '',
    this.photoUrl,
    this.pickedImage,
    this.saving = false,
    this.error,
    this.success = false,
  });

  _UserProfileFormState copyWith({
    String? displayName,
    String? photoUrl,
    File? pickedImage,
    bool? saving,
    String? error,
    bool? success,
  }) =>
      _UserProfileFormState(
        displayName: displayName ?? this.displayName,
        photoUrl: photoUrl ?? this.photoUrl,
        pickedImage: pickedImage ?? this.pickedImage,
        saving: saving ?? this.saving,
        error: error,
        success: success ?? this.success,
      );
}

class _UserProfileFormNotifier extends StateNotifier<_UserProfileFormState> {
  final _api = ApiClient();
  final AppUser? _user;

  _UserProfileFormNotifier(this._user)
      : super(_UserProfileFormState(
          displayName: _user?.displayName ?? '',
          photoUrl: _user?.photoUrl,
        ));

  void setDisplayName(String v) => state = state.copyWith(displayName: v);

  Future<void> pickImage({String? photoPickFailedError}) async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
      );
      if (picked != null) {
        state = state.copyWith(pickedImage: File(picked.path), error: null);
      }
    } catch (_) {
      if (photoPickFailedError != null) {
        state = state.copyWith(error: photoPickFailedError);
      }
    }
  }

  Future<void> save({
    required String emptyNameError,
    required String saveFailedError,
  }) async {
    if (state.displayName.trim().isEmpty) {
      state = state.copyWith(error: emptyNameError);
      return;
    }
    state = state.copyWith(saving: true, error: null);
    try {
      String? uploadedPhotoUrl = state.photoUrl;

      if (state.pickedImage != null) {
        try {
          final bytes =
              await compressImageBytes(await state.pickedImage!.readAsBytes());
          uploadedPhotoUrl = 'data:image/jpeg;base64,${base64Encode(bytes)}';
        } catch (_) {
        }
      }

      final data = <String, dynamic>{
        'displayName': state.displayName.trim(),
        if (uploadedPhotoUrl != null) 'avatarUrl': uploadedPhotoUrl,
      };

      await _api.patch('/api/auth/me', data: data);
      state = state.copyWith(saving: false, success: true, photoUrl: uploadedPhotoUrl);
    } catch (e) {
      state = state.copyWith(
        saving: false,
        error: saveFailedError,
      );
    }
  }
}

class UserProfileScreen extends ConsumerStatefulWidget {
  const UserProfileScreen({super.key});

  @override
  ConsumerState<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends ConsumerState<UserProfileScreen> {
  late final TextEditingController _nameCtrl;

  @override
  void initState() {
    super.initState();
    final user = ref.read(authProvider).user;
    _nameCtrl = TextEditingController(text: user?.displayName ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bg = isDark ? AppColors.bgDark : AppColors.bgLight;
    final surface = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final textColor = isDark ? AppColors.textDark : AppColors.textLight;
    final textSecondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;

    final formState = ref.watch(_userProfileFormProvider);
    final user = ref.watch(authProvider).user;

    final l10n = AppLocalizations.of(context);

    ref.listen<_UserProfileFormState>(_userProfileFormProvider, (prev, next) {
      if (!(prev?.success ?? false) && next.success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.userProfileUpdatedSuccess),
            backgroundColor: AppColors.success,
          ),
        );
        ref.read(authProvider.notifier).refresh();
      }
    });

    final initials = (user?.displayName ?? '?').isNotEmpty
        ? (user?.displayName ?? '?').trim().split(' ').map((w) => w.isNotEmpty ? w[0].toUpperCase() : '').take(2).join()
        : '?';

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_rounded, color: textColor),
          onPressed: () => context.canPop() ? context.pop() : null,
        ),
        title: Text(
          l10n.userProfileEditTitle,
          style: TextStyle(
            fontFamily: 'Nunito',
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: textColor,
          ),
        ),
        centerTitle: true,
        actions: [
          formState.saving
              ? const Padding(
                  padding: EdgeInsets.all(12),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.primary,
                    ),
                  ),
                )
              : TextButton(
                  onPressed: () {
                    ref.read(_userProfileFormProvider.notifier).setDisplayName(
                          _nameCtrl.text,
                        );
                    ref.read(_userProfileFormProvider.notifier).save(
                          emptyNameError: l10n.userProfileEmptyNameError,
                          saveFailedError: l10n.userProfileSaveFailedError,
                        );
                  },
                  child: Text(
                    l10n.trackerSaveButton,
                    style: const TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                    ),
                  ),
                ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => ref
                        .read(_userProfileFormProvider.notifier)
                        .pickImage(
                          photoPickFailedError:
                              AppLocalizations.of(context)
                                  .memoriesGalleryPermissionError,
                        ),
                    child: Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.primary, width: 2),
                          ),
                          child: ClipOval(
                            child: formState.pickedImage != null
                                ? Image.file(
                                    formState.pickedImage!,
                                    fit: BoxFit.cover,
                                  )
                                : formState.photoUrl != null && formState.photoUrl!.isNotEmpty
                                    ? Image.network(
                                        formState.photoUrl!,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) => _initialsWidget(initials),
                                      )
                                    : _initialsWidget(initials),
                          ),
                        ),
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                            border: Border.all(color: surface, width: 2),
                          ),
                          child: const Icon(
                            Icons.camera_alt_rounded,
                            size: 16,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.userProfileTapToChangePhoto,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 13,
                      color: textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.userProfileDisplayNameLabel,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nameCtrl,
                    textCapitalization: TextCapitalization.words,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 16,
                      color: textColor,
                    ),
                    decoration: InputDecoration(
                      hintText: l10n.userProfileYourNameHint,
                      hintStyle: TextStyle(color: textSecondary),
                      prefixIcon: const Icon(Icons.person_outline_rounded),
                    ),
                    onChanged: (v) =>
                        ref.read(_userProfileFormProvider.notifier).setDisplayName(v),
                  ),
                  if ((user?.phoneDisplay ?? '').isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Text(
                      l10n.userProfilePhoneLabel,
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      initialValue: user!.phoneDisplay,
                      readOnly: true,
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 16,
                        color: textSecondary,
                      ),
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.phone_iphone_rounded),
                        fillColor: border.withOpacity(0.3),
                        filled: true,
                      ),
                    ),
                  ],
                  if ((user?.email ?? '').isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Text(
                      l10n.userProfileEmailLabel,
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      initialValue: user!.email,
                      readOnly: true,
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 16,
                        color: textSecondary,
                      ),
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.email_outlined),
                        fillColor: border.withOpacity(0.3),
                        filled: true,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            if (formState.error != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.danger.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.danger.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline_rounded, color: AppColors.danger, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        formState.error!,
                        style: const TextStyle(
                          fontFamily: 'Nunito',
                          fontSize: 13,
                          color: AppColors.danger,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: formState.saving
                  ? null
                  : () {
                      ref
                          .read(_userProfileFormProvider.notifier)
                          .setDisplayName(_nameCtrl.text);
                      ref.read(_userProfileFormProvider.notifier).save(
                            emptyNameError: l10n.userProfileEmptyNameError,
                            saveFailedError: l10n.userProfileSaveFailedError,
                          );
                    },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: formState.saving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      l10n.userProfileSaveChangesButton,
                      style: const TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _initialsWidget(String initials) => Container(
        color: AppColors.primary.withOpacity(0.15),
        child: Center(
          child: Text(
            initials,
            style: const TextStyle(
              fontFamily: 'Nunito',
              fontSize: 36,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
        ),
      );
}

