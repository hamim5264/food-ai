import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants.dart';

class OrderService {
  static Future<Map<String, dynamic>> getOrdersBySupplier(
    int supplierId,
  ) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("jwt_token");

      if (token == null) {
        return {"success": false};
      }

      final res = await http.get(
        Uri.parse("$baseUrl/api/supplier-chat/orders/$supplierId"),
        headers: {"Authorization": "Bearer $token"},
      );

      final data = jsonDecode(res.body);

      if (res.statusCode == 200 && data["status"] == true) {
        final apiData = data["data"] ?? {};

        return {
          "success": true,
          "data": {
            "total_orders": apiData["total_orders"] ?? 0,
            "orders": apiData["orders"] is List ? apiData["orders"] : [],
          },
        };
      }

      return {"success": false};
    } catch (e) {
      return {"success": false};
    }
  }
}
