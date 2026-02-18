import 'package:flutter/material.dart';
import '../data/cart_data.dart';
import '../data/wishlist_data.dart';
import '../widgets/app_bottom_navigation.dart';
import '../pages/product_detail_page.dart';

class CategoryProductsPage extends StatelessWidget {
  final String category;

  const CategoryProductsPage({super.key, required this.category});

  // ================= PRODUCTS BY CATEGORY =================
  List<Map<String, dynamic>> get products {
    switch (category.toLowerCase()) {

      // ================= SPICES =================
      case "spices":
        return [
          {
            "name": "Organic Turmeric Powder",
            "price": 149,
            "image": "assets/products/image1.jpg",
            "shop": "Sri Lakshmi Stores",
            "location": "Hampankatta, Mangalore",
            "quantity": "250 g",
            "description": "Fresh organic turmeric powder with rich aroma",
          },
          {
            "name": "Red Chilli Powder",
            "price": 129,
            "image": "assets/products/image2.jpg",
            "shop": "Udupi Stores",
            "location": "Balmatta, Mangalore",
            "quantity": "250 g",
            "description": "Spicy red chilli powder for authentic taste",
          },
          {
            "name": "Coriander Powder",
            "price": 99,
            "image": "assets/products/image3.jpg",
            "shop": "Daily Needs",
            "location": "Surathkal, Mangalore",
            "quantity": "200 g",
            "description": "Freshly ground coriander powder",
          },
          {
            "name": "Garam Masala",
            "price": 179,
            "image": "assets/products/image4.jpg",
            "shop": "Fresh Mart",
            "location": "Kadri, Mangalore",
            "quantity": "200 g",
            "description": "Blend of aromatic Indian spices",
          },
          {
            "name": "Black Pepper",
            "price": 199,
            "image": "assets/products/image5.jpg",
            "shop": "City Super Store",
            "location": "Bejai, Mangalore",
            "quantity": "100 g",
            "description": "Premium whole black pepper",
          },
          {
            "name": "Cumin Seeds",
            "price": 119,
            "image": "assets/products/image6.jpg",
            "shop": "Sri Lakshmi Stores",
            "location": "Hampankatta, Mangalore",
            "quantity": "200 g",
            "description": "Aromatic cumin seeds",
          },
        ];

      // ================= ELECTRONICS =================
      case "electronic brands& devices":
        return [
          {
            "name": "Bluetooth Headphones",
            "price": 1499,
            "image": "assets/products/image1.jpg",
            "shop": "Digital World",
            "location": "City Centre Mall, Mangalore",
            "quantity": "1 unit",
            "description": "Wireless headphones with deep bass",
          },
          {
            "name": "Wireless Mouse",
            "price": 599,
            "image": "assets/products/image2.jpg",
            "shop": "Tech Zone",
            "location": "Surathkal, Mangalore",
            "quantity": "1 unit",
            "description": "Ergonomic wireless mouse",
          },
          {
            "name": "Power Bank 10000mAh",
            "price": 1299,
            "image": "assets/products/image3.jpg",
            "shop": "Reliance Digital",
            "location": "Forum Mall, Mangalore",
            "quantity": "1 unit",
            "description": "Fast charging power bank",
          },
        ];

      // ================= PHARMACY =================
      case "pharmacy products":
        return [
          {
            "name": "Paracetamol Tablets",
            "price": 45,
            "image": "assets/products/image3.jpg",
            "shop": "Apollo Pharmacy",
            "location": "Bejai, Mangalore",
            "quantity": "10 tablets",
            "description": "Relief from fever and pain",
          },
          {
            "name": "Vitamin C Tablets",
            "price": 120,
            "image": "assets/products/image7.jpg",
            "shop": "MedPlus",
            "location": "Surathkal, Mangalore",
            "quantity": "20 tablets",
            "description": "Boosts immunity",
          },
        ];

      // ================= STATIONARY =================
      case "stationary products":
        return [
          {
            "name": "Notebook Set",
            "price": 249,
            "image": "assets/products/image2.jpg",
            "shop": "Vidya Stationery",
            "location": "Balmatta, Mangalore",
            "quantity": "5 books",
            "description": "High quality ruled notebooks",
          },
        ];

      // ================= GENERAL STORES =================
      case "general stores":
        return [
          {
            "name": "Basmati Rice (5kg)",
            "price": 549,
            "image": "assets/products/image8.jpg",
            "shop": "Sri Lakshmi Stores",
            "location": "Hampankatta, Mangalore",
            "quantity": "5 kg",
            "description": "Premium basmati rice",
          },
        ];

      // ================= FOOD & BEVERAGES =================
      case "food and beverages":
        return [
          {
            "name": "Cold Coffee",
            "price": 129,
            "image": "assets/products/image2.jpg",
            "shop": "Cafe Mocha",
            "location": "Surathkal, Mangalore",
            "quantity": "250 ml",
            "description": "Chilled creamy cold coffee",
          },
        ];

      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category)),

      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 0.62,
        ),
        itemBuilder: (context, index) {
          final product = products[index];

          return InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      ProductDetailPage(product: product),
                ),
              );
            },
            child: _ProductCard(product: product),
          );
        },
      ),

      // ✅ SAME BOTTOM NAV AS HOME PAGE
      bottomNavigationBar: const AppBottomNavigation(currentIndex: 2),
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
                    color: isWishlisted ? Colors.red : Colors.white,
                  ),
                  onPressed: () {
                    isWishlisted
                        ? wishlist.removeWhere(
                            (i) => i["name"] == product["name"])
                        : wishlist.add(product);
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
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product["shop"],
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                  Text(
                    product["location"],
                    style: const TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "₹ ${product["price"]}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 32,
                    child: OutlinedButton(
                      onPressed: () {
                        cart.add({...product, "qty": 1});
                      },
                      child: const Text("ADD TO CART"),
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
