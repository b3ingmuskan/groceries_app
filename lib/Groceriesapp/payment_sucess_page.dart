import 'dart:math';
import 'package:flutter/material.dart';
import 'data/order_data.dart';
import 'models/cart_model.dart';
import 'models/order_item_model.dart';
import 'models/order_model.dart';
import 'orders_page.dart';

class PaymentSuccessPage extends StatefulWidget {
  final String paymentMethod;
  final double amount;
  final List<CartModel> cartItems;

  const PaymentSuccessPage({
    super.key,
    required this.paymentMethod,
    required this.amount,
    required this.cartItems,
  });

  @override
  State<PaymentSuccessPage> createState() => _PaymentSuccessPageState();
}

class _PaymentSuccessPageState extends State<PaymentSuccessPage>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _confettiController;

  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  final Color primaryColor = Colors.teal;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();

    /// 🔥 CREATE ORDER (ONCE)
    final orderItems = widget.cartItems
        .map(
          (item) => OrderItemModel(
            name: item.name,
            image: item.image,
            qty: item.qty,
            price: item.price,
          ),
        )
        .toList();

    orderList.add(
      OrderModel(
        orderId: DateTime.now().millisecondsSinceEpoch.toString(),
        date: DateTime.now(),
        totalAmount: widget.amount,
        status: "Packing",
        eta: "20 mins",
        items: orderItems,
      ),
    );

    widget.cartItems.clear(); // 🧹 empty cart after payment

    /// 🔥 ANIMATIONS
    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _confettiController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _scaleAnim = Tween<double>(begin: 0.3, end: 1).animate(
      CurvedAnimation(parent: _mainController, curve: Curves.elasticOut),
    );

    _fadeAnim = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _mainController, curve: Curves.easeIn));

    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _mainController, curve: Curves.easeOut));

    _mainController.forward();
    _confettiController.repeat();
  }

  @override
  void dispose() {
    _mainController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  Widget _buildConfetti() {
    return AnimatedBuilder(
      animation: _confettiController,
      builder: (context, child) {
        return Stack(
          children: List.generate(16, (index) {
            final double top =
                _confettiController.value * MediaQuery.of(context).size.height;
            final double left =
                _random.nextDouble() * MediaQuery.of(context).size.width;

            return Positioned(
              top: top - _random.nextDouble() * 200,
              left: left,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.7),
                  shape: BoxShape.circle,
                ),
              ),
            );
          }),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Stack(
        children: [
          _buildConfetti(),

          Center(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ScaleTransition(
                    scale: _scaleAnim,
                    child: Icon(
                      Icons.check_circle,
                      size: 140,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(height: 20),

                  SlideTransition(
                    position: _slideAnim,
                    child: Column(
                      children: [
                        const Text(
                          "Payment Successful",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "₹${widget.amount} via ${widget.paymentMethod}",
                          style: const TextStyle(fontSize: 18),
                        ),
                        const SizedBox(height: 40),

                        SizedBox(
                          height: 60,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const OrdersPage(),
                                ),
                                (route) => false,
                              );
                            },
                            child: const Text(
                              "View Orders",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
