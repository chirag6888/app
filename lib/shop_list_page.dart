import 'package:flutter/material.dart';

class ShopListPage extends StatelessWidget {
  final String shopType;

  const ShopListPage({super.key, required this.shopType});

  List<Map<String, dynamic>> getShops() {
    if (shopType == "Cafe") {
      return [
        {
          "name": "Cafe Aroma",
          "desc": "Fresh coffee & snacks",
          "rating": 4.5,
          "location": "Bendoorwell, Mangalore",
        },
        {
          "name": "Brew Hub",
          "desc": "Best espresso & desserts",
          "rating": 4.3,
          "location": "Hampankatta, Mangalore",
        },
        {
          "name": "Mocha Street",
          "desc": "Cozy cafe with WiFi",
          "rating": 4.6,
          "location": "Kadri, Mangalore",
        },
      ];
    }

    if (shopType == "Pharmacy") {
      return [
        {
          "name": "Apollo Pharmacy",
          "desc": "Medicines & healthcare",
          "rating": 4.4,
          "location": "Bejai, Mangalore",
        },
        {
          "name": "MedPlus",
          "desc": "24x7 Medical Store",
          "rating": 4.2,
          "location": "Surathkal",
        },
      ];
    }

    if (shopType == "resturant") {
      return [
        {
          "name": "GiriManja’s",
          "desc": "Authentic Mangalorean food",
          "rating": 4.7,
          "location": "Car Street",
        },
        {
          "name": "Machali",
          "desc": "Seafood Speciality",
          "rating": 4.6,
          "location": "Ballalbagh",
        },
      ];
    }

    // Default shops
    return [
      {
        "name": "$shopType Store 1",
        "desc": "Trusted local shop",
        "rating": 4.2,
        "location": "Mangalore",
      },
      {
        "name": "$shopType Store 2",
        "desc": "Best service guaranteed",
        "rating": 4.1,
        "location": "Mangalore",
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    final shops = getShops();

    return Scaffold(
      appBar: AppBar(
        title: Text("$shopType Near Mangalore"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: shops.length,
        itemBuilder: (context, index) {
          final shop = shops[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  shop["name"],
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  shop["desc"],
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 18),
                    const SizedBox(width: 4),
                    Text("${shop["rating"]}"),
                    const Spacer(),
                    const Icon(Icons.location_on,
                        size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      shop["location"],
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
