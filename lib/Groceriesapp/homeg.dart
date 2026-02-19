import 'package:flutter/material.dart';
import 'package:demo/Groceriesapp/explore.dart';
import 'package:demo/Groceriesapp/product_detail.dart';
import 'package:demo/Groceriesapp/cart_page.dart';
import 'package:demo/Groceriesapp/fav_page.dart';
import 'package:demo/Groceriesapp/account_page.dart';
import 'package:demo/Groceriesapp/data/cart_data.dart';
import 'package:demo/Groceriesapp/models/cart_model.dart';
import 'package:demo/Groceriesapp/services/token_service.dart';
import 'package:demo/Groceriesapp/log.dart';

//////////////////////////////////////////////////////////////
// HOME PAGE WITH BOTTOM NAV

class HomePage extends StatefulWidget {
  final String? loginMessage; // ⭐ ADD

  const HomePage({super.key, this.loginMessage});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();

    if (widget.loginMessage != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.loginMessage!),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 3),
          ),
        );
      });
    }
  }

  final List<Widget> pages = [
    HomeContent(),
    ExplorePage(),
    CartPage(),
    FavouritePage(),
    AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.store), label: "Shop"),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: "Explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favourite",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Account"),
        ],
      ),
      body: pages[currentIndex],
    );
  }
}

//////////////////////////////////////////////////////////////
// HOME CONTENT

class HomeContent extends StatelessWidget {
  HomeContent({super.key});

  // 🔹 DATA LISTS (same products as Home)

  final List<Map<String, String>> exclusiveOffer = [
    {
      "img": "bananaimageg.jpeg",
      "name": "Bananas",
      "qty": "7pcs",
      "price": "\$4.99",
      "category": "Exclusive",
    },
    {
      "img": "ag.png",
      "name": "Red Apple",
      "qty": "1kg",
      "price": "\$4.99",
      "category": "Exclusive",
    },
    {
      "img": "berries.jpg",
      "name": "Strawberries",
      "qty": "1kg",
      "price": "\$3.99",
      "category": "Exclusive",
    },
    {
      "img": "blackgrapes.jpg",
      "name": "Grapes",
      "qty": "500g",
      "price": "\$2.49",
      "category": "Exclusive",
    },
    {
      "img": "mango2.jpg",
      "name": "Mango",
      "qty": "1kg",
      "price": "\$5.99",
      "category": "Exclusive",
    },
    {
      "img": "chiku.jpg",
      "name": "Naseberry",
      "qty": "7pcs",
      "price": "\$4.99",
      "category": "Exclusive",
    },
  ];

  final List<Map<String, String>> bestSelling = [
    {
      "img": "cg.png",
      "name": "Capsicum",
      "qty": "1kg",
      "price": "\$4.99",
      "category": "bestSelling",
    },
    {
      "img": "gimage.png",
      "name": "Fresh Ginger",
      "qty": "500g",
      "price": "\$4.99",
      "category": "bestSelling",
    },
    {
      "img": "lasun.jpg",
      "name": "Garlic",
      "qty": "1kg",
      "price": "\$6.99",
      "category": "bestSelling",
    },
    {
      "img": "onion2.jpg",
      "name": "Onion",
      "qty": "1kg",
      "price": "\$5.49",
      "category": "bestSelling",
    },
    {
      "img": "brocilli2.jpg",
      "name": "Broccoli",
      "qty": "1kg",
      "price": "\$4.29",
      "category": "bestSelling",
    },
    {
      "img": "carrot.jpg",
      "name": "Carrot",
      "qty": "1kg",
      "price": "\$4.29",
      "category": "bestSelling",
    },
  ];

  final List<Map<String, String>> groceries = [
    {"img": "groceryp.png", "name": "Pulses", "qty": "1kg", "price": "\$3.99"},
    {"img": "rg.jpeg", "name": "Rice", "qty": "5kg", "price": "\$9.99"},
    {"img": "wheat2.jpg", "name": "wheat", "qty": "5kg", "price": "\$9.99"},
    {"img": "suji2.jpg", "name": "Suji", "qty": "5kg", "price": "\$9.99"},
    {"img": "flour2.jpg", "name": "Flour", "qty": "5kg", "price": "\$9.99"},
    {"img": "corn2.jpg", "name": "Corn", "qty": "5kg", "price": "\$9.99"},
  ];

  final List<Map<String, String>> NonVeg = [
    {
      "img": "chi.png",
      "name": " Bone",
      "qty": "1kg",
      "price": "\$4.99",
      "category": "NonVeg",
    },
    {
      "img": "chicken.png",
      "name": "Broiler Chicken",
      "qty": "1kg",
      "price": "\$4.99",
      "category": "NonVeg",
    },
    {
      "img": "fish.jpg",
      "name": "Fresh Fish",
      "qty": "1kg",
      "price": "\$5.49",
      "category": "NonVeg",
    },
    {
      "img": "Eggs2.jpg",
      "name": "Fresh Eggs",
      "qty": "1kg",
      "price": "\$4.79",
      "category": "NonVeg",
    },
    {
      "img": "roast.jpg",
      "name": "Roast Chicken",
      "qty": "1kg",
      "price": "\$6.29",
      "category": "NonVeg",
    },
    {
      "img": "roastfish2.jpg",
      "name": "Roast Fish",
      "qty": "1kg",
      "price": "\$6.29",
      "category": "NonVeg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // 🔒 FIXED TOP
          SliverAppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            pinned: true,
            expandedHeight: 360,
            collapsedHeight: 360,
            flexibleSpace: Padding(
              padding: const EdgeInsets.fromLTRB(16, 45, 16, 16),
              child: Column(
                children: [
                  Image.asset("assets/images/carrotg.png", height: 45),
                  const SizedBox(height: 6),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.location_on, size: 18),
                      SizedBox(width: 4),
                      Text(
                        "Dhaka, Banassre",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(
                    height: 48,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.search),
                        SizedBox(width: 8),
                        Text("Search Store"),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  const AutoBanner(),
                ],
              ),
            ),
          ),

          // ⬇️ BODY
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //api use in home page
                  sectionTitle(context, "Exclusive Offer", exclusiveOffer),
                  const SizedBox(height: 10),
                  horizontalScroll(
                    exclusiveOffer.map((e) {
                      return productCard(
                        context,
                        e["img"]!,
                        e["name"]!,
                        e["qty"]!,
                        e["price"]!,
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 30),

                  sectionTitle(context, "Best Selling", bestSelling),
                  const SizedBox(height: 15),
                  horizontalScroll(
                    bestSelling.map((e) {
                      return productCard(
                        context,
                        e["img"]!,
                        e["name"]!,
                        e["qty"]!,
                        e["price"]!,
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 30),

                  /// 🟢 GROCERIES (PRODUCT STYLE + COLOR)
                  sectionTitle(context, "Groceries", groceries),
                  const SizedBox(height: 15),
                  horizontalScroll(
                    groceries.map((e) {
                      return productCard(
                        context,
                        e["img"]!,
                        e["name"]!,
                        e["qty"]!,
                        e["price"]!,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 30),

                  sectionTitle(context, "NonVeg", NonVeg),
                  const SizedBox(height: 15),
                  horizontalScroll(
                    NonVeg.map((e) {
                      return productCard(
                        context,
                        e["img"]!,
                        e["name"]!,
                        e["qty"]!,
                        e["price"]!,
                      );
                    }).toList(),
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

//////////////////////////////////////////////////////////////
// SEE ALL PAGE (SAME CONTAINERS)

class SeeAllPage extends StatelessWidget {
  final String title;
  final List<Map<String, String>> products;

  const SeeAllPage({super.key, required this.title, required this.products});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.72,
        ),
        itemBuilder: (context, index) {
          final item = products[index];
          return productCard(
            context,
            item["img"]!,
            item["name"]!,
            item["qty"]!,
            item["price"]!,
          );
        },
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
// AUTO BANNER

class AutoBanner extends StatefulWidget {
  const AutoBanner({super.key});

  @override
  State<AutoBanner> createState() => _AutoBannerState();
}

class _AutoBannerState extends State<AutoBanner> {
  final PageController _controller = PageController();
  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), slide);
  }

  void slide() {
    if (!mounted) return;
    currentPage = (currentPage + 1) % 3;
    _controller.animateToPage(
      currentPage,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
    Future.delayed(const Duration(seconds: 3), slide);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: PageView.builder(
        controller: _controller,
        itemCount: 3,
        itemBuilder: (_, i) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            image: const DecorationImage(
              image: AssetImage("assets/images/bannerg.png"),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
// COMMON WIDGETS

Widget sectionTitle(
  BuildContext context,
  String title,
  List<Map<String, String>> products,
) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
      ),
      GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SeeAllPage(title: title, products: products),
            ),
          );
        },
        child: const Text(
          "See all",
          style: TextStyle(fontSize: 18, color: Colors.green),
        ),
      ),
    ],
  );
}

Widget horizontalScroll(List<Widget> children) {
  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      children: children
          .map(
            (e) => Padding(padding: const EdgeInsets.only(right: 15), child: e),
          )
          .toList(),
    ),
  );
}

/*Widget productCard(
  BuildContext context,
  String img,
  String name,
  String qty,
  String price,
) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProductPage(
            name: name,
            image: "assets/images/$img",
            qtyText: qty,
            price: double.parse(price.replaceAll("\$", "")),
          ),
        ),
      );
    },
    child: Container(
      width: 175,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Image.asset("assets/images/$img", height: 90)),
          const SizedBox(height: 10),
          Text(
            name,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(qty, style: TextStyle(color: Colors.grey.shade600)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(price, style: const TextStyle(fontWeight: FontWeight.bold)),
              Container(
                height: 38,
                width: 38,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.add, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}*/

Widget productCard(
  BuildContext context,
  String img,
  String name,
  String qty,
  String price,
) {
  return StatefulBuilder(
    builder: (context, setState) {
      bool isAdded = cartItems.any((item) => item.name == name);

      return Container(
        width: 175,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🖼 IMAGE → PRODUCT DETAIL PAGE
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductPage(
                      name: name,
                      image: "assets/images/$img",
                      qtyText: qty,
                      price: double.parse(price.replaceAll("\$", "")),
                    ),
                  ),
                );
              },
              child: Center(
                child: Image.asset("assets/images/$img", height: 90),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            Text(qty, style: TextStyle(color: Colors.grey.shade600)),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  price,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                /// ➕ / ✔ ADD–REMOVE CART BUTTON
                GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isAdded) {
                        cartItems.removeWhere((item) => item.name == name);
                      } else {
                        cartItems.add(
                          CartModel(
                            name: name,
                            image: img,
                            price: double.parse(price.replaceAll("\$", "")),
                            qty: 1,
                          ),
                        );
                      }
                    });
                  },
                  child: Container(
                    height: 38,
                    width: 38,
                    decoration: BoxDecoration(
                      color: Colors.green, // 🟢 always green
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      isAdded ? Icons.check : Icons.add, // ✔ ↔ ➕
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
