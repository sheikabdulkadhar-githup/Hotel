/// Search Result model
class SearchResultModel {
  final String id;
  final String name;
  final String image;
  final String address;
  final double rating;
  final String deliveryTime;
  final double distance;
  final bool isPopular;
  
  const SearchResultModel({
    required this.id,
    required this.name,
    required this.image,
    required this.address,
    required this.rating,
    required this.deliveryTime,
    required this.distance,
    this.isPopular = false,
  });
  
  factory SearchResultModel.fromJson(Map<String, dynamic> json) {
    return SearchResultModel(
      id: json['id'] as String,
      name: json['name'] as String,
      image: json['image'] as String,
      address: json['address'] as String,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      deliveryTime: json['delivery_time'] as String,
      distance: (json['distance'] as num?)?.toDouble() ?? 0,
      isPopular: json['is_popular'] as bool? ?? false,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'address': address,
      'rating': rating,
      'delivery_time': deliveryTime,
      'distance': distance,
      'is_popular': isPopular,
    };
  }
}
