import 'package:flutter/material.dart';
import '../widgets/app_bottom_navigation.dart';
import '../pages/shop_products_page.dart';
import '../services/user_api_service.dart';

class ShopListPage extends StatefulWidget {
  final String shopType;

  const ShopListPage({super.key, required this.shopType});

  @override
  State<ShopListPage> createState() => _ShopListPageState();
}

class _ShopListPageState extends State<ShopListPage> {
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
      final allShops = await UserApiService.getAllShops();
      final normalizedType = widget.shopType.toLowerCase();
      
      final filtered = (allShops as List).where((shop) {
        final shopCategory = (shop["category"] ?? shop["type"] ?? "").toString().toLowerCase();
        return shopCategory == normalizedType ||
               shopCategory.contains(normalizedType) ||
               normalizedType.contains(shopCategory);
      }).toList();
      
      final List<Map<String, dynamic>> formattedShops = [];
      for (var shop in filtered) {
        formattedShops.add({
          "_id": shop["_id"],
          "name": shop["shopName"] ?? shop["name"] ?? "Shop",
          "type": shop["category"] ?? shop["type"] ?? "general",
          "image": shop["shopImage"] != null
              ? (shop["shopImage"].toString().startsWith('http')
                  ? shop["shopImage"]
                  : "${UserApiService.baseUrl}${shop["shopImage"]}")
              : "assets/shops/general.jpg",
          "rating": shop["rating"] ?? 4.0,
          "details": shop["description"] ?? "Shop",
          "location": shop["address"] ?? "Mangalore",
          "latitude": shop["latitude"],
          "longitude": shop["longitude"],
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
    return Scaffold(
      appBar: AppBar(title: Text("${widget.shopType} Shops")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : shops.isEmpty
              ? const Center(child: Text("No shops found"))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: shops.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 20),
                  itemBuilder: (context, index) {
                    final shop = shops[index];
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ShopProductsPage(shop: shop),
                          ),
                        );
                      },
                      child: _AnimatedShopCard(shop: shop),
                    );
                  },
                ),
      bottomNavigationBar: const AppBottomNavigation(currentIndex: 0),
    );
  }
}

class _AnimatedShopCard extends StatelessWidget {
  final Map<String, dynamic> shop;

  const _AnimatedShopCard({required this.shop});

  @override
  Widget build(BuildContext context) {
    final isNetworkImage = shop["image"]?.toString().startsWith('http') ?? false;
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 10),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: isNetworkImage
                ? Image.network(
                    shop["image"],
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 180,
                        color: Colors.grey[200],
                        child: const Icon(Icons.store, size: 50, color: Colors.grey),
                      );
                    },
                  )
                : Image.asset(
                    shop["image"],
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  shop["name"],
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  shop["details"],
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        shop["location"],
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}