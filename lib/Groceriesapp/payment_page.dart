import 'package:flutter/material.dart';
import 'models/cart_model.dart';
import 'payment_sucess_page.dart';

class PaymentPage extends StatefulWidget {
  final double totalAmount;
  final List<CartModel> cartItems;

  const PaymentPage({
    super.key,
    required this.totalAmount,
    required this.cartItems,
  });

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  int selectedIndex = -1;
  bool isUpiExpanded = false;

  final Color primaryColor = Colors.teal;

  final List<Map<String, dynamic>> upiApps = [
    {"title": "Google Pay", "image": "assets/images/googlepay2.png"},
    {"title": "PhonePe", "image": "assets/images/phonepay.png"},
    {"title": "Paytm", "image": "assets/images/paytym2.png"},
  ];

  // global options index
  // 0-2 → UPI apps
  // 3 → Card
  // 4 → COD

  String selectedPayment = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text("Payment Method"), elevation: 0),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(14),
              children: [
                /// ================= UPI =================
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isUpiExpanded = !isUpiExpanded;
                    });
                  },
                  child: _mainTile(
                    title: "UPI",
                    icon: Icons.qr_code_2,
                    expanded: isUpiExpanded,
                  ),
                ),

                if (isUpiExpanded)
                  Column(
                    children: List.generate(upiApps.length, (index) {
                      final app = upiApps[index];
                      final isSelected = selectedIndex == index;

                      return _radioTile(
                        image: app["image"],
                        title: app["title"],
                        value: index,
                        isSelected: isSelected,
                        onChanged: () {
                          setState(() {
                            selectedIndex = index;
                            selectedPayment = app["title"];
                          });
                        },
                      );
                    }),
                  ),

                const SizedBox(height: 14),

                /// ================= CARD =================
                _radioTile(
                  icon: Icons.credit_card,
                  title: "Debit / Credit Card",
                  value: 3,
                  isSelected: selectedIndex == 3,
                  onChanged: () {
                    setState(() {
                      selectedIndex = 3;
                      selectedPayment = "Debit / Credit Card";
                      isUpiExpanded = false;
                    });
                  },
                ),

                const SizedBox(height: 14),

                /// ================= COD =================
                _radioTile(
                  icon: Icons.payments,
                  title: "Cash on Delivery",
                  value: 4,
                  isSelected: selectedIndex == 4,
                  onChanged: () {
                    setState(() {
                      selectedIndex = 4;
                      selectedPayment = "Cash on Delivery";
                      isUpiExpanded = false;
                    });
                  },
                ),
              ],
            ),
          ),

          /// ================= PAY BUTTON =================
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 65,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: selectedIndex == -1
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PaymentSuccessPage(
                              paymentMethod: selectedPayment,
                              amount: widget.totalAmount,
                              cartItems: widget.cartItems,
                            ),
                          ),
                        );
                      },
                child: Text(
                  "Pay ₹${widget.totalAmount}",
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ================= WIDGETS =================

  Widget _mainTile({
    required String title,
    required IconData icon,
    required bool expanded,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: primaryColor, width: 1.4),
      ),
      child: Row(
        children: [
          Icon(icon, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          Icon(expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down),
        ],
      ),
    );
  }

  Widget _radioTile({
    String? image,
    IconData? icon,
    required String title,
    required int value,
    required bool isSelected,
    required VoidCallback onChanged,
  }) {
    return GestureDetector(
      onTap: onChanged,
      child: Container(
        margin: const EdgeInsets.only(left: 8, top: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: BoxDecoration(
          color: isSelected ? Colors.teal.shade50 : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? primaryColor : Colors.grey.shade300,
            width: 1.3,
          ),
        ),
        child: Row(
          children: [
            if (image != null) Image.asset(image, width: 40, height: 40),
            if (icon != null) Icon(icon, size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Radio<int>(
              value: value,
              groupValue: selectedIndex,
              activeColor: primaryColor,
              onChanged: (_) => onChanged(),
            ),
          ],
        ),
      ),
    );
  }
}
