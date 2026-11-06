import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/designer_tokens.dart';
import '../../../main.dart' show localeProvider;
import '../../../l10n/generated/app_localizations.dart';

class LanguageScreen extends ConsumerStatefulWidget {
  const LanguageScreen({super.key});

  @override
  ConsumerState<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends ConsumerState<LanguageScreen> {
  String? _selectedLanguage = 'English';
  String _searchQuery = '';
  bool _showAllIndian = false;
  bool _showAllCountries = false;

  List<Map<String, dynamic>> _recommended(BuildContext context) => [
        {'name': 'English', 'subtitle': 'English', 'flag': '🇺🇸', 'category': 'recommended'},
      ];

  List<Map<String, dynamic>> _indianLanguagesDefault(BuildContext context) => [
        {'name': 'हिन्दी', 'subtitle': 'Hindi', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'বাংলা', 'subtitle': 'Bengali', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'తెలుగు', 'subtitle': 'Telugu', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'मराठी', 'subtitle': 'Marathi', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'தமிழ்', 'subtitle': 'Tamil', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'ગુજરાતી', 'subtitle': 'Gujarati', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'ಕನ್ನಡ', 'subtitle': 'Kannada', 'flag': '🇮🇳', 'category': 'indian'},
      ];

  List<Map<String, dynamic>> _indianLanguagesExtra(BuildContext context) => [
        {'name': 'മലയാളം', 'subtitle': 'Malayalam', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'ਪੰਜਾਬੀ', 'subtitle': 'Punjabi', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'ଓଡ଼ିଆ', 'subtitle': 'Odia', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'অসমীয়া', 'subtitle': 'Assamese', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'اردو', 'subtitle': 'Urdu', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'संस्कृतम्', 'subtitle': 'Sanskrit', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'سنڌي', 'subtitle': 'Sindhi', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'कोंकणी', 'subtitle': 'Konkani', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'মৈতৈলোন্', 'subtitle': 'Manipuri', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'बड़ो', 'subtitle': 'Bodo', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'नेपाली', 'subtitle': 'Nepali', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'मैथिली', 'subtitle': 'Maithili', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'ᱥᱟᱱᱛᱟᱲᱤ', 'subtitle': 'Santali', 'flag': '🇮🇳', 'category': 'indian'},
        {'name': 'كٲشُر', 'subtitle': 'Kashmiri', 'flag': '🇮🇳', 'category': 'indian'},
      ];

  List<Map<String, dynamic>> _countryLanguagesDefault(BuildContext context) => [
        {'name': 'China', 'subtitle': '中文 (Chinese)', 'flag': '🇨🇳', 'category': 'country'},
        {'name': 'France', 'subtitle': 'Français (French)', 'flag': '🇫🇷', 'category': 'country'},
        {'name': 'Portugal', 'subtitle': 'Português (Portuguese)', 'flag': '🇵🇹', 'category': 'country'},
        {'name': 'Russia', 'subtitle': 'Русский (Russian)', 'flag': '🇷🇺', 'category': 'country'},
        {'name': 'Indonesia', 'subtitle': 'Bahasa Indonesia (Indonesian)', 'flag': '🇮🇩', 'category': 'country'},
        {'name': 'Japan', 'subtitle': '日本語 (Japanese)', 'flag': '🇯🇵', 'category': 'country'},
      ];

  List<Map<String, dynamic>> _countryLanguagesExtra(BuildContext context) => [
        {'name': 'Germany', 'subtitle': 'Deutsch (German)', 'flag': '🇩🇪', 'category': 'country'},
        {'name': 'Italy', 'subtitle': 'Italiano (Italian)', 'flag': '🇮🇹', 'category': 'country'},
        {'name': 'Spain', 'subtitle': 'Español (Spanish)', 'flag': '🇪🇸', 'category': 'country'},
        {'name': 'Netherlands', 'subtitle': 'Nederlands (Dutch)', 'flag': '🇳🇱', 'category': 'country'},
        {'name': 'Sweden', 'subtitle': 'Svenska (Swedish)', 'flag': '🇸🇪', 'category': 'country'},
        {'name': 'Norway', 'subtitle': 'Norsk (Norwegian)', 'flag': '🇳🇴', 'category': 'country'},
        {'name': 'Poland', 'subtitle': 'Polski (Polish)', 'flag': '🇵🇱', 'category': 'country'},
        {'name': 'Turkey', 'subtitle': 'Türkçe (Turkish)', 'flag': '🇹🇷', 'category': 'country'},
        {'name': 'Vietnam', 'subtitle': 'Tiếng Việt (Vietnamese)', 'flag': '🇻🇳', 'category': 'country'},
        {'name': 'Thailand', 'subtitle': 'ภาษาไทย (Thai)', 'flag': '🇹🇭', 'category': 'country'},
        {'name': 'South Korea', 'subtitle': '한국어 (Korean)', 'flag': '🇰🇷', 'category': 'country'},
        {'name': 'Saudi Arabia', 'subtitle': 'العربية (Arabic)', 'flag': '🇸🇦', 'category': 'country'},
        {'name': 'Brazil', 'subtitle': 'Português BR (Portuguese)', 'flag': '🇧🇷', 'category': 'country'},
        {'name': 'Mexico', 'subtitle': 'Español MX (Spanish)', 'flag': '🇲🇽', 'category': 'country'},
      ];

  List<Map<String, dynamic>> _indianLanguages(BuildContext context) => _showAllIndian
      ? [..._indianLanguagesDefault(context), ..._indianLanguagesExtra(context)]
      : _indianLanguagesDefault(context);

  List<Map<String, dynamic>> _countryLanguages(BuildContext context) => _showAllCountries
      ? [..._countryLanguagesDefault(context), ..._countryLanguagesExtra(context)]
      : _countryLanguagesDefault(context);

  List<Map<String, dynamic>> _moreIndianLanguages(BuildContext context) => [
        {
          'name': _showAllIndian
              ? AppLocalizations.of(context).languageShowLess
              : AppLocalizations.of(context).languageMoreLanguagesCount(14),
          'subtitle': AppLocalizations.of(context).languageIndianLanguagesLabel,
          'flag': '🇮🇳',
          'category': 'more-indian',
          'isMoreButton': true,
        }
      ];

  List<Map<String, dynamic>> _moreCountryLanguages(BuildContext context) => [
        {
          'name': _showAllCountries
              ? AppLocalizations.of(context).languageShowLess
              : AppLocalizations.of(context).languageMoreCountriesCount(14),
          'subtitle': AppLocalizations.of(context).languageCountryLanguagesLabel,
          'category': 'more-countries',
          'isMoreButton': true,
        }
      ];

  List<Map<String, dynamic>> _filteredRecommended(BuildContext context) {
    final recommended = _recommended(context);
    if (_searchQuery.isEmpty) return recommended;
    return recommended.where((item) {
      final name = item['name']?.toString().toLowerCase() ?? '';
      final subtitle = item['subtitle']?.toString().toLowerCase() ?? '';
      final query = _searchQuery.toLowerCase();
      return name.contains(query) || subtitle.contains(query);
    }).toList();
  }

  List<Map<String, dynamic>> _filteredIndianLanguages(BuildContext context) {
    if (_searchQuery.isEmpty) return _indianLanguages(context);
    final indianLanguages = [
      ..._indianLanguagesDefault(context),
      ..._indianLanguagesExtra(context),
    ];
    return indianLanguages.where((item) {
      final name = item['name']?.toString().toLowerCase() ?? '';
      final subtitle = item['subtitle']?.toString().toLowerCase() ?? '';
      final query = _searchQuery.toLowerCase();
      return name.contains(query) || subtitle.contains(query);
    }).toList();
  }

  List<Map<String, dynamic>> _filteredCountryLanguages(BuildContext context) {
    if (_searchQuery.isEmpty) return _countryLanguages(context);
    final countryLanguages = [
      ..._countryLanguagesDefault(context),
      ..._countryLanguagesExtra(context),
    ];
    return countryLanguages.where((item) {
      final name = item['name']?.toString().toLowerCase() ?? '';
      final subtitle = item['subtitle']?.toString().toLowerCase() ?? '';
      final query = _searchQuery.toLowerCase();
      return name.contains(query) || subtitle.contains(query);
    }).toList();
  }

  bool _hasSearchResults(BuildContext context) {
    if (_searchQuery.isEmpty) return true;
    return _filteredRecommended(context).isNotEmpty ||
        _filteredIndianLanguages(context).isNotEmpty ||
        _filteredCountryLanguages(context).isNotEmpty;
  }

  Future<void> _continue() async {
    if (_selectedLanguage == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('@obaby:lang', _selectedLanguage!);
    ref.read(localeProvider.notifier).setByLanguageName(_selectedLanguage!);
    if (mounted) {
      context.go('/auth');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: td(const Color(0xFFF7F0EA), const Color(0xFF1C1613)),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: AppLocalizations.of(context).splashWordmarkOne,
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w800,
                                  color: td(const Color(0xFF3A2A24), const Color(0xFFF2E9DF)),
                                ),
                              ),
                              TextSpan(
                                text: AppLocalizations.of(context).splashWordmarkBaby,
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFFB07A4A),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppLocalizations.of(context).languageChooseYourLanguageTitle,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: td(td(const Color(0xFF1F1F1F), const Color(0xFFF2E9DF)), const Color(0xFFF2E9DF)),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          AppLocalizations.of(context).languageChangeAnytimeInSettings,
                          style: TextStyle(
                            fontSize: 13,
                            color: td(td(const Color(0xFF6E6E6E), const Color(0xFFB4A79A)), const Color(0xFFB4A79A)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Image.asset(
                    'assets/images/designer/final1_1-language__asset.png',
                    width: 110,
                    height: 110,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: td(AppColors.surfaceLight, const Color(0xFF2E241D)),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: td(AppColors.borderLight, const Color(0xFF3E332A)), width: 1),
                ),
                child: TextField(
                  style: TextStyle(color: td(AppColors.textLight, const Color(0xFFF2E9DF))),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: AppLocalizations.of(context).languageSearchHint,
                    hintStyle: TextStyle(color: td(AppColors.textSecondaryLight, const Color(0xFF9C8D7E)), fontSize: 14),
                    prefixIcon: Icon(Icons.search, color: td(AppColors.textSecondaryLight, const Color(0xFF9C8D7E)), size: 20),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                      icon: Icon(Icons.clear, size: 18, color: td(AppColors.textSecondaryLight, const Color(0xFF9C8D7E))),
                      onPressed: () {
                        setState(() {
                          _searchQuery = '';
                        });
                      },
                    )
                        : null,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            Expanded(
              child: _searchQuery.isNotEmpty && !_hasSearchResults(context)
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.search_off, size: 64, color: AppColors.textSecondaryLight.withOpacity(0.5)),
                    const SizedBox(height: 16),
                    Text(
                      AppLocalizations.of(context).languageNoLanguagesFound,
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textSecondaryLight,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppLocalizations.of(context).languageTrySearchingDifferentKeywords,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondaryLight.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              )
                  : SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_filteredRecommended(context).isNotEmpty) ...[
                        Text(
                          AppLocalizations.of(context).languageRecommendedSectionTitle,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: td(AppColors.primary, const Color(0xFFF2E9DF)),
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ..._filteredRecommended(context).map((item) => _buildLanguageCard(
                          languageName: item['name'] ?? '',
                          subtitle: item['subtitle'] ?? '',
                          flag: item['flag'] as String?,
                          isSelected: _selectedLanguage == item['name'],
                          onTap: () => setState(() => _selectedLanguage = item['name']),
                        )),
                        const SizedBox(height: 24),
                      ],

                      if (_filteredIndianLanguages(context).isNotEmpty) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              AppLocalizations.of(context).languageIndianLanguagesSectionTitle,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                                letterSpacing: 0.5,
                              ),
                            ),
                            if (_searchQuery.isEmpty)
                              Text(
                                AppLocalizations.of(context).languageCountLanguages(21),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: td(AppColors.textSecondaryLight, const Color(0xFFB4A79A)),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ListView.separated(
                          shrinkWrap: true,
                          physics:
                          const NeverScrollableScrollPhysics(),
                          itemCount:
                          _filteredIndianLanguages(context).length +
                              (_searchQuery.isEmpty &&
                                  _filteredIndianLanguages(context)
                                      .isNotEmpty
                                  ? _moreIndianLanguages(context).length
                                  : 0),
                          separatorBuilder: (_, __) =>
                          const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final filteredIndianLanguages =
                                _filteredIndianLanguages(context);
                            if (index <
                                filteredIndianLanguages.length) {
                              final lang =
                              filteredIndianLanguages[index];

                              return _buildSmallLanguageCard(
                                languageName: lang['name'] ?? '',
                                subtitle: lang['subtitle'] ?? '',
                                flag: lang['flag'] as String?,
                                isSelected:
                                _selectedLanguage ==
                                    lang['name'],
                                onTap: () => setState(
                                      () => _selectedLanguage =
                                  lang['name'],
                                ),
                              );
                            }

                            final lang = _moreIndianLanguages(context)[
                            index -
                                filteredIndianLanguages
                                    .length];

                            return _buildSmallLanguageCard(
                              languageName: lang['name'] ?? '',
                              subtitle: lang['subtitle'] ?? '',
                              flag: lang['flag'] as String?,
                              isSelected: false,
                              isMoreButton: true,
                              onTap: () => setState(() {
                                _showAllIndian = !_showAllIndian;
                              }),
                            );
                          },
                        ),
                        const SizedBox(height: 24),
                      ],

                      if (_filteredCountryLanguages(context).isNotEmpty) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              AppLocalizations.of(context).languageCountryLanguagesSectionTitle,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                                letterSpacing: 0.5,
                              ),
                            ),
                            if (_searchQuery.isEmpty)
                              Text(
                                AppLocalizations.of(context).languageCountCountries(20),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: td(AppColors.textSecondaryLight, const Color(0xFFB4A79A)),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ListView.separated(
                          shrinkWrap: true,
                          physics:
                          const NeverScrollableScrollPhysics(),
                          itemCount:
                          _filteredCountryLanguages(context)
                              .length +
                              (_searchQuery.isEmpty &&
                                  _filteredCountryLanguages(context)
                                      .isNotEmpty
                                  ? _moreCountryLanguages(context)
                                  .length
                                  : 0),
                          separatorBuilder: (_, __) =>
                          const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final filteredCountryLanguages =
                                _filteredCountryLanguages(context);
                            if (index <
                                filteredCountryLanguages
                                    .length) {
                              final country =
                              filteredCountryLanguages[
                              index];

                              return _buildSmallLanguageCard(
                                languageName:
                                country['name'] ?? '',
                                subtitle:
                                country['subtitle'] ??
                                    '',
                                flag: country['flag'] as String?,
                                isSelected:
                                _selectedLanguage ==
                                    country['name'],
                                onTap: () => setState(
                                      () => _selectedLanguage =
                                  country['name'],
                                ),
                              );
                            }

                            final country =
                            _moreCountryLanguages(context)[
                            index -
                                filteredCountryLanguages
                                    .length];

                            return _buildSmallLanguageCard(
                              languageName:
                              country['name'] ?? '',
                              subtitle:
                              country['subtitle'] ?? '',
                              isSelected: false,
                              isMoreButton: true,
                              onTap: () => setState(() {
                                _showAllCountries = !_showAllCountries;
                              }),
                            );
                          },
                        ),
                        const SizedBox(height: 100),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: _selectedLanguage != null ? _continue : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB8926A),
              disabledBackgroundColor: const Color(0xFFB8926A).withOpacity(0.4),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 56),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              elevation: 0,
            ),
            child: Text(
              AppLocalizations.of(context).languageContinueButton,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageCard({
    required String languageName,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
    String? flag,
  }) {
    const caramel = Color(0xFFB8926A);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: isSelected ? caramel : td(const Color(0xFFFFFFFF), const Color(0xFF2A211B)),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? caramel : td(const Color(0xFFDCCBB8), const Color(0xFF453A2F)),
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white.withOpacity(0.2)
                    : td(const Color(0xFFF5EEE6), const Color(0xFF1C1613)),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                flag ?? '🌐',
                style: const TextStyle(fontSize: 22),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    languageName,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: isSelected ? Colors.white : td(const Color(0xFF1F1F1F), const Color(0xFFF2E9DF)),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: isSelected
                          ? Colors.white.withOpacity(0.85)
                          : td(const Color(0xFF6E6E6E), const Color(0xFFB4A79A)),
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSmallLanguageCard({
    required String languageName,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
    bool isMoreButton = false,
    String? flag,
  }) {
    const caramel = Color(0xFFB8926A);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: isSelected && !isMoreButton ? caramel : td(const Color(0xFFFFFFFF), const Color(0xFF2A211B)),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: td(const Color(0xFFDCCBB8), const Color(0xFF453A2F)),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              height: 40,
              width: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: isSelected
                    ? Colors.white.withOpacity(0.2)
                    : td(const Color(0xFFF5EEE6), const Color(0xFF1C1613)),
              ),
              child: Text(
                isMoreButton
                    ? '+'
                    : (flag != null && flag.isNotEmpty
                        ? flag
                        : (languageName.isNotEmpty
                            ? languageName[0].toUpperCase()
                            : '?')),
                style: TextStyle(
                  fontSize: isMoreButton ? 22 : 22,
                  fontWeight: FontWeight.w800,
                  color: isSelected
                      ? Colors.white
                      : (isMoreButton ? caramel : td(const Color(0xFF3A2A24), const Color(0xFFF2E9DF))),
                ),
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    languageName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: isMoreButton
                          ? caramel
                          : isSelected
                              ? Colors.white
                              : td(const Color(0xFF1F1F1F), const Color(0xFFF2E9DF)),
                    ),
                  ),

                  if (!isMoreButton &&
                      subtitle != 'Indian Languages' &&
                      subtitle != 'Country Languages')
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: isSelected
                              ? Colors.white.withOpacity(0.85)
                              : td(const Color(0xFF6E6E6E), const Color(0xFFB4A79A)),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            if (isSelected && !isMoreButton)
              const Icon(
                Icons.check_circle,
                color: Colors.white,
                size: 20,
              ),

            if (isMoreButton)
              const Icon(
                Icons.chevron_right,
                color: caramel,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  void _showMoreIndianLanguagesDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: td(AppColors.surfaceLight, const Color(0xFF2A211B)),
        title: Text(AppLocalizations.of(context).languageMoreIndianLanguagesDialogTitle, style: TextStyle(color: td(AppColors.textLight, const Color(0xFFF2E9DF)))),
        content: Text(AppLocalizations.of(context).languageMoreIndianLanguagesDialogBody, style: TextStyle(color: td(AppColors.textSecondaryLight, const Color(0xFFB4A79A)))),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context).languageOkButton, style: TextStyle(color: td(AppColors.primary, const Color(0xFFF2E9DF)))),
          ),
        ],
      ),
    );
  }

  void _showMoreCountriesDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: td(AppColors.surfaceLight, const Color(0xFF2A211B)),
        title: Text(AppLocalizations.of(context).languageMoreCountriesDialogTitle, style: TextStyle(color: td(AppColors.textLight, const Color(0xFFF2E9DF)))),
        content: Text(AppLocalizations.of(context).languageMoreCountriesDialogBody, style: TextStyle(color: td(AppColors.textSecondaryLight, const Color(0xFFB4A79A)))),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context).languageOkButton, style: TextStyle(color: td(AppColors.primary, const Color(0xFFF2E9DF)))),
          ),
        ],
      ),
    );
  }
}