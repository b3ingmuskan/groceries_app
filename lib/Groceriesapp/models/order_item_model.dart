class OrderItemModel {
  final String name;
  final String image; // ✅ ADD THIS

  final int qty;
  final double price;

  OrderItemModel({
    required this.name,
    required this.image, // ✅ ADD THIS
    required this.qty,
    required this.price,
  });
}
