import 'package:flutter/material.dart';
import 'orders_page.dart';
import 'my_details_page.dart';
import 'address_page.dart';
import 'promo_page.dart';
import 'notification_page.dart';
import 'help_page.dart';
import 'about_page.dart';
import 'log.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  // 🔴 DEMO unread notification count
  int unreadCount = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),

      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // ================= PROFILE =================
          Row(
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage("assets/images/girlavatar.jpg"),
              ),
              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Pihu Sharma",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "pihu97@gmail.com",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // ================= MENU =================
          thinDivider(),
          accountTile(
            context,
            Icons.shopping_bag_outlined,
            "Orders",
            const OrdersPage(),
          ),

          thinDivider(),
          accountTile(
            context,
            Icons.person_outline,
            "My Details",
            const MyDetailsPage(),
          ),

          thinDivider(),
          accountTile(
            context,
            Icons.location_on_outlined,
            "Delivery Address",
            const AddressPage(),
          ),

          thinDivider(),
          accountTile(
            context,
            Icons.card_giftcard,
            "Promo Code",
            const PromoPage(),
          ),

          // ================= NOTIFICATIONS (ICON BADGE) =================
          thinDivider(),
          ListTile(
            leading: Stack(
              children: [
                const Icon(Icons.notifications_none, size: 32),

                // 🔴 BADGE ON ICON
                if (unreadCount > 0)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      child: Center(
                        child: Text(
                          unreadCount.toString(), // 1,2,3...
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            title: const Text(
              "Notifications",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            trailing: const Icon(Icons.arrow_forward_ios, size: 20),

            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationPage()),
              );

              // 🔥 Open ke baad badge clear
              setState(() {
                unreadCount = 0;
              });
            },
          ),

          thinDivider(),
          accountTile(context, Icons.help_outline, "Help", const HelpPage()),

          thinDivider(),
          accountTile(context, Icons.info_outline, "About", const AboutPage()),

          thinDivider(),
          const SizedBox(height: 30),

          // ================= LOGOUT =================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Container(
              height: 65,
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text("Logout"),
                      content: const Text("Are you sure you want to logout?"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Cancel"),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const LoginPage(),
                              ),
                              (route) => false,
                            );
                          },
                          child: const Text("Logout"),
                        ),
                      ],
                    ),
                  );
                },
                child: Row(
                  children: const [
                    SizedBox(width: 25),
                    Icon(Icons.logout, color: Colors.green),
                    Spacer(),
                    Text(
                      "Log Out",
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Spacer(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

///// 🔹 ACCOUNT TILE
Widget accountTile(
  BuildContext context,
  IconData icon,
  String title,
  Widget page,
) {
  return ListTile(
    leading: Icon(icon, size: 32),
    title: Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    ),
    trailing: const Icon(Icons.arrow_forward_ios, size: 20),
    onTap: () {
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    },
  );
}

/// 🔹 DIVIDER
Widget thinDivider() {
  return const Divider(thickness: 0.4, height: 12);
}
