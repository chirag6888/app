import 'package:flutter/material.dart';
import '../data/cart_data.dart';
import '../data/wishlist_data.dart';
import '../pages/product_detail_page.dart';

class RecommendedSection extends StatelessWidget {
  const RecommendedSection({super.key});

  static final List<Map<String, dynamic>> products = [
    {
      "name": "Organic Turmeric Powder",
      "price": 149,
      "image": "assets/products/image1.jpg",
      "shop": "Sri Lakshmi Stores",
      "location": "Hampankatta, Mangalore",
      "quantity": "250 g",
      "description": "Fresh organic turmeric powder with rich aroma.",
    },
    {
      "name": "Wireless Earbuds",
      "price": 1299,
      "image": "assets/products/image2.jpg",
      "shop": "Digital World",
      "location": "City Centre Mall, Mangalore",
      "quantity": "1 unit",
      "description": "High quality wireless earbuds with deep bass.",
    },
    {
      "name": "First Aid Medical Kit",
      "price": 499,
      "image": "assets/products/image3.jpg",
      "shop": "Apollo Pharmacy",
      "location": "Bejai, Mangalore",
      "quantity": "1 kit",
      "description": "Essential medical supplies for emergencies.",
    },
    {
      "name": "Notebook & Stationery Set",
      "price": 299,
      "image": "assets/products/image4.jpg",
      "shop": "Vidya Stationery",
      "location": "Balmatta, Mangalore",
      "quantity": "1 set",
      "description": "Complete stationery set for students.",
    },
    {
      "name": "Dry Fruits Combo Pack",
      "price": 899,
      "image": "assets/products/image5.jpg",
      "shop": "Fresh Mart",
      "location": "Kadri, Mangalore",
      "quantity": "500 g",
      "description": "Healthy mix of premium dry fruits.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Recommended For You",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          SizedBox(
            height: 270,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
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
                  child: _RecommendedCard(product: product),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ================= CARD UI =================

class _RecommendedCard extends StatelessWidget {
  final Map<String, dynamic> product;

  const _RecommendedCard({required this.product});

  bool _isWishlisted() {
    return wishlist.any((item) => item["name"] == product["name"]);
  }

  @override
  Widget build(BuildContext context) {
    final bool isWishlisted = _isWishlisted();

    return Container(
      width: 180,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // IMAGE + WISHLIST
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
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
                    icon: Icon(
                      isWishlisted
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color:
                          isWishlisted ? Colors.red : Colors.white,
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
          ),

          // CONTENT
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                    child: const Text(
                      "ADD TO CART",
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
