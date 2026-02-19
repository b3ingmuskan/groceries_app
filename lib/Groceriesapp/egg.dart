import 'package:flutter/material.dart';

class EggPage extends StatefulWidget {
  const EggPage({super.key});

  @override
  State<EggPage> createState() => _EggPageState();
}

class _EggPageState extends State<EggPage> {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> allProducts = [
    {
      "title": "Egg Chicken Red",
      "subtitle": "4pcs, Price",
      "img": "assets/images/red_eggs.png",
      "price": "\$1.99",
    },
    {
      "title": "Egg Chicken White",
      "subtitle": "180g, Price",
      "img": "assets/images/white_eggs.png",
      "price": "\$1.50",
    },
    {
      "title": "Egg Pasta",
      "subtitle": "30gm, Price",
      "img": "assets/images/pasta.png",
      "price": "\$15.99",
    },
    {
      "title": "Egg Noodles",
      "subtitle": "2L, Price",
      "img": "assets/images/noodles.png",
      "price": "\$15.99",
    },
    {
      "title": "Mayonnais EggLess",
      "subtitle": "2L, Price",
      "img": "assets/images/Megg.png",
      "price": "\$15.99",
    },
    {
      "title": "Egg Noodles",
      "subtitle": "2L, Price",
      "img": "assets/images/Eegg.png",
      "price": "\$15.99",
    },
  ];

  late List<Map<String, String>> filteredProducts;

  @override
  void initState() {
    super.initState();
    filteredProducts = allProducts;
  }

  void searchProduct(String value) {
    setState(() {
      filteredProducts = allProducts
          .where(
            (item) =>
                item["title"]!.toLowerCase().contains(value.toLowerCase()),
          )
          .toList();
    });
  }

  void clearSearch() {
    searchController.clear();
    setState(() {
      filteredProducts = allProducts;
    });
  }

  // ✅ FULL-SCREEN FILTER PAGE OPEN
  void openFilterSheet() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FilterPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isWeb = width >= 900;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: _searchBar(),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: GestureDetector(
              onTap: openFilterSheet,
              child: Image.asset(
                "assets/images/Gfilter.png",
                height: 22,
                width: 22,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: filteredProducts.length,
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 260,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.80,
          ),
          itemBuilder: (context, index) {
            final item = filteredProducts[index];
            return productCard(
              item["title"]!,
              item["subtitle"]!,
              item["img"]!,
              item["price"]!,
              isWeb,
            );
          },
        ),
      ),
    );
  }

  Widget _searchBar() {
    return Container(
      height: 45,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 6),
          Expanded(
            child: TextField(
              controller: searchController,
              onChanged: searchProduct,
              decoration: const InputDecoration(
                hintText: "Egg",
                border: InputBorder.none,
              ),
            ),
          ),
          GestureDetector(
            onTap: clearSearch,
            child: const Icon(Icons.close, size: 22),
          ),
        ],
      ),
    );
  }

  Widget productCard(
    String title,
    String subtitle,
    String img,
    String price,
    bool isWeb,
  ) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Image.asset(
                img,
                height: isWeb ? 110 : 120,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: isWeb ? 16 : 18,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: isWeb ? 14 : 15,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                price,
                style: TextStyle(
                  fontSize: isWeb ? 16 : 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                height: isWeb ? 28 : 32,
                width: isWeb ? 28 : 32,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ================= FILTER PAGE =================

class FilterPage extends StatefulWidget {
  const FilterPage({super.key});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  bool eggs = true;
  bool noodles = false;
  bool chips = false;
  bool fastFood = false;

  bool individual = false;
  bool cocola = true;
  bool ifod = false;
  bool kazi = false;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final bool isLarge = width >= 600;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          "Filters",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(isLarge ? 28 : 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Categories",
                style: TextStyle(
                  fontSize: isLarge ? 28 : 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              checkbox("Eggs", eggs, (v) => setState(() => eggs = v), isLarge),
              checkbox(
                "Noodles & Pasta",
                noodles,
                (v) => setState(() => noodles = v),
                isLarge,
              ),
              checkbox(
                "Chips & Crisps",
                chips,
                (v) => setState(() => chips = v),
                isLarge,
              ),
              checkbox(
                "Fast Food",
                fastFood,
                (v) => setState(() => fastFood = v),
                isLarge,
              ),

              SizedBox(height: isLarge ? 25 : 15),

              Text(
                "Brand",
                style: TextStyle(
                  fontSize: isLarge ? 28 : 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              checkbox(
                "Individual Collection",
                individual,
                (v) => setState(() => individual = v),
                isLarge,
              ),
              checkbox(
                "Cocola",
                cocola,
                (v) => setState(() => cocola = v),
                isLarge,
              ),
              checkbox("Ifad", ifod, (v) => setState(() => ifod = v), isLarge),
              checkbox(
                "Kazi Farmas",
                kazi,
                (v) => setState(() => kazi = v),
                isLarge,
              ),

              SizedBox(height: isLarge ? 60 : 160),

              SizedBox(
                width: double.infinity,
                height: isLarge ? 60 : 70,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    "Apply Filter",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isLarge ? 20 : 22,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget checkbox(
    String title,
    bool value,
    Function(bool) onChanged,
    bool isLarge,
  ) {
    return CheckboxListTile(
      value: value,
      onChanged: (v) => onChanged(v!),
      title: Text(title, style: TextStyle(fontSize: isLarge ? 22 : 20)),
      controlAffinity: ListTileControlAffinity.leading,
      activeColor: Colors.green,
      contentPadding: EdgeInsets.zero,
    );
  }
}
