import 'order_item_model.dart';

class OrderModel {
  final String orderId;
  final DateTime date;
  final double totalAmount;
  String status; // Placed / Delivered / Cancelled
  String eta; // 👈 ADD THIS

  final List<OrderItemModel> items;

  OrderModel({
    required this.orderId,
    required this.date,
    required this.totalAmount,
    required this.items,
    this.status = "Placed",
    this.eta = "10–15 mins", // 👈 default ETA
  });
}
