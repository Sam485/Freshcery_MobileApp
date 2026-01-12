import 'dart:convert';

import 'package:freshcery/Model/userModel.dart';
import 'package:freshcery/const/global.dart';
import 'package:http/http.dart' as http;

class UserApiHandler {
  final String baseUrl = "${url}api/users";

  Future<List<User>> getUsers() async {
    List<User> data = [];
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
        data = jsonData.map((e) => User.fromJson(e)).toList();
      }
    } catch (e) {
      return data;
    }
    return data;
  }

  Future<User?> getUserByEmail(String email) async {
    final uri = Uri.parse("$baseUrl/$email");
    try {
      final response = await http.get(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      if (response.statusCode >= 200 && response.statusCode <= 299) {
        final dynamic jsonData = json.decode(response.body);
        return User.fromJson(jsonData);
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<http.Response> updateUser({
    required int id,
    required User user,
  }) async {
    final uri = Uri.parse("$baseUrl/$id");
    late http.Response response;

    try {
      response = await http.put(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: json.encode(user.toJson()),
      );
    } catch (e) {
      return response;
    }
    return response;
  }

  Future<http.Response> addUser({required User user}) async {
    final uri = Uri.parse(baseUrl);
    late http.Response response;
    try {
      response = await http.post(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: json.encode(user.toJson()),
      );
    } catch (e) {
      return response;
    }
    return response;
  }

  Future<http.Response> deleteUser({required int id}) async {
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

  Future<User?> loginUser({
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse("$baseUrl/login/$email/$password");
    try {
      final response = await http.get(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      if (response.statusCode >= 200 && response.statusCode <= 299) {
        final dynamic jsonData = json.decode(response.body);
        return User.fromJson(jsonData);
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<User?> forgetPass({required email}) async {
    final uri = Uri.parse("$baseUrl/forget/$email");
    try {
      final response = await http.get(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      if (response.statusCode >= 200 && response.statusCode <= 299) {
        final dynamic jsonData = json.decode(response.body);
        return User.fromJson(jsonData);
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<http.Response> updatePassword({
    required int id,
    required String password,
  }) async {
    final uri = Uri.parse("$baseUrl/updatepass/$id/$password");
    late http.Response response;

    try {
      response = await http.put(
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

  Future<bool> sentEmail({required String email, required int code}) async {
    final uri = Uri.parse("$baseUrl/sentemail/$email/$code");
    try {
      final response = await http.get(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json charset=UTF-8',
        },
      );
      if (response.statusCode >= 200 && response.statusCode <= 299) {
        return true;
      }
    } catch (e) {
      return false;
    }
    return false;
  }
}
