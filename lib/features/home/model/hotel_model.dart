/// Hotel model for home screen
class HotelModel {
  final String id;
  final String name;
  final String image;
  final String address;
  final String deliveryTime;
  final double distance;
  final double rating;
  final double reviewCount;
  final List<String> cuisines;
  final bool isPopular;
  final bool isOpen;
  final double deliveryCharge;
  final String? logo;
  
  const HotelModel({
    required this.id,
    required this.name,
    required this.image,
    required this.address,
    required this.deliveryTime,
    required this.distance,
    required this.rating,
    this.reviewCount = 0,
    required this.cuisines,
    this.isPopular = false,
    this.isOpen = true,
    required this.deliveryCharge,
    this.logo,
  });
  
  factory HotelModel.fromJson(Map<String, dynamic> json) {
    return HotelModel(
      id: json['id'] as String,
      name: json['name'] as String,
      image: json['image'] as String,
      address: json['address'] as String,
      deliveryTime: json['delivery_time'] as String,
      distance: (json['distance'] as num?)?.toDouble() ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      reviewCount: (json['review_count'] as num?)?.toDouble() ?? 0,
      cuisines: List<String>.from(json['cuisines'] as List? ?? []),
      isPopular: json['is_popular'] as bool? ?? false,
      isOpen: json['is_open'] as bool? ?? true,
      deliveryCharge: (json['delivery_charge'] as num?)?.toDouble() ?? 0,
      logo: json['logo'] as String?,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'address': address,
      'delivery_time': deliveryTime,
      'distance': distance,
      'rating': rating,
      'review_count': reviewCount,
      'cuisines': cuisines,
      'is_popular': isPopular,
      'is_open': isOpen,
      'delivery_charge': deliveryCharge,
      'logo': logo,
    };
  }
  
  HotelModel copyWith({
    String? id,
    String? name,
    String? image,
    String? address,
    String? deliveryTime,
    double? distance,
    double? rating,
    double? reviewCount,
    List<String>? cuisines,
    bool? isPopular,
    bool? isOpen,
    double? deliveryCharge,
    String? logo,
  }) {
    return HotelModel(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      address: address ?? this.address,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      distance: distance ?? this.distance,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      cuisines: cuisines ?? this.cuisines,
      isPopular: isPopular ?? this.isPopular,
      isOpen: isOpen ?? this.isOpen,
      deliveryCharge: deliveryCharge ?? this.deliveryCharge,
      logo: logo ?? this.logo,
    );
  }
}
