class Category {
  final String? id;
  final String? name;
  final String? description;
  final String? imageUrl;
  final Map<String, dynamic> rawMap;
  
  Category({this.id, this.name, this.description, this.imageUrl, this.rawMap = const {}});
}
