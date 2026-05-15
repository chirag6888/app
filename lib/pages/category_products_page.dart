import 'package:flutter/material.dart';
import '../services/user_api_service.dart';
import '../data/cart_data.dart';
import '../data/wishlist_data.dart';
import '../pages/product_detail_page.dart';
import '../config/app_config.dart';

class CategoryProductsPage extends StatefulWidget {
  final String category;
  final String? categoryId;

  const CategoryProductsPage({
    super.key,
    required this.category,
    this.categoryId,
  });

  @override
  State<CategoryProductsPage> createState() => _CategoryProductsPageState();
}

class _CategoryProductsPageState extends State<CategoryProductsPage> {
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
      // First get all categories to find the category ID
      final allCategories = await UserApiService.getAllCategories();
      String? categoryId = widget.categoryId;
      
      if (categoryId == null) {
        // Find category ID by name
        for (var cat in allCategories) {
          if (cat["name"].toString().toLowerCase() == widget.category.toLowerCase()) {
            categoryId = cat["_id"]?.toString();
            break;
          }
        }
      }
      
      // Get all products
      final allProducts = await UserApiService.getAllProducts();
      
      // Filter products by category
      final filteredProducts = allProducts.where((product) {
        String productCategory = product["category"]?.toString() ?? "";
        return productCategory == categoryId;
      }).toList();
      
      print("✅ Category: ${widget.category}, Products found: ${filteredProducts.length}");
      
      setState(() {
        products = filteredProducts;
        isLoading = false;
      });
    } catch (e) {
      print("Error loading category products: $e");
      setState(() {
        isLoading = false;
        products = [];
      });
    }
  }

  String getImageUrl(Map<String, dynamic> product) {
    if (product["images"] != null && (product["images"] as List).isNotEmpty) {
      String img = product["images"][0].toString();
      if (img.startsWith('http')) {
        return img;
      } else if (img.startsWith('/')) {
        return "${AppConfig.baseUrl}$img";
      } else {
        return "${AppConfig.baseUrl}/uploads/$img";
      }
    }
    return "assets/products/image1.jpg";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(widget.category),
        backgroundColor: Colors.white,
        elevation: 1,
        foregroundColor: Colors.black,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : products.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.category, size: 80, color: Colors.grey[400]),
                      const SizedBox(height: 16),
                      Text(
                        "No products found in ${widget.category}",
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return _ProductCard(product: product);
                  },
                ),
    );
  }
}

class _ProductCard extends StatefulWidget {
  final Map<String, dynamic> product;
  const _ProductCard({required this.product});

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

  String getImageUrl() {
    if (widget.product["images"] != null && (widget.product["images"] as List).isNotEmpty) {
      String img = widget.product["images"][0].toString();
      if (img.startsWith('http')) {
        return img;
      } else if (img.startsWith('/')) {
        return "${AppConfig.baseUrl}$img";
      } else {
        return "${AppConfig.baseUrl}/uploads/$img";
      }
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
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  child: isNetworkImage
                      ? Image.network(
                          imageUrl,
                          height: 140,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 140,
                              width: double.infinity,
                              color: Colors.grey[200],
                              child: const Icon(Icons.image, size: 40, color: Colors.grey),
                            );
                          },
                        )
                      : Image.asset(
                          imageUrl,
                          height: 140,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 140,
                              width: double.infinity,
                              color: Colors.grey[200],
                              child: const Icon(Icons.image, size: 40, color: Colors.grey),
                            );
                          },
                        ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        if (_isWishlisted) {
                          wishlist.removeWhere((item) => item["_id"] == widget.product["_id"]);
                        } else {
                          wishlist.add(widget.product);
                        }
                        _isWishlisted = !_isWishlisted;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _isWishlisted ? Icons.favorite : Icons.favorite_border,
                        color: _isWishlisted ? Colors.red : Colors.black54,
                        size: 18,
                      ),
                    ),
                  ),
                ),
                if (price != finalPrice)
                  Positioned(
                    left: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        "${((price - finalPrice) / price * 100).toInt()}% OFF",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            
            // Product Details
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product["name"] ?? "Product",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        "₹$finalPrice",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.green,
                        ),
                      ),
                      if (price != finalPrice)
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: Text(
                            "₹$price",
                            style: const TextStyle(
                              decoration: TextDecoration.lineThrough,
                              fontSize: 11,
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
                          "shopId": widget.product["shopId"],
                          "shopName": widget.product["shopName"],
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
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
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