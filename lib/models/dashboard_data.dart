class DashboardData {
  final int orders;
  final int chats;
  final int lowStock;
  final int expiring;

  final int timeSaved;
  final int errors;
  final int autoActions;
  final int efficiency;

  DashboardData({
    required this.orders,
    required this.chats,
    required this.lowStock,
    required this.expiring,
    required this.timeSaved,
    required this.errors,
    required this.autoActions,
    required this.efficiency,
  });
}
