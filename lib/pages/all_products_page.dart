import 'package:flutter/material.dart';
import '../data/cart_data.dart';
import '../data/wishlist_data.dart';
import '../widgets/app_bottom_navigation.dart';
import 'all_products_filtered_page.dart';
import 'product_detail_page.dart'; // Add this import

class AllProductsPage extends StatelessWidget {
  const AllProductsPage({super.key});

  // ================= ALL PRODUCTS FROM ALL SHOPS =================
  static final List<Map<String, dynamic>> products = [
    {
      "name": "Rice (5kg)",
      "price": 549,
      "image": "assets/products/image1.jpg",
      "shop": "Sri Lakshmi Stores",
      "location": "Hampankatta, Mangalore",
      "desc": "Premium quality basmati rice, 5kg pack",
      "weight": "5 kg",
      "type": "Organic",
      "storage": "Keep in cool dry place",
    },
    {
      "name": "Cooking Oil",
      "price": 299,
      "image": "assets/products/image2.jpg",
      "shop": "Fresh Mart",
      "location": "Kadri, Mangalore",
      "desc": "Pure vegetable cooking oil, 1L bottle",
      "weight": "1 L",
      "type": "Vegetable Oil",
      "storage": "Room temperature",
    },
    {
      "name": "Toor Dal",
      "price": 249,
      "image": "assets/products/image3.jpg",
      "shop": "Surathkal Super Store",
      "location": "Surathkal",
      "desc": "Premium quality toor dal, 1kg pack",
      "weight": "1 kg",
      "type": "Organic",
      "storage": "Keep in airtight container",
    },
    {
      "name": "Paracetamol Tablets",
      "price": 45,
      "image": "assets/products/image1.jpg",
      "shop": "Apollo Pharmacy",
      "location": "Bejai, Mangalore",
      "desc": "Fast relief from fever and pain, 10 tablets",
      "weight": "10 tablets",
      "type": "Medicine",
      "storage": "Cool dry place",
    },
    {
      "name": "Vitamin C Tablets",
      "price": 120,
      "image": "assets/products/image2.jpg",
      "shop": "Apollo Pharmacy",
      "location": "Bejai, Mangalore",
      "desc": "Immunity booster vitamin C tablets",
      "weight": "30 tablets",
      "type": "Supplements",
      "storage": "Room temperature",
    },
    {
      "name": "Bluetooth Headphones",
      "price": 1499,
      "image": "assets/products/image1.jpg",
      "shop": "Digital World",
      "location": "City Centre Mall, Mangalore",
      "desc": "Wireless bluetooth headphones with mic",
      "weight": "250 g",
      "type": "Electronics",
      "storage": "Handle with care",
    },
    {
      "name": "Power Bank",
      "price": 1299,
      "image": "assets/products/image2.jpg",
      "shop": "Digital World",
      "location": "City Centre Mall, Mangalore",
      "desc": "10000mAh power bank with fast charging",
      "weight": "200 g",
      "type": "Electronics",
      "storage": "Keep away from heat",
    },
    {
      "name": "Vitamin C Tablets",
      "price": 120,
      "image": "assets/products/image2.jpg",
      "shop": "Apollo Pharmacy",
      "location": "Bejai, Mangalore",
      "desc": "Immunity booster vitamin C tablets",
      "weight": "30 tablets",
      "type": "Supplements",
      "storage": "Room temperature",
    },
    {
      "name": "Bluetooth Headphones",
      "price": 1499,
      "image": "assets/products/image1.jpg",
      "shop": "Digital World",
      "location": "City Centre Mall, Mangalore",
      "desc": "Wireless bluetooth headphones with mic",
      "weight": "250 g",
      "type": "Electronics",
      "storage": "Handle with care",
    },
    {
      "name": "Power Bank",
      "price": 1299,
      "image": "assets/products/image2.jpg",
      "shop": "Digital World",
      "location": "City Centre Mall, Mangalore",
      "desc": "10000mAh power bank with fast charging",
      "weight": "200 g",
      "type": "Electronics",
      "storage": "Keep away from heat",
    },
  ];

  void _openFilteredPage(BuildContext context, String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AllProductsFilteredPage(
          selectedCategory: category,
          allProducts: products,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Products"),
      ),

      // 🔹 CATEGORY BAR + PRODUCT GRID
      body: Column(
        children: [
          // ================= CATEGORY BAR =================
          Container(
            height: 70,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _CategoryItem(
                  icon: Icons.category,
                  label: "All",
                  isSelected: true,
                  onTap: () {}, // stays on same page
                ),
                _CategoryItem(
                  icon: Icons.headphones,
                  label: "Electronics",
                  onTap: () =>
                      _openFilteredPage(context, "Electronics"),
                ),
                _CategoryItem(
                  icon: Icons.brush,
                  label: "Beauty",
                  onTap: () =>
                      _openFilteredPage(context, "Beauty"),
                ),
                _CategoryItem(
                  icon: Icons.chair_alt,
                  label: "Decor",
                  onTap: () =>
                      _openFilteredPage(context, "Decor"),
                ),
                _CategoryItem(
                  icon: Icons.child_care,
                  label: "Kids",
                  onTap: () =>
                      _openFilteredPage(context, "Kids"),
                ),
              ],
            ),
          ),

          // ================= PRODUCT GRID =================
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                mainAxisExtent: 290, // Fixed height for perfect fit
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                return GestureDetector(
                  onTap: () {
                    // Navigate to product detail page
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailPage(
                          product: {
                            ...product,
                            "price": product["price"],
                            "name": product["name"],
                            "image": product["image"],
                            "desc": product["desc"],
                            "weight": product["weight"],
                            "type": product["type"],
                            "storage": product["storage"],
                            "shop": product["shop"],
                            "location": product["location"],
                          },
                        ),
                      ),
                    );
                  },
                  child: _ProductCard(product: product),
                );
              },
            ),
          ),
        ],
      ),

      bottomNavigationBar: const AppBottomNavigation(currentIndex: 2),
    );
  }
}

// ================= CATEGORY ITEM =================

class _CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryItem({
    required this.icon,
    required this.label,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.black,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? Colors.white : Colors.black,
                fontWeight:
                    isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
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
          // ================= IMAGE SECTION =================
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.asset(
                    product["image"],
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      isWishlisted
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color:
                          isWishlisted ? Colors.red : Colors.white,
                      size: 20,
                    ),
                    onPressed: () {
                      if (isWishlisted) {
                        wishlist.removeWhere(
                          (i) => i["name"] == product["name"]);
                      } else {
                        wishlist.add(product);
                      }
                      (context as Element).markNeedsBuild();
                    },
                  ),
                ),
              ],
            ),
          ),

          // ================= PRODUCT DETAILS SECTION =================
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product["name"],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    product["shop"],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    product["location"],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 9,
                      color: Colors.grey,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    "₹${product["price"]}",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  // ADD TO CART BUTTON - Perfectly fitted
                  SizedBox(
                    width: double.infinity,
                    height: 28,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 89, 119, 188),
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        cart.add({...product, "qty": 1});
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("${product["name"]} added to cart"),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      child: const Text(
                        "ADD",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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