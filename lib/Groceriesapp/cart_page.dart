import 'package:flutter/material.dart';
import 'data/cart_data.dart';
import 'payment_page.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // 🔴 TOTAL CALCULATION
  double getTotal() {
    double total = 0;
    for (var item in cartItems) {
      total += item.price * item.qty;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          "My Cart",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),

      body: Column(
        children: [
          const SizedBox(height: 10),
          Container(height: 1, color: Colors.grey.shade300),

          Expanded(
            child: cartItems.isEmpty
                ? const Center(
                    child: Text(
                      "Your cart is empty",
                      style: TextStyle(fontSize: 28),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];

                      return CartItem(
                        image: item.image,
                        name: item.name,
                        qtyText: "${item.qty} item",
                        price:
                            "\$${(item.price * item.qty).toStringAsFixed(2)}",
                        qty: item.qty,
                        onAdd: () {
                          setState(() {
                            item.qty++;
                          });
                        },
                        onRemove: () {
                          setState(() {
                            if (item.qty > 1) {
                              item.qty--;
                            } else {
                              cartItems.removeAt(index);
                            }
                          });
                        },
                        onDelete: () {
                          showRemoveDialog(context, () {
                            setState(() {
                              cartItems.removeAt(index);
                            });
                          });
                        },
                      );
                    },
                  ),
          ),

          // 🔽 CHECKOUT BUTTON (UI SAME)
          Padding(
            padding: const EdgeInsets.all(10),
            child: GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  useSafeArea: true,
                  builder: (_) => CheckoutSheet(total: getTotal()),
                );
              },
              child: Container(
                height: 77,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFF7EC8A7),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Text(
                    "Go to Checkout   \$${getTotal().toStringAsFixed(2)}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================= CART ITEM =================

class CartItem extends StatelessWidget {
  final String image;
  final String name;
  final String qtyText;
  final String price;
  final int qty;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final VoidCallback onDelete;

  const CartItem({
    super.key,
    required this.image,
    required this.name,
    required this.qtyText,
    required this.price,
    required this.qty,
    required this.onAdd,
    required this.onRemove,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 110,
              height: 110,
              child: Stack(
                children: [
                  Image.asset("assets/images/$image", fit: BoxFit.contain),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        qty.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 30),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(qtyText, style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      qtyButton(Icons.remove, onRemove),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          qty.toString(),
                          style: const TextStyle(fontSize: 20),
                        ),
                      ),
                      qtyButton(Icons.add, onAdd),
                    ],
                  ),
                ],
              ),
            ),

            Column(
              children: [
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.grey),
                  onPressed: onDelete,
                ),
                const SizedBox(height: 25),
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
        const Divider(height: 30),
      ],
    );
  }

  Widget qtyButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 55,
        height: 55,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 25),
      ),
    );
  }
}

// ================= CHECKOUT SHEET =================

class CheckoutSheet extends StatelessWidget {
  final double total;

  const CheckoutSheet({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Checkout",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),

          const SizedBox(height: 20),
          const Divider(height: 20),

          checkoutRow("Delivery", "Select Method"),
          const Divider(height: 20),

          checkoutRow("Payment", "💳"),
          const Divider(height: 20),

          checkoutRow(
            "Total Cost",
            "\$${total.toStringAsFixed(2)}",
            bold: true,
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 65,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7EC8A7),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              onPressed: () {
                if (cartItems.isEmpty) return;

                Navigator.pop(context);

                // 👉 PAYMENT PAGE (order yahan nahi banega)
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        PaymentPage(totalAmount: total, cartItems: cartItems),
                  ),
                );
              },
              child: const Text(
                "Place Order",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget checkoutRow(String left, String right, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            left,
            style: TextStyle(
              fontSize: 20,
              color: Colors.grey[700],
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Row(
            children: [
              Text(
                right,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: bold ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              const SizedBox(width: 5),
              const Icon(Icons.arrow_forward_ios, size: 22),
            ],
          ),
        ],
      ),
    );
  }
}

// ================= REMOVE CONFIRMATION =================

void showRemoveDialog(BuildContext context, VoidCallback onConfirm) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Remove item"),
      content: const Text("Do you want to remove this item from cart?"),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onConfirm();
          },
          child: const Text("Remove", style: TextStyle(color: Colors.red)),
        ),
      ],
    ),
  );
}
