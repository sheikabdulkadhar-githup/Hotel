/// Cart item model

class CartItem {
  final String pic;
  final String name;
  final int amt;
  int quantity;

  CartItem({
    required this.pic,
    required this.name,
    required this.amt,
    this.quantity = 1,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      pic: json['pic'],
      name: json['name'],
      amt: json['amt'],
      quantity: json['quantity'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pic': pic,
      'name': name,
      'amt': amt,
      'quantity': quantity,
    };
  }
}
