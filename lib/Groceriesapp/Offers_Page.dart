import 'package:flutter/material.dart';

class OfferPage extends StatelessWidget {
  const OfferPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text("Available Offers"), elevation: 0),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          OfferCard(
            title: "SAVE50",
            description: "Get ₹50 OFF on orders above ₹299",
            color: Colors.green,
          ),
          OfferCard(
            title: "FIRST50",
            description: "50% OFF up to ₹100 on first order",
            color: Colors.orange,
          ),
          OfferCard(
            title: "GROCERY30",
            description: "30% OFF on grocery orders above ₹199",
            color: Colors.blue,
          ),
        ],
      ),
    );
  }
}

/// 🔹 OFFER CARD UI
class OfferCard extends StatelessWidget {
  final String title;
  final String description;
  final Color color;

  const OfferCard({
    super.key,
    required this.title,
    required this.description,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: color, width: 1.2),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: color.withOpacity(0.15),
            child: Icon(Icons.local_offer, color: color, size: 26),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 6),
                Text(description, style: const TextStyle(fontSize: 14)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("$title applied 🎉"),
                  backgroundColor: color,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text("APPLY"),
          ),
        ],
      ),
    );
  }
}
