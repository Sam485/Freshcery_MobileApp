class CartDTO {
  final int id;
  final int userId;
  final int proId;
  final int proQty;
  final ProductDTO product;

  CartDTO({
    required this.id,
    required this.userId,
    required this.proId,
    required this.proQty,
    required this.product,
  });

  // From JSON constructor
  factory CartDTO.fromJson(Map<String, dynamic> json) {
    return CartDTO(
      id: json['id'] as int,
      userId: json['userId'] as int,
      proId: json['proId'] as int,
      proQty: json['proQty'] as int,
      product: ProductDTO.fromJson(json['product'] as Map<String, dynamic>),
    );
  }

  // To JSON method
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'proId': proId,
      'proQty': proQty,
      'product': product.toJson(),
    };
  }

  // Copy with method for immutability
  CartDTO copyWith({
    int? id,
    int? userId,
    int? proId,
    int? proQty,
    ProductDTO? product,
  }) {
    return CartDTO(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      proId: proId ?? this.proId,
      proQty: proQty ?? this.proQty,
      product: product ?? this.product,
    );
  }

  @override
  String toString() {
    return 'CartDTO(id: $id, userId: $userId, proId: $proId, proQty: $proQty, product: $product)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CartDTO &&
        other.id == id &&
        other.userId == userId &&
        other.proId == proId &&
        other.proQty == proQty &&
        other.product == product;
  }

  @override
  int get hashCode {
    return Object.hash(id, userId, proId, proQty, product);
  }
}

class ProductDTO {
  final int id;
  final String title;
  final double price;
  final String image;

  ProductDTO({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
  });

  // From JSON constructor
  factory ProductDTO.fromJson(Map<String, dynamic> json) {
    return ProductDTO(
      id: json['id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      image: json['image'] as String,
    );
  }

  // To JSON method
  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'price': price, 'image': image};
  }

  // Copy with method for immutability
  ProductDTO copyWith({int? id, String? title, double? price, String? image}) {
    return ProductDTO(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      image: image ?? this.image,
    );
  }

  @override
  String toString() {
    return 'ProductDTO(id: $id, title: $title, price: $price, image: $image)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProductDTO &&
        other.id == id &&
        other.title == title &&
        other.price == price &&
        other.image == image;
  }

  @override
  int get hashCode {
    return Object.hash(id, title, price, image);
  }
}
