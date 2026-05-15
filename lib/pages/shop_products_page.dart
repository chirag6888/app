import 'package:flutter/material.dart';
import '../services/user_api_service.dart';
import '../pages/product_detail_page.dart';
import '../data/cart_data.dart';
import '../data/wishlist_data.dart';
import '../config/app_config.dart';

class ShopProductsPage extends StatefulWidget {
  final Map<String, dynamic> shop;
  const ShopProductsPage({super.key, required this.shop});

  @override
  State<ShopProductsPage> createState() => _ShopProductsPageState();
}

class _ShopProductsPageState extends State<ShopProductsPage> {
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
      final shopId = widget.shop["_id"];
      final data = await UserApiService.getProductsByShop(shopId);
      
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
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.shop["shopName"] ?? widget.shop["name"] ?? "Shop Products"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : products.isEmpty
              ? const Center(child: Text("No products available"))
              : GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return _ProductCard(
                      product: product,
                      shopId: widget.shop["_id"],
                      shopName: widget.shop["shopName"] ?? widget.shop["name"],
                    );
                  },
                ),
    );
  }
}

class _ProductCard extends StatefulWidget {
  final Map<String, dynamic> product;
  final String? shopId;
  final String? shopName;

  const _ProductCard({
    required this.product,
    this.shopId,
    this.shopName,
  });

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<_ProductCard> {
  bool _isWishlisted = false;

  @override
  void initState() {
    super.initState();
    _isWishlisted = wishlist.any(
      (item) => item["_id"] == widget.product["_id"],
    );
  }

  bool isWishlisted() {
    return _isWishlisted;
  }

  String? getImageUrl() {
    if (widget.product["images"] != null && (widget.product["images"] as List).isNotEmpty) {
      return "${AppConfig.baseUrl}${widget.product["images"][0]}";
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = getImageUrl();

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailPage(product: widget.product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  child: imageUrl != null
                      ? Image.network(
                          imageUrl,
                          height: 140,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 140,
                              color: Colors.grey[200],
                              child: const Icon(Icons.image, size: 40, color: Colors.grey),
                            );
                          },
                        )
                      : Container(
                          height: 140,
                          color: Colors.grey[200],
                          child: const Icon(Icons.image, size: 40, color: Colors.grey),
                        ),
                ),
                Positioned(
                  top: 6,
                  right: 6,
                  child: IconButton(
                    icon: Icon(
                      _isWishlisted ? Icons.favorite : Icons.favorite_border,
                      color: _isWishlisted ? Colors.red : Colors.white,
                      size: 20,
                    ),
                    onPressed: () {
                      setState(() {
                        if (_isWishlisted) {
                          wishlist.removeWhere((item) => item["_id"] == widget.product["_id"]);
                        } else {
                          final productWithShop = {
                            ...widget.product,
                            "shopId": widget.shopId,
                            "shopName": widget.shopName,
                          };
                          wishlist.add(productWithShop);
                        }
                        _isWishlisted = !_isWishlisted;
                      });
                    },
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product["name"] ?? "Product",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "₹${widget.product["price"] ?? 0}",
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.green),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 32,
                    child: ElevatedButton(
                      onPressed: () async {
                        // Create product object for cart
                        final cartProduct = {
                          "_id": widget.product["_id"],
                          "name": widget.product["name"],
                          "price": widget.product["price"],
                          "images": widget.product["images"],
                          "image": imageUrl,
                          "shopId": widget.shopId,
                          "shopName": widget.shopName,
                          "qty": 1,
                        };
                        
                        await addToCart(cartProduct, qty: 1);
                        
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("${widget.product["name"]} added to cart"),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text("ADD", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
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