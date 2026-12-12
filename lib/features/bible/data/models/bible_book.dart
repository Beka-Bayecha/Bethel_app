class BibleBook {
  final String id;
  final String name;
  final String commonName;
  final String? shortName;
  final int numberOfChapters;
  final int bookNumber;
  final String? usfm;
  final String? testament;

  const BibleBook({
    required this.id,
    required this.name,
    required this.commonName,
    this.shortName,
    required this.numberOfChapters,
    this.bookNumber = 0,
    this.usfm,
    this.testament,
  });

  factory BibleBook.fromJson(Map<String, dynamic> json) {
    final chapters = json['chapters'];
    final bookName = json['book']?.toString().replaceAll('_', ' ');
    final usfm = json['usfm']?.toString();

    return BibleBook(
      id: usfm ?? json['id']?.toString() ?? '',
      name: bookName ?? json['name']?.toString() ?? 'Unknown',
      commonName: bookName ?? json['commonName']?.toString() ?? 'Unknown',
      shortName: usfm ?? json['shortName']?.toString(),
      numberOfChapters: chapters is List
          ? chapters.length
          : (json['numberOfChapters'] as num?)?.toInt() ?? 0,
      bookNumber: (json['book_number'] as num?)?.toInt() ?? 0,
      usfm: usfm,
      testament: json['testament']?.toString(),
    );
  }
}
