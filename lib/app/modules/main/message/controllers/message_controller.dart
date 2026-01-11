import 'package:get/get.dart';

import '../../../../data/models/message_model.dart';

class MessageController extends GetxController {
  var messages = <MessageModel>[].obs;
  var messageText = ''.obs;

  @override
  void onInit() {
    messages.addAll([
      MessageModel(
        id: 1,
        text: "Hi there",
        sender: "other",
        timestamp: "3:07 AM",
        read: true,
      ),
      MessageModel(
        id: 2,
        text: "Okz",
        sender: "user",
        timestamp: "3:38 AM",
        read: true,
      ),
    ]);
    super.onInit();
  }

  void sendMessage() {
    if (messageText.value.trim().isEmpty) return;

    final now = DateTime.now();
    final hour = now.hour % 12 == 0 ? 12 : now.hour % 12;
    final minute = now.minute.toString().padLeft(2, '0');
    final amPm = now.hour >= 12 ? 'PM' : 'AM';
    final timestamp = "$hour:$minute $amPm";

    final newMessage = MessageModel(
      id: messages.length + 1,
      text: messageText.value,
      sender: "user",
      timestamp: timestamp,
    );

    messages.add(newMessage);
    messageText.value = '';

    // Simulate response
    Future.delayed(const Duration(seconds: 2), () {
      final response = MessageModel(
        id: messages.length + 1,
        text: "Thanks for your message! 👍",
        sender: "other",
        timestamp: timestamp,
      );
      messages.add(response);
    });
  }
}
