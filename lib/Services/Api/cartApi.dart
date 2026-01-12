import 'dart:convert';
import 'package:freshcery/Model/DTO/cartDTO.dart';
import 'package:freshcery/Model/cartModel.dart';
import 'package:freshcery/const/global.dart';
import 'package:http/http.dart' as http;

class CartapiHandler {
  final String baseUrl = "${url}api/carts";

  Future<List<Cart>> getCarts() async {
    List<Cart> data = [];

    final uri = Uri.parse(baseUrl);
    try {
      final response = await http.get(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      if (response.statusCode >= 200 && response.statusCode <= 299) {
        final List<dynamic> jsonData = json.decode(response.body);
        data = jsonData.map((e) => Cart.fromJson(e)).toList();
      }
    } catch (e) {
      return data;
    }
    return data;
  }

  Future<Cart?> getCartsById(int id) async {
    final uri = Uri.parse("$baseUrl/$id");
    try {
      final response = await http.get(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      if (response.statusCode >= 200 && response.statusCode <= 299) {
        final dynamic jsonData = json.decode(response.body);
        return Cart.fromJson(jsonData);
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<http.Response> updateCart({
    required int id,
    required Cart cart,
  }) async {
    final uri = Uri.parse("$baseUrl/$id");
    late http.Response response;
    try {
      response = await http.put(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: json.encode(cart.toJson()),
      );
    } catch (e) {
      return response;
    }
    return response;
  }

  Future<http.Response> addToCart({required CartDTO cart}) async {
    final uri = Uri.parse(baseUrl);
    late http.Response response;
    try {
      response = await http.post(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: json.encode(cart.toJson()),
      );
    } catch (e) {
      return response;
    }
    return response;
  }

  Future<http.Response> deleteCart({required int id}) async {
    final uri = Uri.parse("$baseUrl/$id");
    late http.Response response;
    try {
      response = await http.delete(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
    } catch (e) {
      return response;
    }
    return response;
  }
}
