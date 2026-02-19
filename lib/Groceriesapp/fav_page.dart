import 'package:flutter/material.dart';
import 'models/cart_model.dart';
import 'data/cart_data.dart';
import 'data/favourite_data.dart';
import 'homeg.dart';

class FavouritePage extends StatefulWidget {
  const FavouritePage({super.key});

  @override
  State<FavouritePage> createState() => _FavouritePageState();
}

class _FavouritePageState extends State<FavouritePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,

        // ✅ ADD THIS
        title: const Text("Favourite"),
      ),

      body: Column(
        children: [
          const SizedBox(height: 10),

          Container(
            height: 1,
            width: double.infinity,
            color: Colors.grey.shade300,
          ),

          // 🔹 LIST
          Expanded(
            child: favouriteItems.isEmpty
                ? const Center(
                    child: Text(
                      "No favourites yet",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: favouriteItems.length,
                    itemBuilder: (context, index) {
                      final item = favouriteItems[index];
                      return FavouriteItem(
                        image: item["image"],
                        name: item["name"],
                        qty: item["qty"],
                        price: "\$${item["price"]}",
                        onRemove: () {
                          setState(() {
                            favouriteItems.removeAt(index);
                          });

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Removed from favourites"),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),

          // ✅ ADD ALL TO CART (already working)
          Padding(
            padding: const EdgeInsets.all(16),
            child: GestureDetector(
              onTap: () {
                for (var fav in favouriteItems) {
                  final index = cartItems.indexWhere(
                    (item) => item.name == fav["name"],
                  );

                  if (index != -1) {
                    cartItems[index].qty += 1;
                  } else {
                    cartItems.add(
                      CartModel(
                        name: fav["name"],
                        image: fav["image"],
                        price: fav["price"],
                        qty: 1,
                      ),
                    );
                  }
                }

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("All favourite items added to cart"),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: Container(
                height: 70,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFF7EC8A7),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(
                  child: Text(
                    "Add All To Cart",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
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

// 🔹 UPDATED FavouriteItem (REMOVE ICON ADDED)
class FavouriteItem extends StatelessWidget {
  final String image;
  final String name;
  final String qty;
  final String price;
  final VoidCallback onRemove;

  const FavouriteItem({
    super.key,
    required this.image,
    required this.name,
    required this.qty,
    required this.price,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 14),

        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 90,
              height: 90,
              child: Image.asset(image, fit: BoxFit.contain),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    qty,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            Text(
              price,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(width: 8),

            // ❌ REMOVE ICON
            GestureDetector(
              onTap: onRemove,
              child: const Icon(Icons.close, size: 26, color: Colors.red),
            ),
          ],
        ),

        const SizedBox(height: 14),
        Divider(color: Colors.grey.shade300),
      ],
    );
  }
}
