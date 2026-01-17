import 'package:flutter/material.dart';
import '../../services/ai_chat_service.dart';

class AiAssistantSheet extends StatefulWidget {
  const AiAssistantSheet({super.key});

  @override
  State<AiAssistantSheet> createState() => _AiAssistantSheetState();
}

class _AiAssistantSheetState extends State<AiAssistantSheet> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];
  bool _loading = false;
  bool _initialLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  Future<void> _loadMessages() async {
    final res = await AiChatService.getMessages();

    if (res["success"] == true && res["messages"] is List) {
      final List msgs = res["messages"];

      setState(() {
        for (final m in msgs) {
          _messages.add({
            "sender": m["sender"] ?? "ai",
            "message": _extractText(m["message"]),
          });
        }
        _initialLoading = false;
      });
    } else {
      setState(() => _initialLoading = false);
    }
  }

  String _extractText(dynamic message) {
    if (message is String) return message;
    if (message is Map && message["text"] is String) {
      return message["text"];
    }
    return "⚠️ Unsupported message format";
  }

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty || _loading) return;

    setState(() {
      _loading = true;
      _messages.insert(0, {"sender": "user", "message": text});
      _controller.clear();
    });

    final res = await AiChatService.sendMessage(text);

    setState(() {
      _messages.insert(0, {
        "sender": "ai",
        "message": res["success"] == true
            ? res["message"] ?? "⚠️ Empty AI response"
            : "⚠️ Failed to get AI response",
      });
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
        child: Column(
          children: [
            Container(
              height: 8,
              width: 40,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            Row(
              children: const [
                CircleAvatar(
                  backgroundColor: Color(0xFFFF7A2F),
                  child: Icon(Icons.auto_awesome, color: Colors.white),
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

            const SizedBox(height: 12),

            Expanded(
              child: _initialLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: Colors.deepOrangeAccent,
                      ),
                    )
                  : ListView.builder(
                      reverse: true,
                      itemCount: _messages.length,
                      itemBuilder: (_, i) {
                        final msg = _messages[i];
                        final isUser = msg["sender"] == "user";

                        return Align(
                          alignment: isUser
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(12),
                            constraints: const BoxConstraints(maxWidth: 280),
                            decoration: BoxDecoration(
                              color: isUser
                                  ? const Color(0xFFFFECE5)
                                  : Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            // child: Text(
                            //   msg["message"] ?? "",
                            //   style: const TextStyle(fontSize: 14),
                            // ),
                            child: Text(
                              msg["message"] ?? "",
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                                fontWeight: FontWeight.w400, // Regular
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),

            Row(
              children: [
                Expanded(
                  // child: TextField(
                  //   controller: _controller,
                  //   textInputAction: TextInputAction.send,
                  //   onSubmitted: (_) => _send(),
                  //   decoration: InputDecoration(
                  //     hintText: "Ask AI something...",
                  //     filled: true,
                  //     fillColor: Colors.grey.shade100,
                  //     border: OutlineInputBorder(
                  //       borderRadius: BorderRadius.circular(14),
                  //       borderSide: BorderSide.none,
                  //     ),
                  //   ),
                  // ),
                  child: TextField(
                    controller: _controller,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _send(),
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14,
                      fontWeight: FontWeight.w400, // Regular
                    ),
                    decoration: InputDecoration(
                      hintText: "Ask AI something...",
                      hintStyle: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: _loading
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.deepOrangeAccent,
                          ),
                        )
                      : const Icon(Icons.send, color: Color(0xFFFF7A2F)),
                  onPressed: _send,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
