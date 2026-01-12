import 'dart:convert';
import 'package:freshcery/Model/productModel.dart'; // Update with your actual path
import 'package:freshcery/const/global.dart';
import 'package:http/http.dart' as http;

class ProductApiHandler {
  final String baseUrl = "${url}api/products";

  Future<List<Product>> getProducts() async {
    List<Product> data = [];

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
        data = jsonData.map((e) => Product.fromJson(e)).toList();
      }
    } catch (e) {
      return data;
    }
    return data;
  }

  Future<Product?> getProductById(int id) async {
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
        return Product.fromJson(jsonData);
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<http.Response> updateProduct({
    required int id,
    required Product product,
  }) async {
    final uri = Uri.parse("$baseUrl/$id");
    late http.Response response;
    try {
      response = await http.put(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: json.encode(product.toJson()),
      );
    } catch (e) {
      return response;
    }
    return response;
  }

  Future<http.Response> addProduct({required Product product}) async {
    final uri = Uri.parse(baseUrl);
    late http.Response response;
    try {
      response = await http.post(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: json.encode(product.toJson()),
      );
    } catch (e) {
      return response;
    }
    return response;
  }

  Future<http.Response> deleteProduct({required int id}) async {
    final uri = Uri.parse('$baseUrl/$id');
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

  // Additional methods for product-specific operations
  Future<List<Product>> getProductsByCategory(int categoryId) async {
    List<Product> data = [];
    final uri = Uri.parse("$baseUrl/category/$categoryId");

    try {
      final response = await http.get(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      if (response.statusCode >= 200 && response.statusCode <= 299) {
        final List<dynamic> jsonData = json.decode(response.body);
        data = jsonData.map((e) => Product.fromJson(e)).toList();
      }
    } catch (e) {
      return data;
    }
    return data;
  }

  Future<List<Product>> searchProducts(String query) async {
    List<Product> data = [];
    final uri = Uri.parse("$baseUrl/search?q=$query");

    try {
      final response = await http.get(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      if (response.statusCode >= 200 && response.statusCode <= 299) {
        final List<dynamic> jsonData = json.decode(response.body);
        data = jsonData.map((e) => Product.fromJson(e)).toList();
      }
    } catch (e) {
      return data;
    }
    return data;
  }

  Future<http.Response> updateProductQuantity({
    required int id,
    required int quantity,
  }) async {
    final uri = Uri.parse("$baseUrl/$id/quantity");
    late http.Response response;
    try {
      response = await http.patch(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: json.encode({'quantity': quantity}),
      );
    } catch (e) {
      return response;
    }
    return response;
  }
}
