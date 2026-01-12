import 'package:freshcery/Model/orderDetailModel.dart';
import 'package:freshcery/Model/userModel.dart';

class Order {
  final int id;
  final String name;
  final String? companyName;
  final String address;
  final String city;
  final String country;
  final String zipCode;
  final String email;
  final String phoneNumber;
  final String? orderNotes;
  final String status;
  final int isPaid;
  final double price;
  final int userId;
  final DateTime createdAt;
  final String? updateBy;
  final DateTime? updateAt;
  final User? user;
  final List<OrderDetail>? orderDetails;

  Order({
    required this.id,
    required this.name,
    this.companyName,
    required this.address,
    required this.city,
    required this.country,
    required this.zipCode,
    required this.email,
    required this.phoneNumber,
    this.orderNotes,
    required this.status,
    required this.isPaid,
    required this.price,
    required this.userId,
    required this.createdAt,
    this.updateBy,
    this.updateAt,
    this.user,
    this.orderDetails,
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json['id'] ?? 0,
    name: json['name'] ?? '',
    companyName: json['companyName'] ?? '',
    address: json['address'] ?? '',
    city: json['city'] ?? '',
    country: json['country'] ?? '',
    zipCode: json['zipCode'] ?? '',
    email: json['email'] ?? '',
    phoneNumber: json['phoneNumber'] ?? '',
    orderNotes: json['orderNotes'] ?? '',
    status: json['status'] ?? '',
    isPaid: json['isPaid'] ?? 0,
    price: (json['price'] ?? 0.0).toDouble(),
    userId: json['userId'] ?? 0,
    createdAt: json['createdAt'] != null
        ? DateTime.parse(json['createdAt'])
        : DateTime.now(),
    updateBy: json['updateBy'],
    updateAt: json['updateAt'] != null
        ? DateTime.parse(json['updateAt'])
        : null,
    user: json['user'] != null ? User.fromJson(json['user']) : null,
    orderDetails: json['orderDetails'] != null
        ? List<OrderDetail>.from(
            json['orderDetails'].map((x) => OrderDetail.fromJson(x)),
          )
        : null,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'companyName': companyName,
    'address': address,
    'city': city,
    'country': country,
    'zipCode': zipCode,
    'email': email,
    'phoneNumber': phoneNumber,
    'orderNotes': orderNotes,
    'status': status,
    'isPaid': isPaid,
    'price': price,
    'userId': userId,
    'createdAt': createdAt.toIso8601String(),
    'updateBy': updateBy,
    'updateAt': updateAt?.toIso8601String(),
    'user': user?.toJson(),
    'orderDetails': orderDetails?.map((x) => x.toJson()).toList(),
  };

  Order copyWith({
    int? id,
    String? name,
    String? companyName,
    String? address,
    String? city,
    String? country,
    String? zipCode,
    String? email,
    String? phoneNumber,
    String? orderNotes,
    String? status,
    int? isPaid,
    double? price,
    int? userId,
    DateTime? createdAt,
    String? updateBy,
    DateTime? updateAt,
    User? user,
    List<OrderDetail>? orderDetails,
  }) {
    return Order(
      id: id ?? this.id,
      name: name ?? this.name,
      companyName: companyName ?? this.companyName,
      address: address ?? this.address,
      city: city ?? this.city,
      country: country ?? this.country,
      zipCode: zipCode ?? this.zipCode,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      orderNotes: orderNotes ?? this.orderNotes,
      status: status ?? this.status,
      isPaid: isPaid ?? this.isPaid,
      price: price ?? this.price,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updateBy: updateBy ?? this.updateBy,
      updateAt: updateAt ?? this.updateAt,
      user: user ?? this.user,
      orderDetails: orderDetails ?? this.orderDetails,
    );
  }
}
