import 'package:flutter/material.dart';
import '../data/wishlist_data.dart';
import '../data/cart_data.dart';
import '../widgets/app_bottom_navigation.dart';
import '../config/app_config.dart';
import 'product_detail_page.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  
  // Helper function to get image URL from product
  String _getImageUrl(Map<String, dynamic> product) {
    // Check if image field exists
    if (product["image"] != null && product["image"].toString().isNotEmpty) {
      String image = product["image"].toString();
      if (image.startsWith('http')) {
        return image;
      }
      if (image.startsWith('/')) {
        return "${AppConfig.baseUrl}$image";
      }
      return "${AppConfig.baseUrl}/$image";
    }
    
    // Check if images array exists
    if (product["images"] != null && (product["images"] as List).isNotEmpty) {
      String image = product["images"][0].toString();
      if (image.startsWith('http')) {
        return image;
      }
      if (image.startsWith('/')) {
        return "${AppConfig.baseUrl}$image";
      }
      return "${AppConfig.baseUrl}/uploads/$image";
    }
    
    // Default placeholder image
    return "assets/products/image1.jpg";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Wishlist"),
      ),

      body: wishlist.isEmpty
          ? const Center(
              child: Text(
                "Your wishlist is empty ❤️",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: wishlist.length,
              itemBuilder: (context, index) {
                final product = wishlist[index];
                final imageUrl = _getImageUrl(product);
                final isNetworkImage = imageUrl.startsWith('http');

                return GestureDetector(
                  onTap: () {
                    // Navigate to Product Detail Page when clicked
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailPage(
                          product: {
                            ...product,
                            "image": imageUrl,
                          },
                        ),
                      ),
                    );
                  },
                  child: Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: isNetworkImage
                            ? Image.network(
                                imageUrl,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 60,
                                    height: 60,
                                    color: Colors.grey[200],
                                    child: const Icon(Icons.image, size: 30, color: Colors.grey),
                                  );
                                },
                              )
                            : Image.asset(
                                imageUrl,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 60,
                                    height: 60,
                                    color: Colors.grey[200],
                                    child: const Icon(Icons.image, size: 30, color: Colors.grey),
                                  );
                                },
                              ),
                      ),
                      title: Text(
                        product["name"] ?? "Product",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(
                            "₹ ${product["price"] ?? 0}",
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(
                          Icons.shopping_cart,
                          color: Colors.green,
                        ),
                        onPressed: () async {
                          // Add to cart with proper structure
                          final cartProduct = {
                            "_id": product["_id"],
                            "name": product["name"] ?? "Product",
                            "price": product["price"] ?? 0,
                            "images": product["images"],
                            "image": imageUrl,
                            "shopId": product["shopId"],
                            "shopName": product["shopName"],
                            "qty": 1,
                          };
                          
                          await addToCart(cartProduct, qty: 1);
                          
                          // Remove from wishlist
                          wishlist.removeAt(index);
                          
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Moved to cart successfully",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                duration: Duration(seconds: 1),
                                backgroundColor: Colors.green,
                              ),
                            );
                            setState(() {});
                          }
                        },
                      ),
                    ),
                  ),
                );
              },
            ),

      bottomNavigationBar: const AppBottomNavigation(currentIndex: 0),
    );
  }
}