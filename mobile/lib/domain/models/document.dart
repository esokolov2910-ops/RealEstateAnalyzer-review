class RealEstateDocument {
  final int? id;
  final String title;
  final String address;
  final String cadastralNumber;
  final double area;
  final String ownerName;
  final DateTime createdAt;

  RealEstateDocument({
    this.id,
    required this.title,
    required this.address,
    required this.cadastralNumber,
    required this.area,
    required this.ownerName,
    required this.createdAt,
  });
}
