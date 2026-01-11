import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/message_controller.dart';

class MessageView extends GetView<MessageController> {
  const MessageView({super.key});

  @override
  Widget build(BuildContext context) {
    final username = Get.arguments?['username'] ?? 'User';

    return Scaffold(
      backgroundColor: const Color(0xFF0B0820),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1535),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: const Color(0xFF6C5CE7),
              child: Text(
                username.substring(0, 2).toUpperCase(),
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("User", style: TextStyle(color: Colors.white)),
                Text("Online",
                    style: TextStyle(color: Color(0xFF2ECC71), fontSize: 12)),
              ],
            ),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 8.0),
            child: Icon(Icons.more_vert, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() => ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: controller.messages.length,
              itemBuilder: (context, index) {
                final msg = controller.messages[index];
                final isUser = msg.sender == "user";
                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: isUser
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isUser
                              ? const Color(0xFF6C5CE7)
                              : const Color(0xFF1A1535),
                          borderRadius: BorderRadius.only(
                            topLeft: const Radius.circular(18),
                            topRight: const Radius.circular(18),
                            bottomLeft: Radius.circular(isUser ? 18 : 0),
                            bottomRight: Radius.circular(isUser ? 0 : 18),
                          ),
                          border: !isUser
                              ? Border.all(
                              color: const Color(0xFF2D2055), width: 1)
                              : null,
                        ),
                        child: Text(
                          msg.text,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      Text(
                        msg.timestamp,
                        style: const TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                );
              },
            )),
          ),
          _buildInputBar(context),
        ],
      ),
    );
  }

  Widget _buildInputBar(BuildContext context) {
    return Container(
      color: const Color(0xFF1A1535),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.emoji_emotions_outlined,
                color: Color(0xFFA0A0B8)),
            onPressed: () {},
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Obx(() => TextField(
                style: const TextStyle(color: Colors.white),
                controller:
                TextEditingController(text: controller.messageText.value)
                  ..selection = TextSelection.fromPosition(TextPosition(
                      offset: controller.messageText.value.length)),
                onChanged: (val) => controller.messageText.value = val,
                onSubmitted: (_) => controller.sendMessage(),
                decoration: const InputDecoration(
                  // border: InputBorder.none,
                  hintText: "Your Message",
                  hintStyle: TextStyle(color: Color(0xFF6B7280)),
                ),
              )),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.attach_file, color: Color(0xFFA0A0B8)),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.send, color: Color(0xFF6C5CE7)),
            onPressed: controller.sendMessage,
          ),
        ],
      ),
    );
  }
}
