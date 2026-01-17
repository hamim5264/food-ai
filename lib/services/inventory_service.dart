import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants.dart';

class InventoryService {
  static Future<Map<String, dynamic>> getProducts() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("jwt_token");

    if (token == null) return {"success": false};

    final res = await http.get(
      Uri.parse("$baseUrl/api/data/products"),
      headers: {"Authorization": "Bearer $token"},
    );

    final data = jsonDecode(res.body);

    if (res.statusCode == 200 && data["status"] == true) {
      return {"success": true, "products": data["data"]};
    }

    return {"success": false};
  }

  static Future<Map<String, dynamic>> getCriticalAlerts() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("jwt_token");

    if (token == null) return {"success": false};

    final res = await http.get(
      Uri.parse("$baseUrl/api/data/alerts/critical"),
      headers: {"Authorization": "Bearer $token"},
    );

    final data = jsonDecode(res.body);

    if (res.statusCode == 200 && data["status"] == true) {
      return {"success": true, "data": data["data"]};
    }

    return {"success": false};
  }

  static Future<Map<String, dynamic>> getAiInsights() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("jwt_token");

    if (token == null) return {"success": false};

    final res = await http.get(
      Uri.parse("$baseUrl/api/ai-insights/all"),
      headers: {"Authorization": "Bearer $token"},
    );

    final data = jsonDecode(res.body);

    if (res.statusCode == 200 && data["status"] == "success") {
      return {"success": true, "insights": data["insights"]};
    }

    return {"success": false};
  }

  static Future<Map<String, dynamic>> waitForProduct({
    required int productId,
    required int days,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("jwt_token");
    if (token == null) return {"success": false};

    final res = await http.post(
      Uri.parse("$baseUrl/api/inventory/alerts/wait"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({"product_id": productId, "days": days}),
    );

    final data = jsonDecode(res.body);
    return data is Map<String, dynamic> ? data : {"success": false};
  }

  static Future<Map<String, dynamic>> switchProduct({
    required int productId,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("jwt_token");
    if (token == null) return {"success": false};

    final res = await http.post(
      Uri.parse("$baseUrl/api/inventory/alerts/switch"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({"product_id": productId}),
    );

    final data = jsonDecode(res.body);
    return data is Map<String, dynamic> ? data : {"success": false};
  }

  static Future<Map<String, dynamic>> callSupplier({
    required int supplierId,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("jwt_token");
    if (token == null) return {"success": false};

    final res = await http.post(
      Uri.parse("$baseUrl/api/inventory/alerts/call"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({"supplier_id": supplierId}),
    );

    final data = jsonDecode(res.body);
    return data is Map<String, dynamic> ? data : {"success": false};
  }
}
