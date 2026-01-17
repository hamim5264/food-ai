import 'package:flutter/material.dart';
import '../../services/inventory_service.dart';

class AutomationsSheet extends StatelessWidget {
  const AutomationsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: InventoryService.getAiInsights(),
      builder: (_, snapshot) {
        if (!snapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: CircularProgressIndicator(color: Colors.deepOrangeAccent),
          );
        }

        final insights = snapshot.data!["insights"];
        final List recs =
            insights["waste_reduction"]["insights"]["recommendations"];

        return _SheetLayout(
          title: "Automations",
          child: _metric("Total Automations", recs.length.toString()),
        );
      },
    );
  }
}

class _SheetLayout extends StatelessWidget {
  final String title;
  final Widget child;

  const _SheetLayout({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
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
          // Text(
          //   title,
          //   style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          // ),
          Text(
            title,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.w700, // Bold
            ),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

Widget _metric(String label, String value) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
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
      const SizedBox(height: 4),
      // Text(
      //   value,
      //   style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      // ),
      Text(
        value,
        style: const TextStyle(
          fontFamily: 'Poppins',
          fontSize: 22,
          fontWeight: FontWeight.w700, // Bold
        ),
      ),

    ],
  );
}

Widget _item({
  required String title,
  required String subtitle,
  required String badge,
  required Color badgeColor,
}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: badgeColor.withOpacity(0.1),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            // Text(subtitle, style: const TextStyle(color: Colors.grey)),
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w600, // SemiBold
              ),
            ),
            Text(
              subtitle,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                fontWeight: FontWeight.w400, // Regular
                color: Colors.grey,
              ),
            ),

          ],
        ),
        // Chip(
        //   label: Text(badge),
        //   backgroundColor: badgeColor.withOpacity(0.2),
        //   labelStyle: TextStyle(color: badgeColor),
        // ),
        Chip(
          label: Text(
            badge,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500, // Medium
              color: badgeColor,
            ),
          ),
          backgroundColor: badgeColor.withOpacity(0.2),
        ),
      ],
    ),
  );
}
