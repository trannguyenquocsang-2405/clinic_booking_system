import '../../domain/entities/banner.dart';

class BannerModel extends AppBanner {
  BannerModel({super.id, super.imageUrl, super.link, super.rawMap});

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: json['_id'] ?? json['id'],
      imageUrl: json['imageUrl'] ?? json['image_url'],
      link: json['link'],
      rawMap: json,
    );
  }
}
