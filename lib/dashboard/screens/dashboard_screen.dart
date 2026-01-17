import 'package:flutter/material.dart';
import '../../models/dashboard_data.dart';
import '../../services/dashboard_aggregator_service.dart';
import '../../services/inventory_service.dart';
import '../bottom_sheet/ai_assistant_sheet.dart';
import '../bottom_sheet/automations_sheet.dart';
import '../bottom_sheet/chat_sheet.dart';
import '../bottom_sheet/efficiency_sheet.dart';
import '../bottom_sheet/errors_avoided_sheet.dart';
import '../bottom_sheet/expiring_products_sheet.dart';
import '../bottom_sheet/low_stock_sheet.dart';
import '../bottom_sheet/orders_sheet.dart';
import '../bottom_sheet/time_saved_sheet.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DashboardData? data;
  bool loading = true;

  int _currentIndex = 0;
  int _currentPage = 0;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final res = await DashboardAggregatorService.loadDashboard();
    setState(() {
      data = res;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: Colors.deepOrangeAccent),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _header(),
              const SizedBox(height: 16),
              _alertCarousel(),
              const SizedBox(height: 16),
              _aiImpact(),
              const SizedBox(height: 16),
              _statsGrid(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _bottomNav(),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFF7A2F),
        child: const Icon(Icons.auto_awesome, color: Colors.white),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            builder: (_) => const AiAssistantSheet(),
          );
        },
      ),
    );
  }

  void _openAiAssistantSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return DraggableScrollableSheet(
          initialChildSize: 0.65,
          maxChildSize: 0.95,
          minChildSize: 0.4,
          builder: (_, controller) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: SingleChildScrollView(
                controller: controller,
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
                child: _aiAssistantContent(),
              ),
            );
          },
        );
      },
    );
  }

  Widget _aiAssistantContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Container(
            height: 4,
            width: 40,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),

        Row(
          children: const [
            CircleAvatar(
              backgroundColor: Color(0xFFFFECE5),
              child: Icon(Icons.auto_awesome, color: Color(0xFFFF7A2F)),
            ),
            SizedBox(width: 10),
            // Text(
            //   "AI Assistant",
            //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            // ),
            const Text(
              "AI Assistant",
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 18,
                fontWeight: FontWeight.w700, // Bold
              ),
            ),

          ],
        ),

        const SizedBox(height: 16),

        // Text(
        //   data!.errors > 0
        //       ? "You have ${data!.errors} critical issues that need attention."
        //       : "All systems are running smoothly.",
        //   style: const TextStyle(color: Colors.grey),
        // ),
        Text(
          data!.errors > 0
              ? "You have ${data!.errors} critical issues that need attention."
              : "All systems are running smoothly.",
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 13,
            fontWeight: FontWeight.w400, // Regular
            color: Colors.grey,
          ),
        ),


        const SizedBox(height: 24),

        _metricTile("Automations", data!.autoActions),
        _metricTile("Time Saved", "${data!.timeSaved} min"),
        _metricTile("Efficiency", "${data!.efficiency}%"),
      ],
    );
  }

  Widget _metricTile(String label, dynamic value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7F8),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600, // SemiBold
            ),
          ),

          // Text(
          //   "$value",
          //   style: const TextStyle(
          //     fontWeight: FontWeight.bold,
          //     color: Color(0xFFFF7A2F),
          //   ),
          // ),
          Text(
            "$value",
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700, // Bold
              color: Color(0xFFFF7A2F),
            ),
          ),

        ],
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Image.asset("assets/images/app_logo.png", height: 26),
        const SizedBox(width: 8),
        // RichText(
        //   text: const TextSpan(
        //     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        //     children: [
        //       TextSpan(
        //         text: "Food Br",
        //         style: TextStyle(color: Colors.black),
        //       ),
        //       TextSpan(
        //         text: "AI",
        //         style: TextStyle(color: Color(0xFFFF7A2F)),
        //       ),
        //       TextSpan(
        //         text: "n",
        //         style: TextStyle(color: Colors.black),
        //       ),
        //     ],
        //   ),
        // ),
        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.w700, // Bold
            ),
            children: [
              TextSpan(text: "Food Br", style: TextStyle(color: Colors.black)),
              TextSpan(text: "AI", style: TextStyle(color: Color(0xFFFF7A2F))),
              TextSpan(text: "n", style: TextStyle(color: Colors.black)),
            ],
          ),
        ),

        const Spacer(),
        IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
      ],
    );
  }

  Widget _alertCarousel() {
    return Column(
      children: [
        SizedBox(
          height: 260,
          child: PageView.builder(
            controller: _pageController,
            itemCount: 3,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (_, __) => _alertCard(),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            3,
            (i) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              height: 6,
              width: _currentPage == i ? 18 : 6,
              decoration: BoxDecoration(
                color: _currentPage == i
                    ? const Color(0xFFFF7A2F)
                    : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _alertCard() {
    return FutureBuilder<Map<String, dynamic>>(
      future: InventoryService.getCriticalAlerts(),
      builder: (context, snapshot) {
        final bool loading =
            snapshot.connectionState == ConnectionState.waiting;

        final List alerts =
            snapshot.hasData &&
                snapshot.data!["success"] == true &&
                snapshot.data!["data"] is List
            ? snapshot.data!["data"]
            : [];

        final bool hasAlerts = alerts.isNotEmpty;
        final int alertCount = alerts.length;

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 6),
          padding: const EdgeInsets.all(20),
          decoration: _card(),
          child: Column(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: loading
                    ? Colors.grey.withOpacity(0.15)
                    : hasAlerts
                    ? Colors.redAccent.withOpacity(0.25)
                    : Colors.green.withOpacity(0.15),
                child: Icon(
                  Icons.warning_rounded,
                  color: loading
                      ? Colors.grey
                      : hasAlerts
                      ? Colors.redAccent
                      : Colors.green,
                ),
              ),

              const SizedBox(height: 12),

              // Text(
              //   loading
              //       ? "Checking alerts…"
              //       : hasAlerts
              //       ? "Action required ($alertCount)"
              //       : "No critical alerts",
              //   textAlign: TextAlign.center,
              //   style: const TextStyle(fontWeight: FontWeight.w600),
              // ),
              Text(
                loading
                    ? "Checking alerts…"
                    : hasAlerts
                    ? "Action required ($alertCount)"
                    : "No critical alerts",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600, // SemiBold
                ),
              ),


              const SizedBox(height: 4),

              // Text(
              //   loading
              //       ? "Please wait"
              //       : hasAlerts
              //       ? "Immediate attention needed"
              //       : "Everything looks good",
              //   style: const TextStyle(color: Colors.grey),
              // ),
              Text(
                loading
                    ? "Please wait"
                    : hasAlerts
                    ? "Immediate attention needed"
                    : "Everything looks good",
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13,
                  fontWeight: FontWeight.w400, // Regular
                  color: Colors.grey,
                ),
              ),


              const SizedBox(height: 10),

              if (!loading && hasAlerts)
                Wrap(
                  spacing: 8,
                  children: const [
                    _AlertChip(Icons.timer, "Wait 2 days"),
                    _AlertChip(Icons.swap_horiz, "Switch"),
                    _AlertChip(Icons.call, "Call"),
                  ],
                ),

              if (!loading && hasAlerts) const SizedBox(height: 14),

              if (!loading && hasAlerts) _actionButtons(),
            ],
          ),
        );
      },
    );
  }

  Widget _actionButtons() {
    return Row(
      children: [
        Expanded(child: _btn("Reject", Colors.grey.shade300, Colors.black)),
        const SizedBox(width: 12),
        Expanded(child: _btn("Confirm", const Color(0xFFFF7A2F), Colors.white)),
      ],
    );
  }

  Widget _aiImpact() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _card(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _impactTap(
            label: "Time",
            value: "${data!.timeSaved}m",
            onTap: () => _openSheet(const TimeSavedSheet()),
          ),
          _impactTap(
            label: "Errors",
            value: "${data!.errors}",
            onTap: () => _openSheet(const ErrorsAvoidedSheet()),
          ),
          _impactTap(
            label: "Auto",
            value: "${data!.autoActions}",
            onTap: () => _openSheet(const AutomationsSheet()),
          ),
          _impactTap(
            label: "Efficiency",
            value: "${data!.efficiency}%",
            green: true,
            onTap: () => _openSheet(const EfficiencySheet()),
          ),
        ],
      ),
    );
  }

  Widget _impactTap({
    required String value,
    required String label,
    required VoidCallback onTap,
    bool green = false,
  }) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          // Text(
          //   value,
          //   style: TextStyle(
          //     fontWeight: FontWeight.bold,
          //     color: green ? Colors.green : Colors.black,
          //   ),
          // ),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w700, // Bold
              color: green ? Colors.green : Colors.black,
            ),
          ),

          // Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              fontWeight: FontWeight.w400, // Regular
              color: Colors.grey,
            ),
          ),

        ],
      ),
    );
  }

  Widget _statsGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.7,
      children: [
        _stat(Icons.shopping_cart_outlined, data!.orders, "Orders"),
        _stat(Icons.chat_bubble_outline, data!.chats, "Chat"),
        _stat(Icons.warning_amber_rounded, data!.lowStock, "Low Stock"),
        _stat(Icons.timer_outlined, data!.expiring, "Expiring"),
      ],
    );
  }

  Widget _stat(IconData icon, int value, String label) {
    return InkWell(
      onTap: () {
        if (label == "Expiring") {
          _openSheet(const ExpiringProductsSheet());
        } else if (label == "Low Stock") {
          _openSheet(const LowStockSheet());
        } else if (label == "Orders") {
          _openSheet(const OrdersSheet());
        } else if (label == "Chat") {
          _openSheet(const ChatSheet());
        }
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: _card(),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: const Color(0xFFF2F2F2),
              child: Icon(icon, color: Colors.grey),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Text(
                //   "$value",
                //   style: const TextStyle(
                //     fontSize: 18,
                //     fontWeight: FontWeight.bold,
                //   ),
                // ),
                Text(
                  "$value",
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18,
                    fontWeight: FontWeight.w700, // Bold
                  ),
                ),

                // Text(label, style: const TextStyle(color: Colors.grey)),
                Text(
                  label,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13,
                    fontWeight: FontWeight.w400, // Regular
                    color: Colors.grey,
                  ),
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }

  void _openSheet(Widget sheet) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => sheet,
    );
  }

  // Widget _bottomNav() {
  //   return BottomNavigationBar(
  //     currentIndex: _currentIndex,
  //     onTap: (i) => setState(() => _currentIndex = i),
  //     selectedItemColor: const Color(0xFFFF7A2F),
  //     unselectedItemColor: Colors.grey,
  //     type: BottomNavigationBarType.fixed,
  //     items: const [
  //       BottomNavigationBarItem(
  //         icon: Icon(Icons.dashboard),
  //         label: "Dashboard",
  //       ),
  //       BottomNavigationBarItem(
  //         icon: Icon(Icons.trending_up),
  //         label: "Forecast",
  //       ),
  //       BottomNavigationBarItem(
  //         icon: Icon(Icons.inventory_2),
  //         label: "Products",
  //       ),
  //       BottomNavigationBarItem(icon: Icon(Icons.people), label: "Supplier"),
  //       BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
  //     ],
  //   );
  // }
  Widget _bottomNav() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (i) => setState(() => _currentIndex = i),
      selectedItemColor: const Color(0xFFFF7A2F),
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      iconSize: 22, // 👈 global smaller icon size
      selectedFontSize: 12,
      unselectedFontSize: 12,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard, size: 22),
          label: "Dashboard",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.trending_up, size: 22),
          label: "Forecast",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.inventory_2, size: 22),
          label: "Products",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.people, size: 22),
          label: "Supplier",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.chat, size: 22),
          label: "Chat",
        ),
      ],
    );
  }


  Widget _chip(IconData icon, String text) {
    return Chip(
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      labelPadding: const EdgeInsets.only(left: 2, right: 4),
      avatar: Icon(icon, size: 12, color: const Color(0xFFFF7A2F)),
      label: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Color(0xFFFF7A2F),
        ),
      ),
      backgroundColor: const Color(0xFFFFECE5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );
  }

  Widget _btn(String t, Color bg, Color tc) {
    return Container(
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      // child: Text(
      //   t,
      //   style: TextStyle(color: tc, fontWeight: FontWeight.w600),
      // ),
      child: Text(
        t,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w600, // SemiBold
          color: tc,
        ),
      ),

    );
  }

  BoxDecoration _card() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 12,
        offset: const Offset(0, 6),
      ),
    ],
  );
}

class _Impact extends StatelessWidget {
  final String v;
  final String l;
  final bool green;

  const _Impact(this.v, this.l, {this.green = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          v,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: green ? Colors.green : Colors.black,
          ),
        ),
        Text(l, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}

class _AlertChip extends StatelessWidget {
  final IconData icon;
  final String text;

  const _AlertChip(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 14, color: const Color(0xFFFF7A2F)),
      // label: Text(
      //   text,
      //   style: const TextStyle(
      //     fontSize: 12,
      //     color: Color(0xFFFF7A2F),
      //     fontWeight: FontWeight.w500,
      //   ),
      // ),
      label: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 12,
          fontWeight: FontWeight.w500, // Medium
          color: Color(0xFFFF7A2F),
        ),
      ),

      backgroundColor: const Color(0xFFFFECE5),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
    );
  }
}
