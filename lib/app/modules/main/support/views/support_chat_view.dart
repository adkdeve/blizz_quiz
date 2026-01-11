import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/support_chat_controller.dart';

class SupportChatScreenView extends GetView<SupportChatController> {
  const SupportChatScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0820),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1535),
        titleSpacing: 0,
        title: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Support Chat",
                    style: TextStyle(color: Colors.white, fontSize: 16)),
                Obx(() => Text(
                  controller.isConnected.value
                      ? "Support Connected"
                      : "Connecting...",
                  style: TextStyle(
                      color: controller.isConnected.value
                          ? const Color(0xFF2ECC71)
                          : const Color(0xFFA0A0B8),
                      fontSize: 11),
                )),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // 📨 Messages
          Expanded(
            child: Obx(() => ListView.builder(
              controller: controller.scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: controller.messages.length,
              itemBuilder: (context, index) {
                final msg = controller.messages[index];
                final isUser = msg.sender == "user";
                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: Column(
                      crossAxisAlignment: isUser
                          ? CrossAxisAlignment.end
                          : CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: isUser
                              ? MainAxisAlignment.end
                              : MainAxisAlignment.start,
                          children: [
                            if (!isUser)
                              const Text("Support Admin",
                                  style: TextStyle(
                                      color: Color(0xFFA0A0B8),
                                      fontSize: 11)),
                            const SizedBox(width: 4),
                            Text(msg.timestamp,
                                style: const TextStyle(
                                    color: Color(0xFFA0A0B8),
                                    fontSize: 11)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                          constraints:
                          const BoxConstraints(maxWidth: 280),
                          decoration: BoxDecoration(
                            color: isUser
                                ? const Color(0xFF6C5CE7)
                                : const Color(0xFF1A1535),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(isUser ? 20 : 6),
                              topRight: Radius.circular(isUser ? 6 : 20),
                              bottomLeft: const Radius.circular(20),
                              bottomRight: const Radius.circular(20),
                            ),
                            border: isUser
                                ? null
                                : Border.all(
                                color: const Color(0xFF2D2055)),
                          ),
                          child: Text(
                            msg.text,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            )),
          ),

          // ✍️ Input area
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFF1A1535),
              border: Border(top: BorderSide(color: Color(0xFF2D2055))),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller.inputController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Type your message...",
                      hintStyle: const TextStyle(color: Color(0xFFA0A0B8)),
                      filled: true,
                      fillColor: const Color(0xFF252045),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                        const BorderSide(color: Color(0xFF2D2055)),
                      ),
                    ),
                    onSubmitted: (_) => controller.sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: controller.sendMessage,
                  icon: const Icon(Icons.send, color: Colors.white),
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(
                        const Color(0xFF6C5CE7)),
                    shape: WidgetStateProperty.all(RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
