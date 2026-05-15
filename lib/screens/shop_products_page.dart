import 'package:flutter/material.dart';
import '../services/user_api_service.dart';
import '../pages/product_detail_page.dart';
import '../data/cart_data.dart';
import '../data/wishlist_data.dart';
import '../config/app_config.dart';

class ShopProductsPage extends StatefulWidget {
  final Map<String, dynamic>? shop;
  const ShopProductsPage({super.key, this.shop});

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
      final shopId = widget.shop?["_id"];
      print("=== LOADING PRODUCTS FOR SHOP: $shopId ===");
      
      if (shopId != null) {
        final data = await UserApiService.getProductsByShop(shopId);
        print("📦 Products found: ${data.length}");
        
        if (data.isNotEmpty) {
          print("🔍 First product: ${data[0]}");
          print("🔍 Product images field: ${data[0]["images"]}");
          print("🔍 Product image field: ${data[0]["image"]}");
        }
        
        setState(() {
          products = data;
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
          products = [];
        });
      }
    } catch (e) {
      print("Error loading products: $e");
      setState(() {
        isLoading = false;
        products = [];
      });
    }
  }

  String getImageUrl(dynamic product) {
    print("=== GETTING IMAGE URL ===");
    print("Product: ${product["name"]}");
    
    // Try all possible image field names
    String? imagePath;
    
    if (product["images"] != null) {
      if (product["images"] is List && (product["images"] as List).isNotEmpty) {
        imagePath = product["images"][0].toString();
        print("Found in images array: $imagePath");
      } else if (product["images"] is String && product["images"].toString().isNotEmpty) {
        imagePath = product["images"].toString();
        print("Found in images string: $imagePath");
      }
    }
    else if (product["image"] != null && product["image"].toString().isNotEmpty) {
      imagePath = product["image"].toString();
      print("Found in image field: $imagePath");
    }
    else if (product["productImage"] != null && product["productImage"].toString().isNotEmpty) {
      imagePath = product["productImage"].toString();
      print("Found in productImage: $imagePath");
    }
    else if (product["img"] != null && product["img"].toString().isNotEmpty) {
      imagePath = product["img"].toString();
      print("Found in img: $imagePath");
    }
    else if (product["photo"] != null && product["photo"].toString().isNotEmpty) {
      imagePath = product["photo"].toString();
      print("Found in photo: $imagePath");
    }
    else if (product["url"] != null && product["url"].toString().isNotEmpty) {
      imagePath = product["url"].toString();
      print("Found in url: $imagePath");
    }
    
    if (imagePath == null || imagePath.isEmpty) {
      print("❌ No image found, using placeholder");
      return "assets/products/image1.jpg";
    }
    
    // Build the full URL
    String fullUrl;
    if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
      fullUrl = imagePath;
      print("Full URL (already): $fullUrl");
    } 
    else if (imagePath.startsWith('/')) {
      fullUrl = "${AppConfig.baseUrl}$imagePath";
      print("Full URL (with slash): $fullUrl");
    } 
    else if (imagePath.startsWith('uploads/')) {
      fullUrl = "${AppConfig.baseUrl}/$imagePath";
      print("Full URL (with uploads): $fullUrl");
    }
    else {
      // Try multiple possible paths
      fullUrl = "${AppConfig.baseUrl}/uploads/$imagePath";
      print("Full URL (default): $fullUrl");
    }
    
    print("🖼️ FINAL IMAGE URL: $fullUrl");
    return fullUrl;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffEAF3FF),
      appBar: AppBar(
        title: Text(widget.shop?["shopName"] ?? widget.shop?["name"] ?? "Products"),
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 12),
          Icon(Icons.share),
          SizedBox(width: 12),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : products.isEmpty
              ? const Center(child: Text("No products available"))
              : Column(
                  children: [
                    _categoryBanner(),
                    Expanded(child: _productGrid()),
                  ],
                ),
    );
  }

  Widget _categoryBanner() {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xffDCEEFF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.shop?["shopName"] ?? "Fresh Products",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Quality products at best prices",
                  style: TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
          const Icon(Icons.shopping_basket, size: 48),
        ],
      ),
    );
  }

  Widget _productGrid() {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.62,
      ),
      itemBuilder: (context, index) {
        final product = products[index];
        return _productCard(index, product);
      },
    );
  }

  Widget _productCard(int index, Map<String, dynamic> product) {
    final bool liked = wishlist.any((item) => item["_id"] == product["_id"]);
    final imageUrl = getImageUrl(product);
    final isNetworkImage = imageUrl.startsWith('http');

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailPage(
              product: {
                ...product,
                "image": imageUrl,
                "shop": widget.shop?["shopName"] ?? "Local Store",
                "location": widget.shop?["address"] ?? "Mangalore",
              },
            ),
          ),
        );
      },
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: isNetworkImage
                      ? Image.network(
                          imageUrl,
                          height: 100,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            print("❌ Failed to load: $imageUrl");
                            return Container(
                              height: 100,
                              width: double.infinity,
                              color: Colors.grey[200],
                              child: const Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
                            );
                          },
                        )
                      : Image.asset(
                          imageUrl,
                          height: 100,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 100,
                              width: double.infinity,
                              color: Colors.grey[200],
                              child: const Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
                            );
                          },
                        ),
                ),
                Positioned(
                  top: 6,
                  right: 6,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        if (liked) {
                          wishlist.removeWhere((item) => item["_id"] == product["_id"]);
                        } else {
                          wishlist.add(product);
                        }
                      });
                    },
                    child: Icon(
                      liked ? Icons.favorite : Icons.favorite_border,
                      color: liked ? Colors.red : Colors.black54,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product["name"] ?? "Product",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "₹${product["price"] ?? 0}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.green,
                      ),
                    ),
                    const Spacer(),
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
                        onPressed: () async {
                          final cartProduct = {
                            "_id": product["_id"],
                            "name": product["name"],
                            "price": product["price"],
                            "images": product["images"],
                            "image": imageUrl,
                            "qty": 1,
                          };
                          await addToCart(cartProduct, qty: 1);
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
      ),
    );
  }
}