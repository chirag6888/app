import 'package:flutter/material.dart';
import '../services/user_api_service.dart';
import '../data/cart_data.dart';
import '../data/wishlist_data.dart';
import '../pages/product_detail_page.dart';
import '../config/app_config.dart';

class HotSellingSection extends StatefulWidget {
  const HotSellingSection({super.key});

  @override
  State<HotSellingSection> createState() => _HotSellingSectionState();
}

class _HotSellingSectionState extends State<HotSellingSection> {
  List<dynamic> products = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future<void> loadProducts() async {
    setState(() {
      isLoading = true;
    });

    try {
      final data = await UserApiService.getAllProducts();
      setState(() {
        products = data;
        isLoading = false;
      });
    } catch (e) {
      print("Error loading products: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Hot Selling 🔥", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Center(child: CircularProgressIndicator()),
          ],
        ),
      );
    }

    if (products.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Hot Selling 🔥", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 16),
            Center(child: Text("No products available")),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text("Hot Selling 🔥", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              Spacer(),
              Text("Swipe", style: TextStyle(color: Colors.blue)),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 420,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: _ProductCard(product: product),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;
  const _ProductCard({required this.product});

  bool _isWishlisted() {
    return wishlist.any((item) => item["name"] == product["name"]);
  }

  String? getImageUrl() {
    if (product["images"] != null && (product["images"] as List).isNotEmpty) {
      return "${AppConfig.baseUrl}${product["images"][0]}";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final bool isWishlisted = _isWishlisted();
    final imageUrl = getImageUrl();

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailPage(product: product),
          ),
        );
      },
      child: Container(
        width: 280,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 16, offset: Offset(0, 8)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                  child: imageUrl != null
                      ? Image.network(
                          imageUrl,
                          height: 260,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 260,
                              color: Colors.grey[200],
                              child: const Icon(Icons.image, size: 50, color: Colors.grey),
                            );
                          },
                        )
                      : Container(
                          height: 260,
                          color: Colors.grey[200],
                          child: const Icon(Icons.image, size: 50, color: Colors.grey),
                        ),
                ),
                Positioned(
                  top: 10,
                  right: 10,
                  child: IconButton(
                    icon: Icon(
                      isWishlisted ? Icons.favorite : Icons.favorite_border,
                      color: isWishlisted ? Colors.red : Colors.white,
                    ),
                    onPressed: () {
                      if (isWishlisted) {
                        wishlist.removeWhere((item) => item["name"] == product["name"]);
                      } else {
                        wishlist.add(product);
                      }
                      (context as Element).markNeedsBuild();
                    },
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
              child: Text(
                product["name"] ?? "Product",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Text(
                "₹${product["price"] ?? 0}",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(14),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    cart.add({...product, "qty": 1});
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${product["name"]} added to cart")),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text("Add to Cart"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}