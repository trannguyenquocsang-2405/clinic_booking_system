import '../../domain/entities/service_package.dart';

class ServicePackageModel extends ServicePackage {
  ServicePackageModel({
    super.id,
    super.name,
    super.description,
    super.price,
    super.hospitalId,
    super.imageUrl,
    super.bookingCount,
    super.rawMap,
  });

  factory ServicePackageModel.fromJson(Map<String, dynamic> json) {
    return ServicePackageModel(
      id: json['_id'] ?? json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'] != null ? double.tryParse(json['price'].toString()) : null,
      hospitalId: json['hospitalId'] ?? json['hospital_id'],
      imageUrl: json['imageUrl'] ?? json['image_url'],
      bookingCount: json['booking_count'] ?? json['total_bookings'] ?? 0,
      rawMap: json,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'hospitalId': hospitalId,
      'imageUrl': imageUrl,
      'bookingCount': bookingCount,
    };
  }
}
