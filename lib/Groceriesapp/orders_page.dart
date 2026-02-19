import 'package:flutter/material.dart';
import 'data/order_data.dart';
import 'order_detail_page.dart';
import 'empty_state.dart';
import 'homeg.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bgColor = isDark ? const Color(0xFF121212) : const Color(0xFFF7F7F7);
    final cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;
    final primaryText = isDark ? Colors.white : Colors.black;
    final secondaryText = isDark ? Colors.grey[400] : Colors.grey[700];

    return WillPopScope(
      onWillPop: () async {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
          (route) => false,
        );
        return false;
      },

      child: Scaffold(
        backgroundColor: bgColor,

        appBar: AppBar(
          backgroundColor: bgColor,
          elevation: 0,
          title: Text(
            "My Orders",
            style: TextStyle(fontWeight: FontWeight.bold, color: primaryText),
          ),
          iconTheme: IconThemeData(color: primaryText),
        ),

        body: orderList.isEmpty
            ? const EmptyState(
                icon: Icons.shopping_bag_outlined,
                message: "No grocery orders yet",
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: orderList.length,
                itemBuilder: (context, index) {
                  final order = orderList[index];

                  // 🔹 STATUS FLAGS
                  final bool placed = true;
                  final bool packing =
                      order.status == "Packing" ||
                      order.status == "On the way" ||
                      order.status == "Delivered";
                  final bool delivered = order.status == "Delivered";

                  // 🔹 STATUS TEXT
                  String statusTitle;
                  if (order.status == "Packing") {
                    statusTitle = "Order is being packed";
                  } else if (order.status == "On the way") {
                    statusTitle = "Rider is on the way";
                  } else if (order.status == "Delivered") {
                    statusTitle = "Delivered";
                  } else {
                    statusTitle = "Order placed";
                  }

                  return GestureDetector(
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => OrderDetailPage(order: order),
                        ),
                      );
                      setState(() {});
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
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
                          // STATUS + BADGE
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                statusTitle,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: delivered
                                      ? Colors.green
                                      : const Color(0xFF00A884),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: delivered
                                      ? Colors.green.withOpacity(0.15)
                                      : const Color(
                                          0xFF00A884,
                                        ).withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  delivered ? "DELIVERED" : "IN PROGRESS",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: delivered
                                        ? Colors.green
                                        : const Color(0xFF00A884),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          Text(
                            "Order ID • ${order.orderId}",
                            style: TextStyle(
                              fontSize: 13,
                              color: secondaryText,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "₹${order.totalAmount}",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: primaryText,
                                ),
                              ),
                              Text(
                                delivered
                                    ? "Delivered"
                                    : "Arriving in ${order.eta}",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: secondaryText,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // TRACKER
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
                                style: TextStyle(
                                  fontSize: 12,
                                  color: secondaryText,
                                ),
                              ),
                              Text(
                                "Packing",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: secondaryText,
                                ),
                              ),
                              Text(
                                "Delivered",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: secondaryText,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text(
                                "View items & details",
                                style: TextStyle(
                                  color: Color(0xFF00A884),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Icon(Icons.arrow_forward_ios, size: 16),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }

  Widget _dot(bool active) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: active ? const Color(0xFF00A884) : Colors.grey.shade500,
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _line(bool isDark) {
    return Expanded(
      child: Container(
        height: 2,
        color: isDark ? Colors.grey.shade700 : Colors.grey.shade300,
        margin: const EdgeInsets.symmetric(horizontal: 6),
      ),
    );
  }
}
