import 'package:flutter/material.dart';
import 'notif_logic.dart';

class NotificationScreen extends StatelessWidget {
  final List<AppNotification> notifications;

  const NotificationScreen({super.key, required this.notifications});

  IconData getIcon(String type) {
    if (type == "critical") return Icons.error;
    if (type == "warning") return Icons.warning;
    return Icons.info;
  }

  Color getColor(String type) {
    if (type == "critical") return Colors.red;
    if (type == "warning") return Colors.orange;
    return Colors.blue;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifikasi")),
      body: notifications.isEmpty
          ? const Center(child: Text("Tidak ada notifikasi"))
          : ListView.builder(
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final n = notifications[index];
                return ListTile(
                  leading: Icon(getIcon(n.type), color: getColor(n.type)),
                  title: Text(n.title),
                  subtitle: Text(n.message),
                );
              },
            ),
    );
  }
}