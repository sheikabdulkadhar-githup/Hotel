/// Menu Item model
class MenuItemModel {
  final String id;
  final String name;
  final String description;
  final int price;
  final double rating;
  final String image;
  final List<String> variants;
  final bool isVegetarian;
  final bool isVegan;
  final bool isPopular;
  final int calories;
  final String? prepTime;
  
  const MenuItemModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.image,
    required this.variants,
    this.isVegetarian = false,
    this.isVegan = false,
    this.isPopular = false,
    required this.calories,
    this.prepTime,
  });
  
  factory MenuItemModel.fromJson(Map<String, dynamic> json) {
    return MenuItemModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: json['price'] as int,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      image: json['image'] as String,
      variants: List<String>.from(json['variants'] as List? ?? []),
      isVegetarian: json['is_vegetarian'] as bool? ?? false,
      isVegan: json['is_vegan'] as bool? ?? false,
      isPopular: json['is_popular'] as bool? ?? false,
      calories: json['calories'] as int,
      prepTime: json['prep_time'] as String?,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'rating': rating,
      'image': image,
      'variants': variants,
      'is_vegetarian': isVegetarian,
      'is_vegan': isVegan,
      'is_popular': isPopular,
      'calories': calories,
      'prep_time': prepTime,
    };
  }
}
