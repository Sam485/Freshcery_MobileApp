import 'package:freshcery/Model/cartModel.dart';
import 'package:freshcery/Model/categoryModel.dart';
import 'package:freshcery/Model/orderDetailModel.dart';

class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final int discount;
  final int quantity;
  final String expDate;
  final int categoryId;
  final int status;
  final DateTime? createdAt;
  final String? updateBy;
  final DateTime? updateAt;
  final String? image;
  final Category? category;
  final List<OrderDetail>? orderDetails;
  final List<Cart>? carts;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.discount,
    required this.quantity,
    required this.expDate,
    required this.categoryId,
    required this.status,
    this.createdAt,
    this.updateBy,
    this.updateAt,
    this.image,
    this.category,
    this.orderDetails,
    this.carts,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'] ?? 0,
    title: json['title'] ?? '',
    description: json['description'] ?? '',
    price: (json['price'] ?? 0.0).toDouble(),
    discount: json['discount'] ?? 0,
    quantity: json['quantity'] ?? 0,
    expDate: json['expDate'] ?? '',
    categoryId: json['categoryId'] ?? 0,
    status: json['status'] ?? 0,
    createdAt: json['createdAt'] != null
        ? DateTime.parse(json['createdAt'])
        : null,
    updateBy: json['updateBy'],
    updateAt: json['updateAt'] != null
        ? DateTime.parse(json['updateAt'])
        : null,
    image: json['image'],
    category: json['category'] != null
        ? Category.fromJson(json['category'])
        : null,
    orderDetails: json['orderDetails'] != null
        ? List<OrderDetail>.from(
            json['orderDetails'].map((x) => OrderDetail.fromJson(x)),
          )
        : null,
    carts: json['carts'] != null
        ? List<Cart>.from(json['carts'].map((x) => Cart.fromJson(x)))
        : null,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'price': price,
    'discount': discount,
    'quantity': quantity,
    'expDate': expDate,
    'categoryId': categoryId,
    'status': status,
    'createdAt': createdAt?.toIso8601String(),
    'updateBy': updateBy,
    'updateAt': updateAt?.toIso8601String(),
    'image': image,
    'category': category?.toJson(),
    'orderDetails': orderDetails?.map((x) => x.toJson()).toList(),
    'carts': carts?.map((x) => x.toJson()).toList(),
  };

  Product copyWith({
    int? id,
    String? title,
    String? description,
    double? price,
    int? discount,
    int? quantity,
    String? expDate,
    int? categoryId,
    int? status,
    DateTime? createdAt,
    String? updateBy,
    DateTime? updateAt,
    String? image,
    Category? category,
    List<OrderDetail>? orderDetails,
    List<Cart>? carts,
  }) {
    return Product(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      discount: discount ?? this.discount,
      quantity: quantity ?? this.quantity,
      expDate: expDate ?? this.expDate,
      categoryId: categoryId ?? this.categoryId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updateBy: updateBy ?? this.updateBy,
      updateAt: updateAt ?? this.updateAt,
      image: image ?? this.image,
      category: category ?? this.category,
      orderDetails: orderDetails ?? this.orderDetails,
      carts: carts ?? this.carts,
    );
  }
}
