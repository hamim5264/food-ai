import 'package:flutter/material.dart';
import '../../services/chat_service.dart';

class ChatSheet extends StatelessWidget {
  const ChatSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: ChatService.fetchChats(),
      builder: (_, snapshot) {
        if (!snapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Center(
              child: CircularProgressIndicator(color: Colors.deepOrangeAccent),
            ),
          );
        }

        final List chats = snapshot.data!["chats"] is List
            ? snapshot.data!["chats"]
            : [];

        return _SheetLayout(
          title: "Chats",
          child: Column(
            children: chats
                .map(
                  (c) => _item(
                    title: c["sender_name"] ?? "Supplier",
                    subtitle: c["last_message"] ?? "No message",
                    badge: c["unread"] == true ? "Unread" : "Read",
                    badgeColor: c["unread"] == true
                        ? Colors.orange
                        : Colors.grey,
                  ),
                )
                .toList(),
          ),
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
      Text(label, style: const TextStyle(color: Colors.grey)),
      const SizedBox(height: 4),
      Text(
        value,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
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
                fontSize: 14,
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
              fontSize: 12,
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
