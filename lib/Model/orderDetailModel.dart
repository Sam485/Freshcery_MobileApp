import 'package:freshcery/Model/orderModel.dart';
import 'package:freshcery/Model/productModel.dart';
import 'package:freshcery/Model/userModel.dart';

class OrderDetail {
  final int id;
  final int userId;
  final int proId;
  final int orderId;
  final int quantity;
  final double price;
  final int discount;
  final double subTotal;
  final DateTime createdAt;
  final User? user;
  final Product? product;
  final Order? order;

  OrderDetail({
    required this.id,
    required this.userId,
    required this.proId,
    required this.orderId,
    required this.quantity,
    required this.price,
    required this.discount,
    required this.subTotal,
    required this.createdAt,
    this.user,
    this.product,
    this.order,
  });

  factory OrderDetail.fromJson(Map<String, dynamic> json) => OrderDetail(
    id: json['id'] ?? 0,
    userId: json['userId'] ?? 0,
    proId: json['proId'] ?? 0,
    orderId: json['orderId'] ?? 0,
    quantity: json['quantity'] ?? 1, // Default to 1 as per Range attribute
    price: (json['price'] ?? 0.0).toDouble(),
    discount: json['discount'] ?? 0,
    subTotal: (json['subTotal'] ?? 0.0).toDouble(),
    createdAt: json['createdAt'] != null
        ? DateTime.parse(json['createdAt'])
        : DateTime.now().toUtc(),
    user: json['user'] != null ? User.fromJson(json['user']) : null,
    product: json['product'] != null ? Product.fromJson(json['product']) : null,
    order: json['order'] != null ? Order.fromJson(json['order']) : null,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'proId': proId,
    'orderId': orderId,
    'quantity': quantity,
    'price': price,
    'discount': discount,
    'subTotal': subTotal,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'user': user?.toJson(),
    'product': product?.toJson(),
    'order': order?.toJson(),
  };

  OrderDetail copyWith({
    int? id,
    int? userId,
    int? proId,
    int? orderId,
    int? quantity,
    double? price,
    int? discount,
    double? subTotal,
    DateTime? createdAt,
    User? user,
    Product? product,
    Order? order,
  }) {
    return OrderDetail(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      proId: proId ?? this.proId,
      orderId: orderId ?? this.orderId,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      discount: discount ?? this.discount,
      subTotal: subTotal ?? this.subTotal,
      createdAt: createdAt ?? this.createdAt,
      user: user ?? this.user,
      product: product ?? this.product,
      order: order ?? this.order,
    );
  }
}
