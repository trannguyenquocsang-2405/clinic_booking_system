import '../../domain/entities/category.dart';

class CategoryModel extends Category {
  CategoryModel({super.id, super.name, super.description, super.imageUrl, super.rawMap});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['_id'] ?? json['id'],
      name: json['name'],
      description: json['description'],
      imageUrl: json['imageUrl'] ?? json['image_url'],
      rawMap: json,
    );
  }
}
