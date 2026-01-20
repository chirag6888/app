import 'package:flutter/material.dart';

class ShopListPage extends StatelessWidget {
  final String shopType;

  const ShopListPage({super.key, required this.shopType});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> shops = [
      {"name": "$shopType Store 1", "image": "assets/brands/shop1.jpg"},
      {"name": "$shopType Store 2", "image": "assets/brands/shop2.jpg"},
      {"name": "$shopType Store 3", "image": "assets/brands/shop3.jpg"},
      {"name": "$shopType Store 4", "image": "assets/brands/shop4.jpg"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("$shopType Shops"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: shops.length,
        itemBuilder: (context, index) {
          final shop = shops[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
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
            child: Row(
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.horizontal(left: Radius.circular(16)),
                  child: Image.asset(
                    shop["image"]!,
                    width: 110,
                    height: 110,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          shop["name"]!,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "Open • Free Delivery",
                          style: TextStyle(color: Colors.green),
                        ),
                      ],
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(right: 12),
                  child: Icon(Icons.arrow_forward_ios, size: 16),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
