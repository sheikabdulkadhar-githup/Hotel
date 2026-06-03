/// Profile model
class ProfileModel {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? avatar;
  final String? address;
  final String? city;
  final String? pincode;
  final DateTime? createdAt;
  final int orderCount;
  final double totalSpent;
  
  const ProfileModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.avatar,
    this.address,
    this.city,
    this.pincode,
    this.createdAt,
    this.orderCount = 0,
    this.totalSpent = 0,
  });
  
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String?,
      avatar: json['avatar'] as String?,
      address: json['address'] as String?,
      city: json['city'] as String?,
      pincode: json['pincode'] as String?,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at'] as String) : null,
      orderCount: json['order_count'] as int? ?? 0,
      totalSpent: (json['total_spent'] as num?)?.toDouble() ?? 0,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'avatar': avatar,
      'address': address,
      'city': city,
      'pincode': pincode,
      'created_at': createdAt?.toIso8601String(),
      'order_count': orderCount,
      'total_spent': totalSpent,
    };
  }
  
  ProfileModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? avatar,
    String? address,
    String? city,
    String? pincode,
    DateTime? createdAt,
    int? orderCount,
    double? totalSpent,
  }) {
    return ProfileModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatar: avatar ?? this.avatar,
      address: address ?? this.address,
      city: city ?? this.city,
      pincode: pincode ?? this.pincode,
      createdAt: createdAt ?? this.createdAt,
      orderCount: orderCount ?? this.orderCount,
      totalSpent: totalSpent ?? this.totalSpent,
    );
  }
}
