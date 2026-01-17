import '../core/api_client.dart';

class ChatService {
  static Future<Map<String, dynamic>> fetchChats({
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final res = await ApiClient.get(
        "/api/supplier-chat/chats?page=$page&per_page=$perPage",
      );

      if (res["status"] == true && res["data"]?["chats"] is List) {
        return {
          "success": true,
          "chats": res["data"]["chats"],
          "pagination": res["data"]["pagination"],
        };
      }

      return {"success": false, "chats": []};
    } catch (e) {
      return {"success": false, "chats": []};
    }
  }
}
