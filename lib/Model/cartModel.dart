import 'package:freshcery/Model/productModel.dart';
import 'package:freshcery/Model/userModel.dart';

class Cart {
  final int id;
  final int proId;
  final int userId;
  int proQty;
  final DateTime createdAt;
  final User? user;
  final Product? product;

  Cart({
    required this.id,
    required this.proId,
    required this.userId,
    required this.proQty,
    required this.createdAt,
    this.user,
    this.product,
  });

  factory Cart.fromJson(Map<String, dynamic> json) => Cart(
    id: json['id'] ?? 0,
    proId: json['proId'] ?? 0,
    userId: json['userId'] ?? 0,
    proQty: json['proQty'] ?? 0,
    createdAt: json['createdAt'] != null
        ? DateTime.parse(json['createdAt'])
        : DateTime.now(),
    user: json['user'] != null ? User.fromJson(json['user']) : null,
    product: json['product'] != null ? Product.fromJson(json['product']) : null,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'proId': proId,
    'userId': userId,
    'proQty': proQty,
    'createdAt': createdAt.toIso8601String(),
    'user': user?.toJson(),
    'product': product?.toJson(),
  };

  Cart copyWith({
    int? id,
    int? proId,
    int? userId,
    int? proQty,
    DateTime? createdAt,
    User? user,
    Product? product,
  }) {
    return Cart(
      id: id ?? this.id,
      proId: proId ?? this.proId,
      userId: userId ?? this.userId,
      proQty: proQty ?? this.proQty,
      createdAt: createdAt ?? this.createdAt,
      user: user ?? this.user,
      product: product ?? this.product,
    );
  }
}
