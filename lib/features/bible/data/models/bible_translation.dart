class BibleTranslation {
  final String id;
  final String name;
  final String languageName;
  final String languageCode;
  final String? shortName;
  final String? website;
  final String? licenseUrl;
  final String? licenseNotice;
  final String textDirection;
  final bool isPublicDomain;
  final String? commercialUse;

  const BibleTranslation({
    required this.id,
    required this.name,
    required this.languageName,
    required this.languageCode,
    this.shortName,
    this.website,
    this.licenseUrl,
    this.licenseNotice,
    this.textDirection = 'ltr',
    this.isPublicDomain = false,
    this.commercialUse,
  });

  factory BibleTranslation.fromJson(Map<String, dynamic> json) {
    final license = json['license'];

    return BibleTranslation(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Unknown',
      languageName:
          json['languageName']?.toString() ??
          json['languageEnglishName']?.toString() ??
          'Unknown language',
      languageCode: json['language']?.toString() ?? '',
      shortName: json['shortName']?.toString(),
      website: json['website']?.toString(),
      licenseUrl: json['licenseUrl']?.toString(),
      licenseNotice: json['licenseNotice']?.toString(),
      textDirection: json['textDirection']?.toString() ?? 'ltr',
      isPublicDomain: license is Map && license['publicDomain'] == true,
      commercialUse: license is Map
          ? license['commercialUse']?.toString()
          : null,
    );
  }
}
