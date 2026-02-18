import 'package:flutter/material.dart';
import '../pages/category_products_page.dart';

class FeaturedCategoriesSection extends StatelessWidget {
  const FeaturedCategoriesSection({super.key});

  final List<Map<String, String>> items = const [
    {
      "title": "Spices",
      "subtitle": "Chili Powder, Mustard Seeds, Asafoetida (Hing)& more",
      "image": "assets/featured/spice.jpg"
    },
    {
      "title": "Electronic Brands& Devices",
      "subtitle": "Phoness, laptops & More",
      "image": "assets/featured/electronic.jpg"
    },
    {
      "title": "Pharmacy Products",
      "subtitle": "Tablets, Drugs, secrum & More",
      "image": "assets/featured/pharmacy.jpg"
    },
    {
      "title": "Stationary Products",
      "subtitle": "Pens, Books, Many & More",
      "image": "assets/featured/stationary.jpg"
    },
    {
      "title": "General stores",
      "subtitle": "Grains, Milks, Medit & More",
      "image": "assets/featured/local.jpg"
    },
    {
      "title": "Food and Beverages",
      "subtitle": "Juices , Many More",
      "image": "assets/featured/foods.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Featured Categories",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 0.95,
            ),
            itemBuilder: (context, index) {
              final item = items[index];

              return ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  children: [
                    // IMAGE
                    Positioned.fill(
                      child: Image.asset(
                        item["image"]!,
                        fit: BoxFit.cover,
                      ),
                    ),

                    // GRADIENT
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              Colors.black.withOpacity(0.85),
                              Colors.black.withOpacity(0.2),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // CONTENT
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item["title"]!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item["subtitle"]!,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                          const Spacer(),

                          // ✅ SHOP NOW BUTTON (WORKING)
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => CategoryProductsPage(
                                    category: item["title"]!,
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: const Text(
                                "SHOP NOW",
                                style: TextStyle(
                                  fontSize: 11,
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
              );
            },
          ),
        ],
      ),
    );
  }
}
