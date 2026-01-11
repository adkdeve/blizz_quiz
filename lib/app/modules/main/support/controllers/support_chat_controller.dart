import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MessageModel {
  final String text;
  final String sender;
  final String timestamp;
  MessageModel({
    required this.text,
    required this.sender,
    required this.timestamp,
  });
}

class SupportChatController extends GetxController {
  final scrollController = ScrollController();
  final inputController = TextEditingController();
  var messages = <MessageModel>[].obs;
  var isConnected = false.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    final issueType = args['issueType'] ?? 'Issue';
    final initialMessage = args['initialMessage'] ?? '';

    messages.add(MessageModel(
      text: initialMessage,
      sender: 'user',
      timestamp: _timeNow(),
    ));

    // simulate connection + first response
    Future.delayed(const Duration(seconds: 2), () {
      isConnected.value = true;
      messages.add(MessageModel(
        text:
        "Hello! I'm here to help you with your ${issueType.toLowerCase()} issue. Could you provide more details?",
        sender: 'support',
        timestamp: _timeNow(),
      ));
      _scrollToBottom();
    });
  }

  void sendMessage() {
    final text = inputController.text.trim();
    if (text.isEmpty) return;

    messages.add(MessageModel(
      text: text,
      sender: 'user',
      timestamp: _timeNow(),
    ));
    inputController.clear();
    _scrollToBottom();

    Future.delayed(const Duration(seconds: 1), () {
      messages.add(MessageModel(
        text:
        "I understand. Let me help you with that. Can you tell me more about when this issue started?",
        sender: 'support',
        timestamp: _timeNow(),
      ));
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 300), () {
      scrollController.jumpTo(scrollController.position.maxScrollExtent);
    });
  }

  String _timeNow() {
    final now = DateTime.now();
    return "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";
  }
}
