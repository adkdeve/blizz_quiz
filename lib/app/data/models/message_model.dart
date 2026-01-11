// message_model.dart
class MessageModel {
  final int id;
  final String text;
  final String sender; // 'user' or 'other'
  final String timestamp;
  bool read;

  MessageModel({
    required this.id,
    required this.text,
    required this.sender,
    required this.timestamp,
    this.read = false,
  });
}
