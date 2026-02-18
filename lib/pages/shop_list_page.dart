import 'package:flutter/material.dart';
import '../widgets/app_bottom_navigation.dart';
import '../pages/shop_products_page.dart';

class ShopListPage extends StatelessWidget {
  final String shopType;

  const ShopListPage({super.key, required this.shopType});

  // ================= ALL SHOPS DATA =================
  static final List<Map<String, dynamic>> shops = [

    // ================= CAFES =================
    {
      "name": "Cafe Mocha",
      "type": "cafe",
      "image": "assets/shops/coffee.jpg",
      "rating": 4.5,
      "details": "Coffee • Snacks • Beverages",
      "location": "Hampankatta, Mangalore",
    },
    {
      "name": "Cafe 7 Beans",
      "type": "cafe",
      "image": "assets/shops/general.jpg",
      "rating": 4.3,
      "details": "Premium Coffee",
      "location": "Kadri, Mangalore",
    },
    {
      "name": "Cafe Latte",
      "type": "cafe",
      "image": "assets/shops/hotel2.jpg",
      "rating": 4.4,
      "details": "Coffee & Desserts",
      "location": "Balmatta, Mangalore",
    },
    {
      "name": "Urban Cafe",
      "type": "cafe",
      "image": "assets/shops/tea.jpg",
      "rating": 4.2,
      "details": "Fast Snacks & Coffee",
      "location": "Bejai, Mangalore",
    },
    {
      "name": "Cafe Chill",
      "type": "cafe",
      "image": "assets/shops/tea shop.jpg",
      "rating": 4.1,
      "details": "Relax & Refresh",
      "location": "Surathkal, Mangalore",
    },

    // ================= COFFEE SHOPS =================
    {
      "name": "Coffee Day",
      "type": "coffee shop",
      "image": "assets/shops/coffee.jpg",
      "rating": 4.4,
      "details": "Premium Coffee",
      "location": "Forum Mall, Mangalore",
    },
    {
      "name": "Bean Street",
      "type": "coffee shop",
      "image": "assets/shops/coffee.jpg",
      "rating": 4.3,
      "details": "Filter Coffee",
      "location": "Kadri, Mangalore",
    },
    {
      "name": "Brew Bros",
      "type": "coffee shop",
      "image": "assets/shops/coffee.jpg",
      "rating": 4.2,
      "details": "Cold Brew",
      "location": "Balmatta, Mangalore",
    },
    {
      "name": "Daily Brew",
      "type": "coffee shop",
      "image": "assets/shops/coffee.jpg",
      "rating": 4.1,
      "details": "Fresh Coffee",
      "location": "Hampankatta, Mangalore",
    },
    {
      "name": "Coffee Corner",
      "type": "coffee shop",
      "image": "assets/shops/coffee.jpg",
      "rating": 4.0,
      "details": "Quick Coffee",
      "location": "Bejai, Mangalore",
    },

    // ================= HOTELS =================
    {
      "name": "Ocean Pearl Hotel",
      "type": "hotel",
      "image": "assets/shops/hotel2.jpg",
      "rating": 4.7,
      "details": "Luxury Stay",
      "location": "Kodialbail, Mangalore",
    },
    {
      "name": "Goldfinch Hotel",
      "type": "hotel",
      "image": "assets/shops/hotel2.jpg",
      "rating": 4.6,
      "details": "Comfort Stay",
      "location": "Bejai, Mangalore",
    },
    {
      "name": "Deepa Comforts",
      "type": "hotel",
      "image": "assets/shops/hotel2.jpg",
      "rating": 4.5,
      "details": "Business Hotel",
      "location": "Hampankatta, Mangalore",
    },
    {
      "name": "Hotel Poonja",
      "type": "hotel",
      "image": "assets/shops/hotel2.jpg",
      "rating": 4.4,
      "details": "Affordable Stay",
      "location": "Balmatta, Mangalore",
    },
    {
      "name": "Avatar Hotel",
      "type": "hotel",
      "image": "assets/shops/hotel2.jpg",
      "rating": 4.3,
      "details": "Modern Rooms",
      "location": "Kadri, Mangalore",
    },

    // ================= RESTAURANTS =================
    {
      "name": "Spicy Kitchen",
      "type": "restaurant",
      "image": "assets/shops/coffee.jpg",
      "rating": 4.6,
      "details": "Indian Cuisine",
      "location": "Balmatta, Mangalore",
    },
    {
      "name": "Shetty Lunch Home",
      "type": "restaurant",
      "image": "assets/shops/general.jpg",
      "rating": 4.7,
      "details": "Seafood",
      "location": "Hampankatta, Mangalore",
    },
    {
      "name": "Gajalee",
      "type": "restaurant",
      "image": "assets/shops/hotel2.jpg",
      "rating": 4.8,
      "details": "Coastal Food",
      "location": "Bejai, Mangalore",
    },
    {
      "name": "Machali",
      "type": "restaurant",
      "image": "assets/shops/tea.jpg",
      "rating": 4.6,
      "details": "Fish Meals",
      "location": "Kodialbail, Mangalore",
    },
    {
      "name": "Village Restaurant",
      "type": "restaurant",
      "image": "assets/shops/tea shop.jpg",
      "rating": 4.4,
      "details": "Traditional Food",
      "location": "Surathkal, Mangalore",
    },

    // ================= LOCAL SHOPS =================
    {
      "name": "Sri Lakshmi Stores",
      "type": "local shop",
      "image": "assets/shops/general.jpg",
      "rating": 4.6,
      "details": "Groceries",
      "location": "Hampankatta, Mangalore",
    },
    {
      "name": "Daily Needs",
      "type": "local shop",
      "image": "assets/shops/general.jpg",
      "rating": 4.5,
      "details": "Daily Items",
      "location": "Balmatta, Mangalore",
    },
    {
      "name": "Udupi Stores",
      "type": "local shop",
      "image": "assets/shops/general.jpg",
      "rating": 4.4,
      "details": "Provisions",
      "location": "Surathkal, Mangalore",
    },
    {
      "name": "Fresh Basket",
      "type": "local shop",
      "image": "assets/shops/general.jpg",
      "rating": 4.3,
      "details": "Vegetables",
      "location": "Kadri, Mangalore",
    },
    {
      "name": "City Mart",
      "type": "local shop",
      "image": "assets/shops/general.jpg",
      "rating": 4.2,
      "details": "Supermarket",
      "location": "Bejai, Mangalore",
    },

    // ================= PHARMACY =================
    {
      "name": "Apollo Pharmacy",
      "type": "pharmacy",
      "image": "assets/shops/coffee.jpg",
      "rating": 4.5,
      "details": "Medicines",
      "location": "Bejai, Mangalore",
    },
    {
      "name": "MedPlus",
      "type": "pharmacy",
      "image": "assets/shops/general.jpg",
      "rating": 4.4,
      "details": "Healthcare",
      "location": "Surathkal, Mangalore",
    },
    {
      "name": "Wellness Forever",
      "type": "pharmacy",
      "image": "assets/shops/hotel2.jpg",
      "rating": 4.3,
      "details": "Wellness",
      "location": "Kadri, Mangalore",
    },
    {
      "name": "Netmeds Store",
      "type": "pharmacy",
      "image": "assets/shops/tea.jpg",
      "rating": 4.2,
      "details": "Medicines",
      "location": "Balmatta, Mangalore",
    },
    {
      "name": "City Pharmacy",
      "type": "pharmacy",
      "image": "assets/shops/tea shop.jpg",
      "rating": 4.1,
      "details": "Prescriptions",
      "location": "Hampankatta, Mangalore",
    },

    // ================= SPARE SHOPS =================
    {
      "name": "Auto Spare Hub",
      "type": "Spare shops",
      "image": "assets/shops/coffee.jpg",
      "rating": 4.3,
      "details": "Car & Bike Parts",
      "location": "Surathkal, Mangalore",
    },
    {
      "name": "Speed Auto Parts",
      "type": "Spare shops",
      "image": "assets/shops/general.jpg",
      "rating": 4.4,
      "details": "Accessories",
      "location": "Kadri, Mangalore",
    },
    {
      "name": "City Auto Spares",
      "type": "Spare shops",
      "image": "assets/shops/hotel2.jpg",
      "rating": 4.2,
      "details": "Two Wheelers",
      "location": "Balmatta, Mangalore",
    },
    {
      "name": "Motor Care",
      "type": "Spare shops",
      "image": "assets/shops/tea.jpg",
      "rating": 4.1,
      "details": "Car Spares",
      "location": "Bejai, Mangalore",
    },
    {
      "name": "Wheel Zone",
      "type": "Spare shops",
      "image": "assets/shops/tea shop.jpg",
      "rating": 4.0,
      "details": "Tyres",
      "location": "Hampankatta, Mangalore",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final normalized = shopType.toLowerCase();

    final filteredShops = shops
        .where((s) => s["type"].toString().toLowerCase() == normalized)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text("$shopType Shops")),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: filteredShops.length,
        separatorBuilder: (_, __) => const SizedBox(height: 20),
        itemBuilder: (context, index) {
          final shop = filteredShops[index];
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

// ================= SHOP CARD =================

class _AnimatedShopCard extends StatelessWidget {
  final Map<String, dynamic> shop;

  const _AnimatedShopCard({required this.shop});

  @override
  Widget build(BuildContext context) {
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
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.asset(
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
                  style:
                      const TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.location_on,
                        size: 14, color: Colors.grey),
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
