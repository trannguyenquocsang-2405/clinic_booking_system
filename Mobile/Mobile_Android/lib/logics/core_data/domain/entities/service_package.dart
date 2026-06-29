class ServicePackage {
  final String? id;
  final String? name;
  final String? description;
  final double? price;
  final String? hospitalId;
  final String? imageUrl;
  final int? bookingCount;
  final Map<String, dynamic> rawMap;

  ServicePackage({
    this.id,
    this.name,
    this.description,
    this.price,
    this.hospitalId,
    this.imageUrl,
    this.bookingCount,
    this.rawMap = const {},
  });
}
