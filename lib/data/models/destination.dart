class Destination {
  const Destination({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.funFact,
    required this.imageUrl,
    required this.locationLabel,
    required this.latitude,
    required this.longitude,
    required this.ticketPrice,
    required this.openHours,
    required this.rating,
    required this.tags,
  });

  final String id;
  final String name;
  final String category;
  final String description;
  final String funFact;
  final String imageUrl;
  final String locationLabel;
  final double latitude;
  final double longitude;
  final int ticketPrice;
  final String openHours;
  final double rating;
  final List<String> tags;
}
