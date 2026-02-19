import 'package:flutter/material.dart';

class BeveragesPage extends StatelessWidget {
  const BeveragesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Colors.black, size: 35),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        centerTitle: true,
        title: const Text(
          "Beverages",
          style: TextStyle(
            color: Colors.black,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: GestureDetector(
              onTap: () {},
              child: Image.asset(
                "assets/images/Gfilter.png",
                height: 45,
                width: 45,
              ),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: GridView.builder(
          itemCount: products.length,

          // ✅ RESPONSIVE GRID
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: screenWidth < 600
                ? 200 // 📱 mobile
                : 260, // 💻 chrome / tablet
            mainAxisSpacing: 15,
            crossAxisSpacing: 15,
            childAspectRatio: 0.75,
          ),

          itemBuilder: (context, index) {
            return buildProductCard(
              context,
              products[index]["img"],
              products[index]["name"],
              products[index]["qty"],
              products[index]["price"],
            );
          },
        ),
      ),
    );
  }

  // PRODUCT CARD
  Widget buildProductCard(
    BuildContext context,
    String img,
    String name,
    String qty,
    String price,
  ) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                img,
                height: screenWidth < 600 ? 90 : 120, //
              ),
            ),

            const SizedBox(height: 25),

            Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),

            const SizedBox(height: 5),

            Text(qty, style: TextStyle(color: Colors.grey.shade600)),

            const SizedBox(height: 18),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Container(
                  height: 35,
                  width: 35,
                  decoration: BoxDecoration(
                    color: Colors.green.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// PRODUCT DATA LIST
List<Map<String, dynamic>> products = [
  {
    "img": "assets/images/coke.png",
    "name": "Diet Coke",
    "qty": "355ml, Price",
    "price": "\$1.99",
  },
  {
    "img": "assets/images/sprite.png",
    "name": "Sprite Can",
    "qty": "325ml, Price",
    "price": "\$1.50",
  },
  {
    "img": "assets/images/grape.png",
    "name": "Apple & Grape Juice",
    "qty": "2L, Price",
    "price": "\$15.99",
  },
  {
    "img": "assets/images/orange.png",
    "name": "Orange Juice",
    "qty": "2L, Price",
    "price": "\$15.99",
  },
  {
    "img": "assets/images/cola.png",
    "name": "Coca Cola Can",
    "qty": "355ml, Price",
    "price": "\$4.99",
  },
  {
    "img": "assets/images/pepsi.png",
    "name": "Pepsi Can",
    "qty": "355ml, Price",
    "price": "\$4.99",
  },
];
