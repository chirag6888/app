import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../services/user_api_service.dart';
import '../pages/shop_products_page.dart';
import '../config/app_config.dart';
import '../pages/product_detail_page.dart';

class ShopsNearYouSection extends StatefulWidget {
  final double? userLat;
  final double? userLng;

  const ShopsNearYouSection({
    super.key,
    this.userLat,
    this.userLng,
  });

  @override
  State<ShopsNearYouSection> createState() => _ShopsNearYouSectionState();
}

class _ShopsNearYouSectionState extends State<ShopsNearYouSection> {
  List<dynamic> shops = [];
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
      setState(() {
        shops = data;
        isLoading = false;
      });
    } catch (e) {
      print("Error loading shops: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  double _calculateDistance(double shopLat, double shopLng) {
    if (widget.userLat == null || widget.userLng == null) return 0;
    double distance = Geolocator.distanceBetween(
      widget.userLat!,
      widget.userLng!,
      shopLat,
      shopLng,
    );
    return distance / 1000;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Shops Near You",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            "Trusted stores around your location",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 12),

          if (isLoading)
            const Center(child: CircularProgressIndicator())
          else if (shops.isEmpty)
            const Center(child: Text("No shops found"))
          else
            SizedBox(
              height: 235, // Further reduced
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: shops.length,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  final shop = shops[index];
                  double? distance;
                  if (widget.userLat != null && widget.userLng != null) {
                    distance = _calculateDistance(
                      double.tryParse(shop["latitude"]?.toString() ?? "0") ?? 0,
                      double.tryParse(shop["longitude"]?.toString() ?? "0") ?? 0,
                    );
                  }
                  return Container(
                    width: 220,
                    margin: const EdgeInsets.only(right: 12),
                    child: _ShopCard(
                      shop: shop,
                      distance: distance,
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

class _ShopCard extends StatelessWidget {
  final dynamic shop;
  final double? distance;

  const _ShopCard({
    required this.shop,
    this.distance,
  });

  String getImageUrl() {
    if (shop["shopImage"] != null && shop["shopImage"].toString().isNotEmpty) {
      String img = shop["shopImage"].toString();
      if (img.startsWith('http')) {
        return img;
      } else if (img.startsWith('/')) {
        return "${AppConfig.baseUrl}$img";
      } else {
        return "${AppConfig.baseUrl}/$img";
      }
    }
    return "";
  }

  bool isNetworkImage() {
    return getImageUrl().startsWith('http');
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = getImageUrl();
    final hasImage = imageUrl.isNotEmpty;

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
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Shop Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: hasImage && isNetworkImage()
                  ? Image.network(
                      imageUrl,
                      height: 110, // Reduced to 110
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 110,
                          width: double.infinity,
                          color: Colors.grey[200],
                          child: const Icon(Icons.store, size: 30, color: Colors.grey),
                        );
                      },
                    )
                  : Container(
                      height: 110,
                      width: double.infinity,
                      color: Colors.grey[200],
                      child: const Icon(Icons.store, size: 30, color: Colors.grey),
                    ),
            ),
            
            // Shop Details
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Shop Name
                  Text(
                    shop["shopName"] ?? shop["name"] ?? "Local Shop",
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  
                  // Shop Address - Single line only
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Icon(Icons.location_on, size: 10, color: Colors.grey),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          shop["address"] ?? "Mangalore",
                          style: const TextStyle(
                            fontSize: 9,
                            color: Colors.grey,
                          ),
                          maxLines: 1, // Changed to 1 line only
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  
                  // Distance
                  if (distance != null && distance! > 0)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        "${distance!.toStringAsFixed(1)} km away",
                        style: const TextStyle(
                          fontSize: 9,
                          color: Colors.blue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  
                  const SizedBox(height: 4),
                  
                  // Rating Row
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.star, size: 8, color: Colors.white),
                            const SizedBox(width: 1),
                            Text(
                              shop["rating"]?.toString() ?? "4.5",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 9,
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
                          fontSize: 9,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 6),
                  
                  // View Shop Button
                  SizedBox(
                    width: double.infinity,
                    height: 26,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ShopProductsPage(shop: shop),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text(
                        "Shop",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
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