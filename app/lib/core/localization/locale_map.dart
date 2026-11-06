import 'package:flutter/material.dart';

const Map<String, Locale> kLanguageNameToLocale = {
  'English': Locale('en'),

  'हिन्दी': Locale('hi'),
  'বাংলা': Locale('bn'),
  'తెలుగు': Locale('te'),
  'मराठी': Locale('mr'),
  'தமிழ்': Locale('ta'),
  'ગુજરાતી': Locale('gu'),
  'ಕನ್ನಡ': Locale('kn'),

  'മലയാളം': Locale('ml'),
  'ਪੰਜਾਬੀ': Locale('pa'),
  'ଓଡ଼ିଆ': Locale('or'),
  'অসমীয়া': Locale('as'),
  'اردو': Locale('ur'),
  'संस्कृतम्': Locale('sa'),
  'سنڌي': Locale('sd'),
  'कोंकणी': Locale('kok'),
  'মৈতৈলোন্': Locale('mni'),
  'बड़ो': Locale('brx'),
  'नेपाली': Locale('ne'),
  'मैथिली': Locale('mai'),
  'ᱥᱟᱱᱛᱟᱲᱤ': Locale('sat'),
  'كٲشُر': Locale('ks'),

  'China': Locale('zh'),
  'France': Locale('fr'),
  'Portugal': Locale('pt'),
  'Russia': Locale('ru'),
  'Indonesia': Locale('id'),
  'Japan': Locale('ja'),

  'Germany': Locale('de'),
  'Italy': Locale('it'),
  'Spain': Locale('es'),
  'Netherlands': Locale('nl'),
  'Sweden': Locale('sv'),
  'Norway': Locale('nb'),
  'Poland': Locale('pl'),
  'Turkey': Locale('tr'),
  'Vietnam': Locale('vi'),
  'Thailand': Locale('th'),
  'South Korea': Locale('ko'),
  'Saudi Arabia': Locale('ar'),
  'Brazil': Locale('pt', 'BR'),
  'Mexico': Locale('es', 'MX'),
};

const Set<String> kNoFrameworkLocales = {
  'sa', 'sd', 'kok', 'mni', 'brx', 'mai', 'sat', 'ks',
};

const Set<String> kRtlLocales = {'ur', 'ar', 'sd', 'ks'};

Locale localeForLanguageName(String? name) =>
    kLanguageNameToLocale[name] ?? const Locale('en');
