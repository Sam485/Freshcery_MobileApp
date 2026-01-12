import 'package:freshcery/Model/productModel.dart';

class Category {
  final int id;
  final String name;
  final String? image;
  final String icon;
  final String description;
  final DateTime createdAt;
  final String? updateBy;
  final DateTime? updateAt;
  final List<Product>? products;

  Category({
    required this.id,
    required this.name,
    this.image,
    required this.icon,
    required this.description,
    required this.createdAt,
    this.updateBy,
    this.updateAt,
    this.products,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'] ?? 0,
    name: json['name'] ?? '',
    image: json['image'],
    icon: json['icon'] ?? '',
    description: json['description'] ?? '',
    createdAt: json['createdAt'] != null
        ? DateTime.parse(json['createdAt'])
        : DateTime.now(),
    updateBy: json['updateBy'],
    updateAt: json['updateAt'] != null
        ? DateTime.parse(json['updateAt'])
        : null,
    products: json['products'] != null
        ? List<Product>.from(json['products'].map((x) => Product.fromJson(x)))
        : null,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'image': image,
    'icon': icon,
    'description': description,
    'createdAt': createdAt.toIso8601String(),
    'updateBy': updateBy,
    'updateAt': updateAt?.toIso8601String(),
    'products': products?.map((x) => x.toJson()).toList(),
  };

  Category copyWith({
    int? id,
    String? name,
    String? image,
    String? icon,
    String? description,
    DateTime? createdAt,
    String? updateBy,
    DateTime? updateAt,
    List<Product>? products,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      icon: icon ?? this.icon,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updateBy: updateBy ?? this.updateBy,
      updateAt: updateAt ?? this.updateAt,
      products: products ?? this.products,
    );
  }
}
