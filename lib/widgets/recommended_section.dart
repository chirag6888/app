import 'package:flutter/material.dart';
import '../services/user_api_service.dart';
import '../data/cart_data.dart';
import '../data/wishlist_data.dart';
import '../pages/product_detail_page.dart';
import '../config/app_config.dart';

class RecommendedSection extends StatefulWidget {
  const RecommendedSection({super.key});

  @override
  State<RecommendedSection> createState() => _RecommendedSectionState();
}

class _RecommendedSectionState extends State<RecommendedSection> {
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
      print("✅ Recommended products loaded: ${data.length}");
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
            Text("Recommended For You", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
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
            Text("Recommended For You", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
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
          const Text(
            "Recommended For You",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 280,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: products.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final product = products[index];
                return _RecommendedCard(product: product);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _RecommendedCard extends StatefulWidget {
  final Map<String, dynamic> product;
  const _RecommendedCard({required this.product});

  @override
  State<_RecommendedCard> createState() => _RecommendedCardState();
}

class _RecommendedCardState extends State<_RecommendedCard> {
  bool _isWishlisted = false;

  @override
  void initState() {
    super.initState();
    _isWishlisted = wishlist.any(
      (item) => item["_id"] == widget.product["_id"],
    );
  }

  String getImageUrl() {
    if (widget.product["images"] != null && (widget.product["images"] as List).isNotEmpty) {
      String img = widget.product["images"][0].toString();
      print("🖼️ Product: ${widget.product["name"]}");
      print("🖼️ Raw image path: $img");
      
      // Build the full URL
      String fullUrl;
      if (img.startsWith('http')) {
        fullUrl = img;
      } else if (img.startsWith('/uploads')) {
        fullUrl = "${AppConfig.baseUrl}$img";
      } else if (img.startsWith('/')) {
        fullUrl = "${AppConfig.baseUrl}$img";
      } else {
        fullUrl = "${AppConfig.baseUrl}/uploads/$img";
      }
      
      print("🖼️ Full image URL: $fullUrl");
      return fullUrl;
    }
    return "assets/products/image1.jpg";
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = getImageUrl();
    final isNetworkImage = imageUrl.startsWith('http');
    final price = widget.product["price"] ?? 0;
    final finalPrice = widget.product["finalPrice"] ?? price;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailPage(
              product: {
                ...widget.product,
                "image": imageUrl,
              },
            ),
          ),
        );
      },
      child: Container(
        width: 180,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: isNetworkImage
                        ? Image.network(
                            imageUrl,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              print("❌ Failed to load: $imageUrl");
                              print("Error: $error");
                              return Container(
                                color: Colors.grey[200],
                                child: const Icon(Icons.image, size: 40, color: Colors.grey),
                              );
                            },
                          )
                        : Image.asset(
                            imageUrl,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.grey[200],
                                child: const Icon(Icons.image, size: 40, color: Colors.grey),
                              );
                            },
                          ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: IconButton(
                      icon: Icon(
                        _isWishlisted ? Icons.favorite : Icons.favorite_border,
                        color: _isWishlisted ? Colors.red : Colors.white,
                        size: 18,
                      ),
                      onPressed: () {
                        setState(() {
                          if (_isWishlisted) {
                            wishlist.removeWhere((item) => item["_id"] == widget.product["_id"]);
                          } else {
                            wishlist.add(widget.product);
                          }
                          _isWishlisted = !_isWishlisted;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product["name"] ?? "Product",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        "₹$finalPrice",
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.green),
                      ),
                      if (price != finalPrice)
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: Text(
                            "₹$price",
                            style: const TextStyle(
                              fontSize: 11,
                              decoration: TextDecoration.lineThrough,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: double.infinity,
                    height: 32,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () async {
                        final cartProduct = {
                          "_id": widget.product["_id"],
                          "name": widget.product["name"],
                          "price": finalPrice,
                          "images": widget.product["images"],
                          "image": imageUrl,
                          "qty": 1,
                        };
                        await addToCart(cartProduct, qty: 1);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("${widget.product["name"]} added to cart"),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      child: const Text(
                        "ADD",
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}