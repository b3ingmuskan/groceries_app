import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F6F6),
      appBar: AppBar(
        title: const Text("About"),
        backgroundColor: Colors.green,
        elevation: 0,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ================= TOP SECTION =================
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.green, Colors.green.shade600],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: const [
                Icon(Icons.shopping_cart, size: 80, color: Colors.white),
                SizedBox(height: 10),
                Text(
                  "Grocery App",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text("Version 1.0.0", style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // ================= ABOUT APP =================
          infoCard(
            title: "About this app",
            icon: Icons.info_outline,
            content:
                "This grocery app helps users order fresh groceries online, "
                "track orders, manage addresses, and receive notifications. "
                "The app is designed with a clean and user-friendly interface.",
          ),

          const SizedBox(height: 16),

          // ================= FEATURES =================
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.green),
                      SizedBox(width: 8),
                      Text(
                        "Key Features",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  featureRow("Browse grocery products"),
                  featureRow("Place and track orders"),
                  featureRow("Notifications & offers"),
                  featureRow("Manage profile & address"),
                  featureRow("Help & support section"),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // ================= DEVELOPER =================
          infoCard(
            title: "Developer",
            icon: Icons.person_outline,
            content:
                "Developed by: Muskan Sharma\n\n"
                "This app is created for learning and academic project purposes.",
          ),

          const SizedBox(height: 24),

          // ================= FOOTER =================
          Center(
            child: Text(
              "© 2026 Grocery App",
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

///// 🔹 INFO CARD (Reusable)
Widget infoCard({
  required String title,
  required IconData icon,
  required String content,
}) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.green),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(content, style: const TextStyle(fontSize: 16, height: 1.4)),
        ],
      ),
    ),
  );
}

///// 🔹 FEATURE ROW
class featureRow extends StatelessWidget {
  final String text;

  const featureRow(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}
