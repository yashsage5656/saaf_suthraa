import 'package:flutter/material.dart';

class NotificationModel {
  final String title;
  final String message;
  final String time;

  NotificationModel({
    required this.title,
    required this.message,
    required this.time,
  });
}

class NotificationProvider extends ChangeNotifier {
  final List<NotificationModel> _notifications = [
    NotificationModel(
      title: 'New Message',
      message: 'You have received a new message.',
      time: '2 mins ago',
    ),
    NotificationModel(
      title: 'App Update',
      message: 'Version 2.0 is now available!',
      time: '1 hour ago',
    ),
    NotificationModel(
      title: 'Reminder',
      message: "Don't forget your meeting at 3 PM.",
      time: 'Yesterday',
    ),
  ];

  List<NotificationModel> get notifications => _notifications;
}
