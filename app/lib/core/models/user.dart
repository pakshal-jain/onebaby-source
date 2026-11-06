class AppUser {
  final String id;

  final String email;
  final String displayName;
  final String? photoUrl;
  final bool isAdmin;

  final String? phone;

  final String? countryCode;

  AppUser({
    required this.id,
    required this.email,
    required this.displayName,
    this.photoUrl,
    this.isAdmin = false,
    this.phone,
    this.countryCode,
  });

  String get phoneDisplay {
    if (phone == null || phone!.isEmpty) return '';
    final cc = countryCode;
    return cc == null || cc.isEmpty ? phone! : '+$cc $phone';
  }

  factory AppUser.fromJson(Map<String, dynamic> j) => AppUser(
        id: j['_id'] ?? j['id'] ?? '',
        email: j['email'] ?? '',
        displayName: j['displayName'] ?? j['name'] ?? '',
        photoUrl: j['photoUrl'],
        isAdmin: j['isAdmin'] ?? false,
        phone: (j['phone'] ?? j['mobile'] ?? j['phoneNumber'])?.toString(),
        countryCode: (j['countryCode'] ?? j['country_code'])?.toString(),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'email': email,
        'displayName': displayName,
        'photoUrl': photoUrl,
        'isAdmin': isAdmin,
        'phone': phone,
        'countryCode': countryCode,
      };
}
