import 'package:flutter/material.dart';
import 'models/cart_model.dart';
import 'data/cart_data.dart';
import 'data/favourite_data.dart';

class ProductPage extends StatefulWidget {
  final String name;
  final String image;
  final String qtyText;
  final double price;

  // 🔥 EXTRA DATA (WITH DEFAULT VALUES)
  final String description;
  final String nutrition;
  final String brand;
  final String shelfLife;
  final String country;
  final double ratingValue;

  const ProductPage({
    super.key,
    required this.name,
    required this.image,
    required this.qtyText,
    required this.price,

    // ✅ DEFAULTS (OPTION 1)
    this.description = "Fresh and high quality product selected for daily use.",
    this.nutrition = "Energy 60kcal, Protein 2g, Fat 0g",
    this.brand = "Local Brand",
    this.shelfLife = "5 Days",
    this.country = "India",
    this.ratingValue = 4,
  });

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  int qty = 1;
  bool isFavourite = false;
  int rating = 1;

  @override
  void initState() {
    super.initState();
    rating = widget.ratingValue.round();
    isFavourite = favouriteItems.any((item) => item["name"] == widget.name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // 🔙 BACK
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back_ios, size: 28),
              ),

              const SizedBox(height: 20),

              // 🖼 PRODUCT IMAGE
              Center(
                child: Image.asset(
                  widget.image,
                  height: 280,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 20),

              // TITLE + FAV
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.name,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          widget.qtyText,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isFavourite) {
                          favouriteItems.removeWhere(
                            (item) => item["name"] == widget.name,
                          );
                          isFavourite = false;
                        } else {
                          favouriteItems.add({
                            "name": widget.name,
                            "image": widget.image,
                            "qty": widget.qtyText,
                            "price": widget.price,
                          });
                          isFavourite = true;
                        }
                      });
                    },
                    child: Icon(
                      isFavourite ? Icons.favorite : Icons.favorite_border,
                      size: 32,
                      color: isFavourite ? Colors.red : Colors.black,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // QTY + PRICE
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      _qtyButton(Icons.remove, () {
                        if (qty > 1) setState(() => qty--);
                      }),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Text(
                          "$qty",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      _qtyButton(Icons.add, () {
                        setState(() => qty++);
                      }),
                    ],
                  ),

                  Text(
                    "\$${(widget.price * qty).toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // ⭐ RATING
              Row(
                children: List.generate(5, (index) {
                  return GestureDetector(
                    onTap: () => setState(() => rating = index + 1),
                    child: Icon(
                      Icons.star,
                      color: index < rating ? Colors.orange : Colors.grey,
                      size: 26,
                    ),
                  );
                }),
              ),

              const SizedBox(height: 25),

              // 🧾 DETAILS
              _section("Product Details", widget.description),
              _section("Nutrition", widget.nutrition),

              _infoRow("Brand", widget.brand),
              _infoRow("Shelf Life", widget.shelfLife),
              _infoRow("Country of Origin", widget.country),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),

      // 🛒 ADD TO CART
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: SizedBox(
          height: 65,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF7EC8A7),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            onPressed: () {
              final index = cartItems.indexWhere((e) => e.name == widget.name);

              if (index != -1) {
                cartItems[index].qty += qty;
              } else {
                cartItems.add(
                  CartModel(
                    name: widget.name,
                    image: widget.image.split('/').last,
                    price: widget.price,
                    qty: qty,
                  ),
                );
              }

              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text("Added to cart")));
            },
            child: const Text(
              "Add To Basket",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }

  // ================= SMALL WIDGETS =================

  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 36,
        width: 36,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade400),
        ),
        child: Icon(icon),
      ),
    );
  }

  Widget _section(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(fontSize: 16, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Text("$label: ", style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(
            child: Text(value, style: const TextStyle(color: Colors.grey)),
          ),
        ],
      ),
    );
  }
}
