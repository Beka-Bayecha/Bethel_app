class ChurchDirectoryItem {
  const ChurchDirectoryItem({
    required this.id,
    required this.name,
    required this.city,
    required this.region,
    required this.address,
    required this.description,
  });

  final String id;
  final String name;
  final String city;
  final String region;
  final String address;
  final String description;

  factory ChurchDirectoryItem.fromJson(Map<String, dynamic> json) {
    return ChurchDirectoryItem(
      id: json['id'] as String,
      name: json['name'] as String,
      city: json['city'] as String,
      region: json['region'] as String? ?? '',
      address: json['address'] as String? ?? '',
      description: json['description'] as String,
    );
  }
}

class ChurchEvent {
  const ChurchEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.startsAt,
    required this.venue,
    required this.churchName,
    required this.city,
  });

  final String id;
  final String title;
  final String description;
  final DateTime startsAt;
  final String venue;
  final String churchName;
  final String city;

  factory ChurchEvent.fromJson(Map<String, dynamic> json) {
    final church = json['churches'];
    if (church is! Map) {
      throw const FormatException('Event is missing its church information.');
    }

    final churchData = Map<String, dynamic>.from(church);
    return ChurchEvent(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      startsAt: DateTime.parse(json['starts_at'] as String),
      venue: json['venue'] as String,
      churchName: churchData['name'] as String,
      city: churchData['city'] as String,
    );
  }
}
