import 'package:flutter/material.dart';
import '../data/cart_data.dart';

class ShopProductsPage extends StatelessWidget {
  final Map<String, dynamic> shop;

  const ShopProductsPage({super.key, required this.shop});

  // ================= PRODUCTS BY SHOP =================
  List<Map<String, dynamic>> get products {
    switch (shop["name"]) {
      case "Cafe Mocha":
        return [
          {
            "name": "Cold Coffee",
            "price": 129,
            "image": "assets/products/image1.jpg",
            "description": "Chilled creamy cold coffee",
          },
          {
            "name": "Cappuccino",
            "price": 149,
            "image": "assets/products/image2.jpg",
            "description": "Hot cappuccino with foam",
          },
          {
            "name": "Veg Sandwich",
            "price": 99,
            "image": "assets/products/image3.jpg",
            "description": "Fresh grilled veg sandwich",
          },
          {
            "name": "French Fries",
            "price": 89,
            "image": "assets/products/image4.jpg",
            "description": "Crispy golden fries",
          },
          {
            "name": "Chocolate Brownie",
            "price": 119,
            "image": "assets/products/image5.jpg",
            "description": "Soft chocolate brownie",
          },
        ];

      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(shop["name"])),

      body: Column(
        children: [
          // ================= SHOP HEADER =================
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        shop["image"],
                        width: 90,
                        height: 90,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            shop["name"],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            shop["details"],
                            style: const TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.location_on,
                                  size: 14, color: Colors.grey),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  shop["location"],
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.grey),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ================= PRODUCTS =================
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: products.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.65,
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                return _ProductCard(product: product, shop: shop);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ================= PRODUCT CARD =================

class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;
  final Map<String, dynamic> shop;

  const _ProductCard({required this.product, required this.shop});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(
              product["image"],
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product["name"],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "₹ ${product["price"]}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 32,
                    child: OutlinedButton(
                      onPressed: () {
                        cart.add({
                          ...product,
                          "shop": shop["name"],
                          "location": shop["location"],
                          "qty": 1,
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content:
                                Text("${product["name"]} added to cart"),
                          ),
                        );
                      },
                      child: const Text("ADD"),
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
