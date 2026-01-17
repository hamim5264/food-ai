import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants.dart';

class AiChatService {
  static Future<Map<String, dynamic>> getMessages({
    int page = 1,
    int perPage = 50,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("jwt_token");

    if (token == null) {
      return {"success": false};
    }

    final res = await http.get(
      Uri.parse("$baseUrl/api/chat/messages?page=$page&per_page=$perPage"),
      headers: {"Authorization": "Bearer $token"},
    );

    final data = jsonDecode(res.body);

    if (res.statusCode == 200 && data["status"] == true) {
      return {"success": true, "messages": data["data"]["messages"]};
    }

    return {"success": false};
  }

  static Future<Map<String, dynamic>> sendMessage(String message) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("jwt_token");

    if (token == null) {
      return {"success": false};
    }

    final res = await http.post(
      Uri.parse("$baseUrl/api/chat/sendMessage"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({"message": message}),
    );

    final data = jsonDecode(res.body);

    if (res.statusCode == 200 && data["status"] == true) {
      final aiResponse = data["data"]?["ai_response"];

      final String messageText = aiResponse is Map
          ? (aiResponse["message"] ?? "")
          : "";

      return {"success": true, "message": messageText};
    }

    return {"success": false};
  }
}
