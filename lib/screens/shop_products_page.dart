import 'package:flutter/material.dart';
import 'cart_page.dart'; // change if your cart page path is different

class ShopProductsPage extends StatefulWidget {
  const ShopProductsPage({super.key});

  @override
  State<ShopProductsPage> createState() => _ShopProductsPageState();
}

class _ShopProductsPageState extends State<ShopProductsPage> {
  final Map<int, int> cartCount = {};
  final Set<int> wishlist = {};

  // 🔥 PRODUCT LIST (5–6 PRODUCTS)
  final List<Map<String, dynamic>> products = [
    {
      "name": "Mini Orange (Imported)",
      "weight": "200 g • 3 pcs",
      "price": 99,
      "mrp": 118,
      "discount": 16,
      "image": "assets/products/image1.jpg",
    },
    {
      "name": "Red Delicious Apple",
      "weight": "225 g • 2 pcs",
      "price": 145,
      "mrp": 185,
      "discount": 21,
      "image": "assets/products/image2.jpg",
    },
    {
      "name": "Sapota (Chikoo)",
      "weight": "200 g",
      "price": 79,
      "mrp": 95,
      "discount": 18,
      "image": "assets/products/image3.jpg",
    },
    {
      "name": "Fresh Banana",
      "weight": "6 pcs",
      "price": 59,
      "mrp": 70,
      "discount": 15,
      "image": "assets/products/image4.jpg",
    },
    {
      "name": "Green Grapes",
      "weight": "250 g",
      "price": 89,
      "mrp": 110,
      "discount": 19,
      "image": "assets/products/image5.jpg",
    },
    {
      "name": "Blueberry",
      "weight": "125 g",
      "price": 199,
      "mrp": 249,
      "discount": 20,
      "image": "assets/products/image6.jpg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffEAF3FF),
      appBar: AppBar(
        title: const Text("Vegetables & Fruits"),
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 12),
          Icon(Icons.share),
          SizedBox(width: 12),
        ],
      ),
      body: Column(
        children: [
          _categoryBanner(),
          Expanded(child: _productGrid()),
        ],
      ),
    );
  }

  // ================= CATEGORY BANNER =================
  Widget _categoryBanner() {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xffDCEEFF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: const [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Fresh seasonal fruits",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Nutritional goodness in every bite",
                  style: TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
          Icon(Icons.shopping_basket, size: 48),
        ],
      ),
    );
  }

  // ================= PRODUCT GRID =================
  Widget _productGrid() {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.62, // no overflow
      ),
      itemBuilder: (context, index) {
        return _productCard(index, products[index]);
      },
    );
  }

  // ================= PRODUCT CARD =================
  Widget _productCard(int index, Map<String, dynamic> product) {
    final bool liked = wishlist.contains(index);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // IMAGE + WISHLIST
          Stack(
            children: [
              Container(
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  image: DecorationImage(
                    image: product["image"].toString().startsWith("http")
                        ? NetworkImage(product["image"])
                        : AssetImage(product["image"]) as ImageProvider,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 6,
                right: 6,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      liked
                          ? wishlist.remove(index)
                          : wishlist.add(index);
                    });
                  },
                  child: Icon(
                    liked ? Icons.favorite : Icons.favorite_border,
                    color: liked ? Colors.red : Colors.black54,
                  ),
                ),
              )
            ],
          ),

          // CONTENT
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product["weight"],
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product["name"],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Row(
                    children: [
                      Icon(Icons.timer, size: 14),
                      SizedBox(width: 4),
                      Text("22 MINS", style: TextStyle(fontSize: 11)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        "₹${product["price"]}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "₹${product["mrp"]}",
                        style: const TextStyle(
                          decoration: TextDecoration.lineThrough,
                          color: Colors.black54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "${product["discount"]}% OFF",
                    style: const TextStyle(
                      color: Colors.blue,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  // ADD BUTTON → CART PAGE
                  SizedBox(
                    width: double.infinity,
                    height: 34,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        cartCount[index] = 1;

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CartPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "ADD",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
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
