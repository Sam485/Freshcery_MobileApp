import 'package:freshcery/Model/cartModel.dart';
import 'package:freshcery/Model/orderDetailModel.dart';
import 'package:freshcery/Model/orderModel.dart';

class User {
  final int id;
  final String fullname;
  final String email;
  final String username;
  final String mypassword;
  final String image;
  final String? address;
  final String? city;
  final String? country;
  final int? zipCode;
  final int? phoneNumber;
  final int? verificationCode;
  final DateTime createdAt;
  final List<Order>? orders;
  final List<Cart>? carts;
  final List<OrderDetail>? orderDetails;

  User({
    required this.id,
    required this.fullname,
    required this.email,
    required this.username,
    required this.mypassword,
    required this.image,
    this.address,
    this.city,
    this.country,
    this.zipCode,
    this.phoneNumber,
    this.verificationCode,
    required this.createdAt,
    this.orders,
    this.carts,
    this.orderDetails,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'] ?? 0,
    fullname: json['fullname'] ?? '',
    email: json['email'] ?? '',
    username: json['username'] ?? '',
    mypassword: json['mypassword'] ?? '',
    image: json['image'] ?? '',
    address: json['address'],
    city: json['city'],
    country: json['country'],
    zipCode: json['zipCode'],
    phoneNumber: json['phoneNumber'],
    verificationCode: json['verificationCode'],
    createdAt: json['createdAt'] != null
        ? DateTime.parse(json['createdAt'])
        : DateTime.now(),
    orders: json['orders'] != null
        ? List<Order>.from(json['orders'].map((x) => Order.fromJson(x)))
        : null,
    carts: json['carts'] != null
        ? List<Cart>.from(json['carts'].map((x) => Cart.fromJson(x)))
        : null,
    orderDetails: json['orderDetails'] != null
        ? List<OrderDetail>.from(
            json['orderDetails'].map((x) => OrderDetail.fromJson(x)),
          )
        : null,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'fullname': fullname,
    'email': email,
    'username': username,
    'mypassword': mypassword,
    'image': image,
    'address': address,
    'city': city,
    'country': country,
    'zipCode': zipCode,
    'phoneNumber': phoneNumber,
    'verificationCode': verificationCode,
    'createdAt': createdAt.toIso8601String(),
    'orders': orders?.map((x) => x.toJson()).toList(),
    'carts': carts?.map((x) => x.toJson()).toList(),
    'orderDetails': orderDetails?.map((x) => x.toJson()).toList(),
  };

  User copyWith({
    int? id,
    String? fullname,
    String? email,
    String? username,
    String? mypassword,
    String? image,
    String? address,
    String? city,
    String? country,
    int? zipCode,
    int? phoneNumber,
    int? verificationCode,
    DateTime? createdAt,
    List<Order>? orders,
    List<Cart>? carts,
    List<OrderDetail>? orderDetails,
  }) {
    return User(
      id: id ?? this.id,
      fullname: fullname ?? this.fullname,
      email: email ?? this.email,
      username: username ?? this.username,
      mypassword: mypassword ?? this.mypassword,
      image: image ?? this.image,
      address: address ?? this.address,
      city: city ?? this.city,
      country: country ?? this.country,
      zipCode: zipCode ?? this.zipCode,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      verificationCode: verificationCode ?? this.verificationCode,
      createdAt: createdAt ?? this.createdAt,
      orders: orders ?? this.orders,
      carts: carts ?? this.carts,
      orderDetails: orderDetails ?? this.orderDetails,
    );
  }
}
