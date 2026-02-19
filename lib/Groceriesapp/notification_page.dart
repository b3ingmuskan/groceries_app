import 'package:flutter/material.dart';
import 'notification_card.dart';
import 'empty_state.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  List<Map<String, dynamic>> notifications = [
    {
      "title": "Order Confirmed 🎉",
      "message": "Your grocery order has been confirmed",
      "time": "2 min ago",
      "image": "assets/images/order.jpg",
      "isRead": false,
    },
    {
      "title": "Out for Delivery 🚚",
      "message": "Delivery partner is on the way",
      "time": "10 min ago",
      "image": "assets/images/delievery.jpg",
      "isRead": false,
    },
    {
      "title": "Offer Alert 🔥",
      "message": "Get 30% OFF on vegetables",
      "time": "1 hr ago",
      "image": "assets/images/offer.jpg",
      "isRead": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F6F6),
      appBar: AppBar(
        title: const Text("Notifications"),
        backgroundColor: Colors.green,
      ),
      body: notifications.isEmpty
          ? const EmptyState(
              icon: Icons.notifications_none,
              message: "No notifications yet",
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final data = notifications[index];

                return Dismissible(
                  key: Key(data["title"]),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    color: Colors.red,
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    setState(() {
                      notifications.removeAt(index);
                    });
                  },
                  child: NotificationCard(
                    title: data["title"],
                    message: data["message"],
                    time: data["time"],
                    image: data["image"],
                    isRead: data["isRead"],
                    onTap: () {
                      setState(() {
                        data["isRead"] = true;
                      });
                    },
                  ),
                );
              },
            ),
    );
  }
}
