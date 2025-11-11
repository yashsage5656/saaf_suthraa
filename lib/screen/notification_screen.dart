import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saafsuthraa/provider/notification_provider.dart';
import 'package:saafsuthraa/widgets/common_app_bar.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = Provider.of<NotificationProvider>(
      context,
    ).notifications;

    return Scaffold(
      backgroundColor: const Color(0xFFF5FAFA),
      appBar: CommonAppBar(
        title: "Notifications",
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 4,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: ListTile(
              leading: const Icon(
                Icons.notifications_none,
                color: Color(0xFF1E88E5),
                size: 30,
              ),
              title: Text(
                notification.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(notification.message),
                  const SizedBox(height: 4),
                  Text(
                    notification.time,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // You can navigate to a details page if needed
              },
            ),
          );
        },
      ),
    );
  }
}
