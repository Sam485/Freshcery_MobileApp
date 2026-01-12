import 'dart:convert';
import 'package:freshcery/Model/categoryModel.dart'; // Update with your actual path
import 'package:freshcery/const/global.dart';
import 'package:http/http.dart' as http;

class CategoryApiHandler {
  final String baseUrl = "${url}api/categoriesapi";

  Future<List<Category>> getCategories() async {
    List<Category> data = [];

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
        data = jsonData.map((e) => Category.fromJson(e)).toList();
      }
    } catch (e) {
      return data;
    }
    return data;
  }

  Future<Category?> getCategoryById(int id) async {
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
        return Category.fromJson(jsonData);
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<http.Response> updateCategory({
    required int id,
    required Category category,
  }) async {
    final uri = Uri.parse("$baseUrl/$id");
    late http.Response response;
    try {
      response = await http.put(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: json.encode(category.toJson()),
      );
    } catch (e) {
      return response;
    }
    return response;
  }

  Future<http.Response> addCategory({required Category category}) async {
    final uri = Uri.parse(baseUrl);
    late http.Response response;
    try {
      response = await http.post(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: json.encode(category.toJson()),
      );
    } catch (e) {
      return response;
    }
    return response;
  }

  Future<http.Response> deleteCategory({required int id}) async {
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

  // Additional methods for category-specific operations
  Future<List<Category>> getCategoriesWithProducts() async {
    List<Category> data = [];
    final uri = Uri.parse("$baseUrl/with-products");

    try {
      final response = await http.get(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      if (response.statusCode >= 200 && response.statusCode <= 299) {
        final List<dynamic> jsonData = json.decode(response.body);
        data = jsonData.map((e) => Category.fromJson(e)).toList();
      }
    } catch (e) {
      return data;
    }
    return data;
  }

  Future<List<Category>> searchCategories(String query) async {
    List<Category> data = [];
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
        data = jsonData.map((e) => Category.fromJson(e)).toList();
      }
    } catch (e) {
      return data;
    }
    return data;
  }

  Future<http.Response> updateCategoryImage({
    required int id,
    required String imageUrl,
  }) async {
    final uri = Uri.parse("$baseUrl/$id/image");
    late http.Response response;
    try {
      response = await http.patch(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: json.encode({'image': imageUrl}),
      );
    } catch (e) {
      return response;
    }
    return response;
  }
}
