/// Cart Item model
class CartItemModel {
  final String id;
  final String name;
  final int price;
  final String image;
  final int quantity;
  final List<String> variants;
  final String? specialInstructions;
  final int totalPrice;
  
  const CartItemModel({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    this.quantity = 1,
    required this.variants,
    this.specialInstructions,
  }) : totalPrice = price * quantity;
  
  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'] as String,
      name: json['name'] as String,
      price: json['price'] as int,
      image: json['image'] as String,
      quantity: json['quantity'] as int? ?? 1,
      variants: List<String>.from(json['variants'] as List? ?? []),
      specialInstructions: json['special_instructions'] as String?,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'image': image,
      'quantity': quantity,
      'variants': variants,
      'special_instructions': specialInstructions,
      'total_price': totalPrice,
    };
  }
  
  CartItemModel copyWith({
    String? id,
    String? name,
    int? price,
    String? image,
    int? quantity,
    List<String>? variants,
    String? specialInstructions,
  }) {
    return CartItemModel(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      image: image ?? this.image,
      quantity: quantity ?? this.quantity,
      variants: variants ?? this.variants,
      specialInstructions: specialInstructions ?? this.specialInstructions,
    );
  }
}
