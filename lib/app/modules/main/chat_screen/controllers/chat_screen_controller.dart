import 'package:get/get.dart';

class UserModel {
  final int id;
  final String username;
  final String displayName;
  final String avatar;
  final String lastMessage;
  final String lastActive;
  final bool online;
  final int unreadCount;

  UserModel({
    required this.id,
    required this.username,
    required this.displayName,
    required this.avatar,
    required this.lastMessage,
    required this.lastActive,
    required this.online,
    required this.unreadCount,
  });
}

class ChatScreenController extends GetxController {
  var users = <UserModel>[].obs;
  var searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    users.assignAll([
      UserModel(
          id: 1,
          username: "@DK",
          displayName: "DK",
          avatar: "DK",
          lastMessage: "Hi there",
          lastActive: "3:07 AM",
          online: true,
          unreadCount: 2),
      UserModel(
          id: 2,
          username: "@AARON_LUMSDEN",
          displayName: "Aaron Lumsden",
          avatar: "AL",
          lastMessage: "No messages yet",
          lastActive: "Yesterday",
          online: false,
          unreadCount: 0),
      UserModel(
          id: 3,
          username: "@ABDALLAH_DIALLO",
          displayName: "Abdallah Diallo",
          avatar: "AD",
          lastMessage: "No messages yet",
          lastActive: "2 days ago",
          online: false,
          unreadCount: 0),
      UserModel(
          id: 4,
          username: "@ABRAHAM_ISSAK",
          displayName: "Abraham Issak",
          avatar: "AI",
          lastMessage: "No messages yet",
          lastActive: "3 days ago",
          online: false,
          unreadCount: 0),
      UserModel(
          id: 5,
          username: "@ABRAHAM_HEBERT",
          displayName: "Abraham Hebert",
          avatar: "AH",
          lastMessage: "No messages yet",
          lastActive: "1 week ago",
          online: true,
          unreadCount: 0),
      UserModel(
          id: 6,
          username: "@ADAM",
          displayName: "Adam",
          avatar: "AD",
          lastMessage: "No messages yet",
          lastActive: "2 weeks ago",
          online: false,
          unreadCount: 0),
    ]);
  }

  List<UserModel> get filteredUsers => users
      .where((user) =>
  user.username.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
      user.displayName.toLowerCase().contains(searchQuery.value.toLowerCase()))
      .toList();
}
