import 'package:flutter/material.dart';

class CategoryProductsPage extends StatelessWidget {
  final String category;

  const CategoryProductsPage({super.key, required this.category});

  List<Map<String, dynamic>> getProducts() {
    switch (category) {
      case "Spices":
        return [
          {
            "name": "Red Chilli Powder",
            "price": 180,
            "image": "assets/products/image1.jpg",
            "shop": "Spice World",
            "location": "Mangalore"
          },
          {
            "name": "Turmeric Powder",
            "price": 120,
            "image": "assets/products/image2.jpg",
            "shop": "Local Mart",
            "location": "Kadri"
          },
        ];

      case "Electronic Brands& Devices":
        return [
          {
            "name": "Bluetooth Speaker",
            "price": 1999,
            "image": "assets/products/image3.jpg",
            "shop": "Electro Hub",
            "location": "Bendoor"
          },
        ];

      case "Pharmacy Products":
        return [
          {
            "name": "Paracetamol Tablets",
            "price": 45,
            "image": "assets/products/image4.jpg",
            "shop": "Apollo Pharmacy",
            "location": "Mangalore"
          },
        ];

      case "Stationary Products":
        return [
          {
            "name": "Notebook Pack",
            "price": 150,
            "image": "assets/products/image5.jpg",
            "shop": "Book Point",
            "location": "Surathkal"
          },
        ];

      case "General stores":
        return [
          {
            "name": "Rice 5kg",
            "price": 450,
            "image": "assets/products/image6.jpg",
            "shop": "General Store",
            "location": "Ullal"
          },
        ];

      case "Food and Beverages":
        return [
          {
            "name": "Fresh Juice",
            "price": 80,
            "image": "assets/products/image7.jpg",
            "shop": "Juice Corner",
            "location": "Hampankatta"
          },
        ];

      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final products = getProducts();

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      p["image"],
                      width: 90,
                      height: 90,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          p["name"],
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text("Shop: ${p["shop"]}"),
                        Text("Location: ${p["location"]}"),
                        const SizedBox(height: 6),
                        Text(
                          "₹ ${p["price"]}",
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      cart.add(p["name"]);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Added to cart")),
                      );
                    },
                    child: const Text("Add"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
