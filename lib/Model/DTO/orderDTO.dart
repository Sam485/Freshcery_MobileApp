class OrderDTO {
  final int id;
  final String address;
  final double price;
  final int userId;
  final DateTime createdAt;
  final String status;
  final List<OrderDetailDTO> orderDetails;

  OrderDTO({
    required this.id,
    required this.address,
    required this.price,
    required this.userId,
    required this.createdAt,
    required this.status,
    required this.orderDetails,
  });

  factory OrderDTO.fromJson(Map<String, dynamic> json) {
    return OrderDTO(
      id: json['id'] as int,
      address: json['address'] as String,
      price: (json['price'] as num).toDouble(),
      userId: json['userId'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
      status: json['status'] as String,
      orderDetails:
          (json['orderDetails'] as List<dynamic>?)
              ?.map(
                (item) => OrderDetailDTO.fromJson(item as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'address': address,
      'price': price,
      'userId': userId,
      'createdAt': createdAt.toIso8601String(),
      'orderDetails': orderDetails.map((detail) => detail.toJson()).toList(),
    };
  }

  OrderDTO copyWith({
    int? id,
    String? address,
    double? price,
    int? userId,
    DateTime? createdAt,
    String? status,
    List<OrderDetailDTO>? orderDetails,
  }) {
    return OrderDTO(
      id: id ?? this.id,
      address: address ?? this.address,
      price: price ?? this.price,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      orderDetails: orderDetails ?? this.orderDetails,
    );
  }
}

class OrderDetailDTO {
  final int id;
  final int proId;
  final int quantity;
  final double price;
  final ProductDTO product;

  OrderDetailDTO({
    required this.id,
    required this.proId,
    required this.quantity,
    required this.price,
    required this.product,
  });

  factory OrderDetailDTO.fromJson(Map<String, dynamic> json) {
    return OrderDetailDTO(
      id: json['id'] as int,
      proId: json['proId'] as int,
      quantity: json['quantity'] as int,
      price: (json['price'] as num).toDouble(),
      product: ProductDTO.fromJson(json['product'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'proId': proId,
      'quantity': quantity,
      'price': price,
      'product': product.toJson(),
    };
  }

  OrderDetailDTO copyWith({
    int? id,
    int? proId,
    int? quantity,
    double? price,
    ProductDTO? product,
  }) {
    return OrderDetailDTO(
      id: id ?? this.id,
      proId: proId ?? this.proId,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      product: product ?? this.product,
    );
  }
}

// Assuming you have a ProductDTO model - here's a basic version
class ProductDTO {
  final int id;
  final String title;
  final double price;
  final String? description;
  final String? image;

  ProductDTO({
    required this.id,
    required this.title,
    required this.price,
    this.description,
    this.image,
  });

  factory ProductDTO.fromJson(Map<String, dynamic> json) {
    return ProductDTO(
      id: json['id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      image: json['image'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'description': description,
      'image': image,
    };
  }

  ProductDTO copyWith({
    int? id,
    String? title,
    double? price,
    String? description,
    String? image,
  }) {
    return ProductDTO(
      id: id ?? this.id,
      title: title ?? this.title,
      price: price ?? this.price,
      description: description ?? this.description,
      image: image ?? this.image,
    );
  }
}
