import 'package:flutter/material.dart';
import 'category_page.dart';
import 'category_data.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final TextEditingController searchController = TextEditingController();

  bool isSearching = false;
  List<Map<String, String>> searchedProducts = [];

  void searchFromExplore(String value) {
    value = value.toLowerCase();
    List<Map<String, String>> results = [];

    if (value.isEmpty) {
      setState(() {
        isSearching = false;
        searchedProducts.clear();
      });
      return;
    }

    if (value.contains("fruit")) results.addAll(fruitsProducts);
    if (value.contains("vegetable")) results.addAll(fruitsProducts);

    if (value.contains("oil") || value.contains("ghee")) {
      results.addAll(oilProducts);
    }

    if (value.contains("egg")) results.addAll(eggProducts);

    if (value.contains("drink") || value.contains("beverage")) {
      results.addAll(beverageProducts);
    }

    if (value.contains("snack") || value.contains("bakery")) {
      results.addAll(snacksProducts);
    }

    if (value.contains("meat") || value.contains("fish")) {
      results.addAll(meatFishProducts);
    }

    if (value.contains("dairy")) {
      results.addAll(dairyProducts);
    }

    setState(() {
      searchedProducts = results;
      isSearching = true;
    });
  }

  void clearSearch() {
    searchController.clear();
    setState(() {
      isSearching = false;
      searchedProducts.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    int crossAxisCount = width >= 1000
        ? 4
        : width >= 600
        ? 3
        : 2;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          "Find Products",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width >= 1000 ? 80 : 20),
        child: Column(
          children: [
            // 🔍 SEARCH BAR
            Container(
              height: 45,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search),
                  const SizedBox(width: 6),
                  Expanded(
                    child: TextField(
                      controller: searchController,
                      onChanged: searchFromExplore,
                      decoration: const InputDecoration(
                        hintText: "Search fruits, eggs, drinks...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: clearSearch,
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 🔁 SWITCH UI
            Expanded(
              child: isSearching
                  // ================= PRODUCT RESULT GRID =================
                  ? GridView.builder(
                      itemCount: searchedProducts.length,
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 260,
                            mainAxisSpacing: 15,
                            crossAxisSpacing: 15,
                            childAspectRatio: 0.78,
                          ),
                      itemBuilder: (context, index) {
                        final item = searchedProducts[index];
                        return Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Center(
                                  child: Image.asset(
                                    item["img"]!,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                              Text(
                                item["title"]!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                item["subtitle"]!,
                                style: TextStyle(color: Colors.grey.shade600),
                              ),
                              Text(
                                item["price"]!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    )
                  // ================= ORIGINAL CATEGORY GRID (ALL 6 BOXES) =================
                  : GridView.count(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      children: [
                        _categoryCard(
                          context,
                          "assets/images/veg.png",
                          "Fresh Fruits\n& Vegetable",
                          Colors.green,
                          fruitsProducts,
                          "Fruits & Vegetables",
                        ),
                        _categoryCard(
                          context,
                          "assets/images/ghee.png",
                          "Cooking Oil\n& Ghee",
                          Colors.red,
                          oilProducts,
                          "Cooking Oil & Ghee",
                        ),
                        _categoryCard(
                          context,
                          "assets/images/fish.png",
                          "Meat & Fish",
                          Colors.blue,
                          meatFishProducts,
                          "Meat & Fish",
                        ),
                        _categoryCard(
                          context,
                          "assets/images/snacks.png",
                          "Bakery & Snacks",
                          Colors.orange,
                          snacksProducts,
                          "Bakery & Snacks",
                        ),
                        _categoryCard(
                          context,
                          "assets/images/milk.png",
                          "Dairy & Eggs",
                          Colors.purple,
                          eggProducts,
                          "Dairy & Eggs",
                        ),
                        _categoryCard(
                          context,
                          "assets/images/drink.png",
                          "Beverages",
                          Colors.amber,
                          beverageProducts,
                          "Beverages",
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _categoryCard(
    BuildContext context,
    String img,
    String title,
    Color color,
    List<Map<String, String>> products,
    String pageTitle,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CategoryPage(title: pageTitle, products: products),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color, width: 1.3),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(img, height: 90),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
