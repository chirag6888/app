import 'package:flutter/material.dart';
import '../pages/shop_products_page.dart';
import '../services/user_api_service.dart';
import '../config/app_config.dart';

class TopBrandsSection extends StatefulWidget {
  const TopBrandsSection({super.key});

  @override
  State<TopBrandsSection> createState() => _TopBrandsSectionState();
}

class _TopBrandsSectionState extends State<TopBrandsSection> {
  List<Map<String, dynamic>> shops = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadShops();
  }

  Future<void> loadShops() async {
    setState(() {
      isLoading = true;
    });

    try {
      final data = await UserApiService.getAllShops();
      
      final List<Map<String, dynamic>> formattedShops = [];
      for (var shop in data) {
        // Helper function to get correct image URL
        String getImageUrl(dynamic imagePath) {
          if (imagePath == null || imagePath.toString().isEmpty) {
            return "assets/shops/general.jpg";
          }
          
          String img = imagePath.toString();
          
          if (img.startsWith('http')) {
            return img;
          }
          
          if (img.startsWith('/')) {
            return "${AppConfig.baseUrl}$img";
          }
          
          return "${AppConfig.baseUrl}/uploads/$img";
        }
        
        String shopImage = getImageUrl(shop["shopImage"]);
        print("🖼️ Shop Image URL: $shopImage"); // Debug print
        
        formattedShops.add({
          "_id": shop["_id"]?.toString() ?? "",
          "name": shop["shopName"]?.toString() ?? shop["name"]?.toString() ?? "Shop",
          "image": shopImage,
          "address": shop["address"]?.toString() ?? "Mangalore",
          "rating": shop["rating"] ?? 4.5,
          "category": shop["category"]?.toString() ?? "general",
        });
      }
      
      setState(() {
        shops = formattedShops;
        isLoading = false;
      });
    } catch (e) {
      print("Error loading shops: $e");
      setState(() {
        isLoading = false;
        shops = [];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Top Shops",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Text(
                "View All →",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          if (isLoading)
            const Center(child: CircularProgressIndicator())
          else if (shops.isEmpty)
            const Center(child: Text("No shops found"))
          else
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: shops.length,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  final shop = shops[index];
                  final isNetworkImage = shop["image"].toString().startsWith('http');
                  
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ShopProductsPage(shop: shop),
                        ),
                      );
                    },
                    child: Container(
                      width: 150,
                      margin: const EdgeInsets.only(right: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Shop Image Card
                          Container(
                            height: 120,
                            width: double.infinity,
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
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: isNetworkImage
                                  ? Image.network(
                                      shop["image"],
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: 120,
                                      errorBuilder: (context, error, stackTrace) {
                                        print("❌ Image load error: ${shop["image"]}");
                                        return Container(
                                          color: Colors.grey[200],
                                          child: const Icon(Icons.store, size: 40, color: Colors.grey),
                                        );
                                      },
                                    )
                                  : Image.asset(
                                      shop["image"],
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: 120,
                                      errorBuilder: (context, error, stackTrace) {
                                        return Container(
                                          color: Colors.grey[200],
                                          child: const Icon(Icons.store, size: 40, color: Colors.grey),
                                        );
                                      },
                                    ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          // Shop Name
                          Text(
                            shop["name"],
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          // Rating
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.star, size: 10, color: Colors.white),
                                    const SizedBox(width: 2),
                                    Text(
                                      shop["rating"].toString(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Text(
                                "Trusted",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}