class BibleBook {
  final String id;
  final String name;
  final String commonName;
  final String? shortName;
  final int numberOfChapters;

  const BibleBook({
    required this.id,
    required this.name,
    required this.commonName,
    this.shortName,
    required this.numberOfChapters,
  });

  factory BibleBook.fromJson(Map<String, dynamic> json) {
    return BibleBook(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? 'Unknown',
      commonName: json['commonName']?.toString() ?? 'Unknown',
      shortName: json['shortName']?.toString(),
      numberOfChapters: (json['numberOfChapters'] as num?)?.toInt() ?? 0,
    );
  }
}
