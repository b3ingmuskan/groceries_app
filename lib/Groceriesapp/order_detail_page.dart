import 'package:flutter/material.dart';
import 'models/order_model.dart';

class OrderDetailPage extends StatelessWidget {
  final OrderModel order;

  const OrderDetailPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bgColor = isDark ? const Color(0xFF121212) : const Color(0xFFF7F7F7);
    final cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final primaryText = isDark ? Colors.white : Colors.black;
    //final secondaryText = isDark ? Colors.grey[400] : Colors.grey[700];
    final secondaryText = isDark ? Colors.grey[400]! : Colors.grey[700]!;

    // 🔹 STATUS FLAGS (API READY)
    final bool placed = true;
    final bool packing =
        order.status == "Packing" ||
        order.status == "On the way" ||
        order.status == "Delivered";
    final bool delivered = order.status == "Delivered";

    // 🔹 STATUS TITLE
    String statusTitle;
    if (order.status == "Packing") {
      statusTitle = "Your grocery order is being packed";
    } else if (order.status == "On the way") {
      statusTitle = "Your order is on the way";
    } else if (order.status == "Delivered") {
      statusTitle = "Order delivered successfully";
    } else {
      statusTitle = "Order placed successfully";
    }

    return Scaffold(
      backgroundColor: bgColor,

      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: IconThemeData(color: primaryText),
        title: Text(
          "Order Details",
          style: TextStyle(fontWeight: FontWeight.bold, color: primaryText),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= STATUS CARD =================
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: isDark
                    ? []
                    : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    statusTitle,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: primaryText,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    delivered ? "Delivered" : "Arriving in ${order.eta}",
                    style: TextStyle(fontSize: 14, color: secondaryText),
                  ),

                  const SizedBox(height: 16),

                  // 🔴 ORDER TRACKER
                  Row(
                    children: [
                      _dot(placed),
                      _line(isDark),
                      _dot(packing),
                      _line(isDark),
                      _dot(delivered),
                    ],
                  ),

                  const SizedBox(height: 6),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Placed",
                        style: TextStyle(fontSize: 12, color: secondaryText),
                      ),
                      Text(
                        "Packing",
                        style: TextStyle(fontSize: 12, color: secondaryText),
                      ),
                      Text(
                        "Delivered",
                        style: TextStyle(fontSize: 12, color: secondaryText),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ================= ORDER INFO =================
            _sectionCard(
              cardColor: cardColor,
              title: "Order Info",
              child: Column(
                children: [
                  _infoRow("Order ID", order.orderId, secondaryText),
                  _infoRow(
                    "Date",
                    "${order.date.day}/${order.date.month}/${order.date.year}",
                    secondaryText,
                  ),
                  _infoRow("Status", order.status, secondaryText),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ================= ITEMS =================
            _sectionCard(
              cardColor: cardColor,
              title: "Items",
              child: Column(
                children: order.items.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            "${item.name} × ${item.qty}",
                            style: TextStyle(fontSize: 16, color: primaryText),
                          ),
                        ),
                        Text(
                          "₹${(item.price * item.qty).toStringAsFixed(0)}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: primaryText,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // ================= PAYMENT =================
            _sectionCard(
              cardColor: cardColor,
              title: "Payment",
              child: _infoRow(
                "Total Amount",
                "₹${order.totalAmount}",
                secondaryText,
                bold: true,
              ),
            ),

            // ================= CANCEL ORDER =================
            if (order.status == "Placed" || order.status == "Packing") ...[
              const SizedBox(height: 16),

              Center(
                child: GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (_) => _cancelBottomSheet(context),
                    );
                  },
                  child: const Text(
                    "Cancel Order",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],

            // ================= RE-ORDER =================
            if (order.status == "Delivered") ...[
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Re-order clicked")),
                    );
                  },
                  child: const Text(
                    "Re-Order",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ================= HELPERS =================

  static Widget _sectionCard({
    required Color cardColor,
    required String title,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  static Widget _infoRow(
    String left,
    String right,
    Color secondaryText, {
    bool bold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(left, style: TextStyle(color: secondaryText)),
          Text(
            right,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              color: bold ? Colors.white : secondaryText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _cancelBottomSheet(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Cancel order?",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          const Text(
            "Cancelling now may affect delivery speed in future orders.",
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Order cancelled")),
                );
              },
              child: const Text(
                "Yes, cancel order",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Center(
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Keep order"),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _dot(bool active) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: active ? const Color(0xFF00A884) : Colors.grey.shade500,
        shape: BoxShape.circle,
      ),
    );
  }

  static Widget _line(bool isDark) {
    return Expanded(
      child: Container(
        height: 2,
        color: isDark ? Colors.grey.shade700 : Colors.grey.shade300,
        margin: const EdgeInsets.symmetric(horizontal: 6),
      ),
    );
  }
}
