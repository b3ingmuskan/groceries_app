import 'package:flutter/material.dart';

class HelpPage extends StatefulWidget {
  const HelpPage({super.key});

  @override
  State<HelpPage> createState() => _HelpPageState();
}

class _HelpPageState extends State<HelpPage> {
  String searchText = "";

  final List<Map<String, dynamic>> faqs = [
    {
      "question": "Where is my order?",
      "answer":
          "You can track your order from the Orders section. Once dispatched, live delivery updates will appear there.",
      "icon": Icons.shopping_bag_outlined,
    },
    {
      "question": "Payment issue",
      "answer":
          "If your payment failed but money was deducted, the refund will be processed within 5–7 working days.",
      "icon": Icons.payment,
    },
    {
      "question": "Delivery problem",
      "answer":
          "If your delivery is delayed or missing, please contact support from the Help section.",
      "icon": Icons.local_shipping_outlined,
    },
    {
      "question": "Account related issue",
      "answer":
          "For login or profile related issues, verify your details or contact support.",
      "icon": Icons.account_circle_outlined,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredFaqs = faqs.where((faq) {
      return faq["question"].toLowerCase().contains(searchText.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xffF6F6F6),
      appBar: AppBar(
        title: const Text("Help & Support"),
        backgroundColor: Colors.green,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ================= HEADER =================
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: const [
                Icon(Icons.help_outline, color: Colors.black87, size: 30),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    "How can we help you?",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ================= SEARCH BAR =================
          TextField(
            onChanged: (value) {
              setState(() {
                searchText = value;
              });
            },
            decoration: InputDecoration(
              hintText: "Search your question...",
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ================= FAQ TITLE =================
          const Text(
            "Frequently Asked Questions",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          if (filteredFaqs.isEmpty)
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                "No matching questions found.",
                style: TextStyle(color: Colors.grey),
              ),
            ),

          ...filteredFaqs.map((faq) => faqTile(faq)).toList(),

          const SizedBox(height: 20),

          // ================= CONTACT SUPPORT =================
          const Text(
            "Contact Support",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          contactTile(
            icon: Icons.call,
            title: "Call Us",
            subtitle: "+91 98765 43210",
          ),

          contactTile(
            icon: Icons.email_outlined,
            title: "Email Support",
            subtitle: "support@groceryapp.com",
          ),
        ],
      ),
    );
  }
}

///// 🔽 EXPANDABLE FAQ TILE (NO HIGHLIGHT)
Widget faqTile(Map<String, dynamic> faq) {
  return Card(
    margin: const EdgeInsets.only(bottom: 10),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: ExpansionTile(
      leading: Icon(faq["icon"], color: Colors.black87, size: 40),
      title: Text(
        faq["question"],
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      children: [
        Text(
          faq["answer"],
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 10),
      ],
    ),
  );
}

///// 📞 CONTACT TILE
Widget contactTile({
  required IconData icon,
  required String title,
  required String subtitle,
}) {
  return Card(
    margin: const EdgeInsets.only(bottom: 10),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: ListTile(
      leading: Icon(icon, color: Colors.green, size: 36),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
    ),
  );
}
