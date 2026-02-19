class CartItem {
  final int productId;
  final int quantity;

  const CartItem({required this.productId, required this.quantity});

  CartItem copyWith({int? productId, int? quantity}) => CartItem(productId: productId ?? this.productId, quantity: quantity ?? this.quantity);

  Map<String, Object?> toMap() => {'product_id': productId, 'quantity': quantity};

  factory CartItem.fromMap(Map<String, Object?> map) => CartItem(productId: map['product_id'] as int, quantity: map['quantity'] as int);
}