import 'package:flutter/material.dart';
import '../../data/dummy_notifications.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifikasi"),
      ),
      body: ListView.builder(
        itemCount: dummyNotifications.length,
        itemBuilder: (context, index) {
          final notif = dummyNotifications[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Icon(
                notif.title.contains("Selesai")
                    ? Icons.check_circle
                    : notif.title.contains("Diproses")
                        ? Icons.timelapse
                        : Icons.notifications,
                color: notif.title.contains("Selesai")
                    ? Colors.green
                    : notif.title.contains("Diproses")
                        ? Colors.orange
                        : Colors.blue,
              ),
              title: Text(notif.title),
              subtitle: Text(notif.message),
              trailing: Text(notif.time),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Navigasi ke tiket (dummy)"),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}