import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'constants.dart';

class ApiClient {
  static Future<Map<String, dynamic>> get(String path) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("jwt_token");

    final res = await http.get(
      Uri.parse("$baseUrl$path"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    final body = jsonDecode(res.body);
    return body is Map<String, dynamic> ? body : {};
  }

  static Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("jwt_token");

    final res = await http.post(
      Uri.parse("$baseUrl$path"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode(body ?? {}),
    );

    final data = jsonDecode(res.body);
    return data is Map<String, dynamic> ? data : {};
  }
}
