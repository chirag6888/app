import 'package:flutter/material.dart';
import '../pages/shop_list_page.dart';

class TopBrandsSection extends StatelessWidget {
  const TopBrandsSection({super.key});

  final List<Map<String, String>> brands = const [
    {"name": "Cafe", "logo": "assets/brands/cafe.jpg"},
    {"name": "Coffee shop", "logo": "assets/brands/coffee.jpg"},
    {"name": "hotels", "logo": "assets/brands/hotel.jpg"},
    {"name": "resturant", "logo": "assets/brands/hotel2.jpg"},
    {"name": "local shop", "logo": "assets/brands/local.jpg"},
    {"name": "Pharmacy", "logo": "assets/brands/medical.jpg"},
    {"name": "Spare shops", "logo": "assets/brands/spare.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text("Top Shops ✨",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Spacer(),
              Text("View All", style: TextStyle(color: Colors.blue)),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: brands.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final brand = brands[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ShopListPage(shopType: brand["name"]!),
                      ),
                    );
                  },
                  child: Column(
                    children: [
                      Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(
                            brand["logo"]!,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: 140,
                        child: Text(
                          brand["name"]!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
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
