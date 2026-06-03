/// Category model for home screen
class CategoryModel {
  final String id;
  final String name;
  final String image;
  final int? itemCount;
  
  const CategoryModel({
    required this.id,
    required this.name,
    required this.image,
    this.itemCount,
  });
  
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      image: json['image'] as String,
      itemCount: json['item_count'] as int?,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'item_count': itemCount,
    };
  }
}
