import 'package:flutter/material.dart';

class NotificationModel {
  final int id;
  final String type;
  final String title;
  final String message;
  final String timestamp;
  bool read;
  final int? articleId;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;

  NotificationModel({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.read,
    this.articleId,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
  });
}
