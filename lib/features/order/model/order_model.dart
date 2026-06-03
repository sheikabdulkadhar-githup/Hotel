/// Order model
import 'package:foodies/features/cart/model/cart_item_model.dart';

class OrderModel {
  final String id;
  final String userId;
  final List<CartItemModel> items;
  final double subtotal;
  final double deliveryCharge;
  final double tax;
  final double discount;
  final double total;
  final String status;
  final String? deliveryAddress;
  final String? paymentMethod;
  final String? notes;
  final DateTime createdAt;
  final DateTime? estimatedDelivery;
  final String? deliveryTime;
  
  const OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.deliveryCharge,
    required this.tax,
    this.discount = 0,
    required this.total,
    required this.status,
    this.deliveryAddress,
    this.paymentMethod,
    this.notes,
    required this.createdAt,
    this.estimatedDelivery,
    this.deliveryTime,
  });
  
  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      items: (json['items'] as List?)
          ?.map((e) => CartItemModel.fromJson(e as Map<String, dynamic>))
          .toList() ?? [],
      subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0,
      deliveryCharge: (json['delivery_charge'] as num?)?.toDouble() ?? 0,
      tax: (json['tax'] as num?)?.toDouble() ?? 0,
      discount: (json['discount'] as num?)?.toDouble() ?? 0,
      total: (json['total'] as num?)?.toDouble() ?? 0,
      status: json['status'] as String,
      deliveryAddress: json['delivery_address'] as String?,
      paymentMethod: json['payment_method'] as String?,
      notes: json['notes'] as String?,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at'] as String) : DateTime.now(),
      estimatedDelivery: json['estimated_delivery'] != null ? DateTime.parse(json['estimated_delivery'] as String) : null,
      deliveryTime: json['delivery_time'] as String?,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'items': items.map((e) => e.toJson()).toList(),
      'subtotal': subtotal,
      'delivery_charge': deliveryCharge,
      'tax': tax,
      'discount': discount,
      'total': total,
      'status': status,
      'delivery_address': deliveryAddress,
      'payment_method': paymentMethod,
      'notes': notes,
      'created_at': createdAt.toIso8601String(),
      'estimated_delivery': estimatedDelivery?.toIso8601String(),
      'delivery_time': deliveryTime,
    };
  }
  
  OrderModel copyWith({
    String? id,
    String? userId,
    List<CartItemModel>? items,
    double? subtotal,
    double? deliveryCharge,
    double? tax,
    double? discount,
    double? total,
    String? status,
    String? deliveryAddress,
    String? paymentMethod,
    String? notes,
    DateTime? createdAt,
    DateTime? estimatedDelivery,
    String? deliveryTime,
  }) {
    return OrderModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      deliveryCharge: deliveryCharge ?? this.deliveryCharge,
      tax: tax ?? this.tax,
      discount: discount ?? this.discount,
      total: total ?? this.total,
      status: status ?? this.status,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      estimatedDelivery: estimatedDelivery ?? this.estimatedDelivery,
      deliveryTime: deliveryTime ?? this.deliveryTime,
    );
  }
}
