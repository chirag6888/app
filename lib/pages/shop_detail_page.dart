import 'package:flutter/material.dart';
import '../data/cart_data.dart';
import '../data/wishlist_data.dart';
import '../pages/product_detail_page.dart';
import '../widgets/app_bottom_navigation.dart';

class ShopDetailPage extends StatelessWidget {
  final Map<String, dynamic> shop;

  const ShopDetailPage({super.key, required this.shop});

  // ================= PRODUCTS BY SHOP =================
  List<Map<String, dynamic>> get products {
    switch (shop["name"]) {

      case "Sri Lakshmi Stores":
        return [
          {
            "name": "Rice (5kg)",
            "price": 549,
            "image": "assets/products/image1.jpg",
            "quantity": "5 kg",
            "description": "High quality basmati rice.",
          },
          {
            "name": "Cooking Oil",
            "price": 299,
            "image": "assets/products/image2.jpg",
            "quantity": "1 L",
            "description": "Pure vegetable cooking oil.",
          },
          {
            "name": "Wheat Flour",
            "price": 199,
            "image": "assets/products/image3.jpg",
            "quantity": "2 kg",
            "description": "Fresh chakki atta.",
          },
          {
            "name": "Sugar",
            "price": 119,
            "image": "assets/products/image4.jpg",
            "quantity": "2 kg",
            "description": "Fine quality sugar.",
          },
          {
            "name": "Salt",
            "price": 39,
            "image": "assets/products/image5.jpg",
            "quantity": "1 kg",
            "description": "Iodized table salt.",
          },
          {
            "name": "Tea Powder",
            "price": 189,
            "image": "assets/products/image6.jpg",
            "quantity": "250 g",
            "description": "Strong and aromatic tea powder.",
          },
        ];

      case "Apollo Pharmacy":
        return [
          {
            "name": "Paracetamol Tablets",
            "price": 45,
            "image": "assets/products/image1.jpg",
            "quantity": "10 tablets",
            "description": "Pain and fever relief medicine.",
          },
          {
            "name": "Vitamin C Tablets",
            "price": 120,
            "image": "assets/products/image2.jpg",
            "quantity": "20 tablets",
            "description": "Boosts immunity.",
          },
          {
            "name": "Digital Thermometer",
            "price": 299,
            "image": "assets/products/image3.jpg",
            "quantity": "1 unit",
            "description": "Accurate digital thermometer.",
          },
          {
            "name": "Hand Sanitizer",
            "price": 99,
            "image": "assets/products/image4.jpg",
            "quantity": "200 ml",
            "description": "Kills 99.9% germs.",
          },
          {
            "name": "First Aid Kit",
            "price": 399,
            "image": "assets/products/image5.jpg",
            "quantity": "1 kit",
            "description": "Essential medical kit.",
          },
          {
            "name": "Face Mask Pack",
            "price": 149,
            "image": "assets/products/image6.jpg",
            "quantity": "10 pcs",
            "description": "Disposable face masks.",
          },
        ];

      case "Fresh Mart":
        return [
          {
            "name": "Vegetable Combo",
            "price": 199,
            "image": "assets/products/image3.jpg",
            "quantity": "1 pack",
            "description": "Fresh daily vegetables.",
          },
          {
            "name": "Fruits Basket",
            "price": 249,
            "image": "assets/products/image4.jpg",
            "quantity": "1 basket",
            "description": "Seasonal fruits.",
          },
          {
            "name": "Tomatoes",
            "price": 59,
            "image": "assets/products/image5.jpg",
            "quantity": "1 kg",
            "description": "Fresh tomatoes.",
          },
          {
            "name": "Potatoes",
            "price": 49,
            "image": "assets/products/image6.jpg",
            "quantity": "1 kg",
            "description": "Farm fresh potatoes.",
          },
          {
            "name": "Onions",
            "price": 69,
            "image": "assets/products/image7.jpg",
            "quantity": "1 kg",
            "description": "Good quality onions.",
          },
          {
            "name": "Green Chillies",
            "price": 39,
            "image": "assets/products/image8.jpg",
            "quantity": "250 g",
            "description": "Spicy green chillies.",
          },
        ];

      case "Digital World":
        return [
          {
            "name": "Bluetooth Headphones",
            "price": 1499,
            "image": "assets/products/image1.jpg",
            "quantity": "1 unit",
            "description": "Wireless headphones.",
          },
          {
            "name": "Power Bank",
            "price": 1299,
            "image": "assets/products/image2.jpg",
            "quantity": "1 unit",
            "description": "Fast charging power bank.",
          },
          {
            "name": "Wireless Mouse",
            "price": 599,
            "image": "assets/products/image3.jpg",
            "quantity": "1 unit",
            "description": "Ergonomic mouse.",
          },
          {
            "name": "USB-C Cable",
            "price": 299,
            "image": "assets/products/image4.jpg",
            "quantity": "1 unit",
            "description": "Durable cable.",
          },
          {
            "name": "Bluetooth Speaker",
            "price": 1799,
            "image": "assets/products/image5.jpg",
            "quantity": "1 unit",
            "description": "Portable speaker.",
          },
          {
            "name": "Smart Watch",
            "price": 2499,
            "image": "assets/products/image6.jpg",
            "quantity": "1 unit",
            "description": "Fitness smartwatch.",
          },
        ];

      case "Surathkal Super Store":
        return [
          {
            "name": "Grocery Combo",
            "price": 699,
            "image": "assets/products/image7.jpg",
            "quantity": "1 pack",
            "description": "Daily grocery essentials.",
          },
          {
            "name": "Cleaning Kit",
            "price": 349,
            "image": "assets/products/image8.jpg",
            "quantity": "1 pack",
            "description": "Home cleaning items.",
          },
          {
            "name": "Toor Dal",
            "price": 249,
            "image": "assets/products/image5.jpg",
            "quantity": "1 kg",
            "description": "Premium dal.",
          },
          {
            "name": "Sugar",
            "price": 119,
            "image": "assets/products/image3.jpg",
            "quantity": "2 kg",
            "description": "Fine sugar.",
          },
          {
            "name": "Tea Powder",
            "price": 189,
            "image": "assets/products/image10.jpg",
            "quantity": "250 g",
            "description": "Strong tea.",
          },
          {
            "name": "Salt",
            "price": 39,
            "image": "assets/products/image9.jpg",
            "quantity": "1 kg",
            "description": "Iodized salt.",
          },
        ];

      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(shop["name"] ?? "Shop")),

      body: Column(
        children: [
          // ================= SHOP CARD =================
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        shop["image"] ?? "assets/shops/general.jpg",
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
                            shop["name"] ?? "Shop",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            shop["location"] ?? "Mangalore",
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.star,
                                  size: 14, color: Colors.green),
                              const SizedBox(width: 4),
                              Text(
                                (shop["rating"] ?? 4.5).toString(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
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
                childAspectRatio: 0.62,
              ),
              itemBuilder: (context, index) {
                final product = {
                  ...products[index],
                  "shop": shop["name"] ?? "Local Store",
                  "location": shop["location"] ?? "Mangalore",
                };

                return _ProductCard(product: product);
              },
            ),
          ),
        ],
      ),

      bottomNavigationBar:
          const AppBottomNavigation(currentIndex: 2),
    );
  }
}

// ================= PRODUCT CARD =================

class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;

  const _ProductCard({required this.product});

  bool _isWishlisted() {
    return wishlist.any((item) => item["name"] == product["name"]);
  }

  @override
  Widget build(BuildContext context) {
    final bool isWishlisted = _isWishlisted();

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailPage(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 8),
          ],
        ),
        child: Column(
          children: [
            Stack(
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
                Positioned(
                  top: 6,
                  right: 6,
                  child: IconButton(
                    icon: Icon(
                      isWishlisted
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: isWishlisted ? Colors.red : Colors.black,
                    ),
                    onPressed: () {
                      if (isWishlisted) {
                        wishlist.removeWhere(
                          (item) => item["name"] == product["name"],
                        );
                      } else {
                        wishlist.add(product);
                      }
                      (context as Element).markNeedsBuild();
                    },
                  ),
                ),
              ],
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
                    const SizedBox(height: 4),
                    Text(
                      product["quantity"],
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      "₹ ${product["price"]}",
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    SizedBox(
                      width: double.infinity,
                      height: 32,
                      child: OutlinedButton(
                        onPressed: () {
                          cart.add({...product, "qty": 1});
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  "${product["name"]} added to cart"),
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
      ),
    );
  }
}
