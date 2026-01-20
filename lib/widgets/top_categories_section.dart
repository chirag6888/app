import 'package:flutter/material.dart';

class TopCategoriesSection extends StatelessWidget {
  const TopCategoriesSection({super.key});

  final List<Map<String, String>> categories = const [
    {"name": "Implant Prosthetics", "image": "assets/categories/image.jpg"},
    {"name": "Airotors", "image": "assets/categories/image1.jpg"},
    {"name": "Composite", "image": "assets/categories/rexona.jpg"},
    {"name": "Intra Oral Camera", "image": "assets/categories/image3.jpg"},
    {"name": "Endomotors", "image": "assets/categories/image4.jpg"},
    {"name": "Autoclave", "image": "assets/categories/image5.jpg"},
    {"name": "Rotary Files", "image": "assets/categories/boat.jpg"},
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
              Text("Top Categories",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Spacer(),
              Text("View All", style: TextStyle(color: Colors.blue)),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 190,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final item = categories[index];
                return Column(
                  children: [
                    Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          item["image"]!,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: 140,
                      child: Text(
                        item["name"]!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
