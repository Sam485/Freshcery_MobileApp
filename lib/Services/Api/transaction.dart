import 'dart:convert';

import 'package:freshcery/Model/DTO/orderDTO.dart';
import 'package:freshcery/const/global.dart';
import 'package:http/http.dart' as http;

class TransactionApiHandler {
  final String baseUrl = "${url}api/Orders";

  Future<List<OrderDTO>> getAllOrders() async {
    List<OrderDTO> data = [];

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
        data = jsonData.map((e) => OrderDTO.fromJson(e)).toList();
      }
    } catch (e) {
      return data;
    }
    return data;
  }

  Future<OrderDTO?> getOrdersById({required int id}) async {
    final uri = Uri.parse("$baseUrl/$id");
    try {
      final response = await http.get(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      if (response.statusCode >= 200 && response.statusCode <= 299) {
        final dynamic jsondata = json.decode(response.body);
        return OrderDTO.fromJson(jsondata);
      }
    } catch (e) {
      return null;
    }
    return null;
  }

  Future<http.Response> updateOrder({
    required int id,
    required OrderDTO Order,
  }) async {
    final uri = Uri.parse("$baseUrl/$id");
    late http.Response response;
    try {
      response = await http.put(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json;charset=UTF-8',
        },
        body: json.encode(Order),
      );
    } catch (e) {
      return response;
    }
    return response;
  }

  Future<http.Response> addOrders({required OrderDTO Order}) async {
    final uri = Uri.parse(baseUrl);
    late http.Response response;
    try {
      response = await http.post(
        uri,
        headers: <String, String>{
          'Content-Type': 'application/json;charset=UTF-8',
        },
        body: json.encode(Order),
      );
    } catch (e) {
      return response;
    }
    return response;
  }
}
