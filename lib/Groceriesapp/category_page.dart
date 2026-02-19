import 'package:flutter/material.dart';
import 'product_detail.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart'; // 🔴 debugPrint ke liye

class CategoryPage extends StatefulWidget {
  final String title;
  final List<Map<String, String>> products;

  const CategoryPage({super.key, required this.title, required this.products});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  // ================= API FUNCTION =================
  Future<List<Map<String, String>>> fetchProductsFromApi() async {
    print("=== API CALL STARTED ===");

    final response = await http.get(
      Uri.parse('https://api.escuelajs.co/api/v1/products'),
    );

    print("STATUS CODE: ${response.statusCode}");

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      // 🔥 POORA DATA CONSOLE ME (NO ... CUT)
      const encoder = JsonEncoder.withIndent('  ');
      final String prettyJson = encoder.convert(data);

      debugPrint("FULL RESPONSE DATA:\n$prettyJson", wrapWidth: 1024);

      print("TOTAL PRODUCTS: ${data.length}");
      print("FIRST PRODUCT: ${data[0]}");

      // UI ke liye limited data
      return data.take(12).map<Map<String, String>>((item) {
        return {
          "title": item["title"] ?? "Product",
          "subtitle": "1 unit, Price",
          "img": "assets/images/mango2.jpg", // safe default image
          "price": "\$${item["price"]}",
        };
      }).toList();
    } else {
      print("API ERROR");
      throw Exception("API Error");
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isWeb = MediaQuery.of(context).size.width >= 900;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, size: 35, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(
          widget.title,
          style: const TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            // 🔍 SEARCH BAR (DISABLED – DEMO SAFE)
            Container(
              height: 45,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search),
                  SizedBox(width: 8),
                  Text(
                    "Search disabled (API demo)",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🧾 API PRODUCT GRID
            Expanded(
              child: FutureBuilder(
                future: fetchProductsFromApi(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return const Center(child: Text("Error loading products"));
                  }

                  final products = snapshot.data as List<Map<String, String>>;

                  return GridView.builder(
                    itemCount: products.length,
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 260,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          childAspectRatio: 0.78,
                        ),
                    itemBuilder: (context, index) {
                      final item = products[index];

                      return InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProductPage(
                                name: item["title"]!,
                                image: item["img"]!,
                                qtyText: item["subtitle"]!,
                                price: double.parse(
                                  item["price"]!.replaceAll("\$", ""),
                                ),
                              ),
                            ),
                          );
                        },
                        child: Container(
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
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    item["price"]!,
                                    style: const TextStyle(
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
                                    child: const Icon(
                                      Icons.add,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
