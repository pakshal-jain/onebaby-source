import '../../l10n/generated/app_localizations.dart';

class Baby {
  final String? id;
  final String name;
  final String? birthDate;
  final String? gender;
  final double? weightKg;
  final double? heightCm;
  final double? headCm;
  final String? photo;

  final bool? isTwin;

  final String? bloodGroup;

  Baby({
    this.id,
    required this.name,
    this.birthDate,
    this.gender,
    this.weightKg,
    this.heightCm,
    this.headCm,
    this.photo,
    this.isTwin,
    this.bloodGroup,
  });

  factory Baby.fromJson(Map<String, dynamic> j) => Baby(
        id: j['_id'] ?? j['id'],
        name: j['name'] ?? '',
        birthDate: j['birthDate'] ?? j['dateOfBirth'] ?? j['birthDate'],
        gender: j['gender'],
        weightKg: (j['weight'] as num?)?.toDouble(),
        heightCm: (j['height'] as num?)?.toDouble(),
        headCm: (j['head'] as num?)?.toDouble(),
        photo: j['photo'],
        isTwin: j['isTwin'] is bool ? j['isTwin'] as bool : null,
        bloodGroup: (j['bloodGroup'] as String?)?.trim().isEmpty ?? true
            ? null
            : j['bloodGroup'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'birthDate': birthDate,
        'gender': gender,
        'weight': weightKg,
        'height': heightCm,
        'head': headCm,
        'photo': photo,
        'isTwin': isTwin,
        'bloodGroup': bloodGroup,
      };

  int? get ageInDays {
    if (birthDate == null) return null;
    try {
      final birth = DateTime.parse(birthDate!);
      return DateTime.now().difference(birth).inDays;
    } catch (_) {
      return null;
    }
  }

  int? get ageInMonths {
    final days = ageInDays;
    if (days == null) return null;
    return (days / 30.44).floor();
  }

  String ageDisplay(AppLocalizations l10n) {
    final days = ageInDays;
    if (days == null) return '';
    if (days < 7) return l10n.babyAgeDisplayDays(days);
    if (days < 30) return l10n.babyAgeDisplayWeeks((days / 7).floor());
    final months = ageInMonths!;
    if (months < 12) return l10n.babyAgeDisplayMonths(months);
    final years = (months / 12).floor();
    final rem = months % 12;
    return rem > 0
        ? l10n.babyAgeDisplayYearsMonths(years, rem)
        : l10n.babyAgeDisplayYears(years);
  }

  String get ageBucket {
    final months = ageInMonths;
    if (months == null) return 'unknown';
    if (months < 1) return 'newborn';
    if (months < 3) return 'young';
    if (months < 6) return 'mid';
    if (months < 12) return 'older';
    return 'unknown';
  }

  Baby copyWith({
    String? name,
    String? birthDate,
    String? gender,
    double? weightKg,
    double? heightCm,
    double? headCm,
    String? photo,
    bool? isTwin,
    String? bloodGroup,
    bool clearBloodGroup = false,
    bool clearIsTwin = false,
  }) =>
      Baby(
        id: id,
        name: name ?? this.name,
        birthDate: birthDate ?? this.birthDate,
        gender: gender ?? this.gender,
        weightKg: weightKg ?? this.weightKg,
        heightCm: heightCm ?? this.heightCm,
        headCm: headCm ?? this.headCm,
        photo: photo ?? this.photo,
        isTwin: clearIsTwin ? null : (isTwin ?? this.isTwin),
        bloodGroup:
            clearBloodGroup ? null : (bloodGroup ?? this.bloodGroup),
      );
}

const List<String> kBloodGroups = [
  'A+',
  'A-',
  'B+',
  'B-',
  'AB+',
  'AB-',
  'O+',
  'O-',
];
