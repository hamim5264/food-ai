import 'inventory_service.dart';
import 'chat_service.dart';
import 'order_service.dart';
import '../models/dashboard_data.dart';

class DashboardAggregatorService {
  static Future<DashboardData> loadDashboard({
    int supplierId = 1, // TODO: replace with logged-in supplier id
  }) async {
    final alertRes = await InventoryService.getCriticalAlerts();

    final List alerts = alertRes["success"] == true && alertRes["data"] is List
        ? alertRes["data"]
        : [];

    final int errorCount = alerts.length;

    final aiRes = await InventoryService.getAiInsights();

    final Map<String, dynamic> insights =
        aiRes["success"] == true && aiRes["insights"] is Map<String, dynamic>
        ? aiRes["insights"]
        : {};

    final dynamic expiringRaw =
        insights["waste_reduction"]?["data_used"]?["expiring_products"];

    final List expiringProducts = expiringRaw is List ? expiringRaw : [];

    final dynamic recommendations =
        insights["waste_reduction"]?["insights"]?["recommendations"];

    final int autoActions = recommendations is List
        ? recommendations.length
        : 0;

    final int efficiency = autoActions > 0 ? 10 : 0;

    final int timeSaved = autoActions * 2; // minutes

    final productsRes = await InventoryService.getProducts();

    final List products =
        productsRes["success"] == true && productsRes["products"] is List
        ? productsRes["products"]
        : [];

    final int lowStockCount = products
        .where((p) => p is Map && p["is_low_stock"] == true)
        .length;

    final chatRes = await ChatService.fetchChats();

    final int chatCount = chatRes["success"] == true && chatRes["chats"] is List
        ? chatRes["chats"].length
        : 0;

    final orderRes = await OrderService.getOrdersBySupplier(supplierId);

    int orderCount = 0;
    if (orderRes["success"] == true &&
        orderRes["data"] is Map<String, dynamic>) {
      orderCount = orderRes["data"]["total_orders"] ?? 0;
    }

    return DashboardData(
      orders: orderCount,
      chats: chatCount,
      lowStock: lowStockCount,
      expiring: expiringProducts.length,
      timeSaved: timeSaved,
      errors: errorCount,
      autoActions: autoActions,
      efficiency: efficiency,
    );
  }
}
