import 'package:flutter/material.dart';
import '../services/user_api_service.dart';
import '../pages/category_products_page.dart';
import '../config/app_config.dart';

class FeaturedCategoriesSection extends StatefulWidget {
  const FeaturedCategoriesSection({super.key});

  @override
  State<FeaturedCategoriesSection> createState() => _FeaturedCategoriesSectionState();
}

class _FeaturedCategoriesSectionState extends State<FeaturedCategoriesSection> {
  List<Map<String, dynamic>> categories = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  Future<void> loadCategories() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      // Get ALL categories from backend
      final allCategories = await UserApiService.getAllCategories();
      print("📦 Total categories from API: ${allCategories.length}");
      
      if (allCategories.isEmpty) {
        print("❌ No categories returned from API");
        setState(() {
          errorMessage = 'No categories found. Please add categories in vendor app.';
          isLoading = false;
        });
        return;
      }
      
      // Get all products to count per category
      final allProducts = await UserApiService.getAllProducts();
      print("📦 Total products from API: ${allProducts.length}");
      
      // Create a map of category ID to product count
      Map<String, int> productCountByCategory = {};
      for (var product in allProducts) {
        String categoryId = product["category"]?.toString() ?? "";
        if (categoryId.isNotEmpty) {
          productCountByCategory[categoryId] = (productCountByCategory[categoryId] ?? 0) + 1;
        }
      }
      
      print("📦 Categories with products: ${productCountByCategory.keys.length}");
      
      // Format ALL categories
      final List<Map<String, dynamic>> formattedCategories = [];
      
      for (var cat in allCategories) {
        String categoryId = cat["_id"]?.toString() ?? "";
        String categoryName = cat["name"]?.toString() ?? "Unknown";
        int productCount = productCountByCategory[categoryId] ?? 0;
        
        print("Processing: $categoryName - Products: $productCount - ID: $categoryId");
        
        // Get category image
        String catImage = "assets/featured/general.jpg";
        
        // Try to get image from category data
        if (cat["image"] != null && cat["image"].toString().isNotEmpty) {
          String img = cat["image"].toString();
          if (img.startsWith('http')) {
            catImage = img;
          } else if (img.startsWith('/')) {
            catImage = "${AppConfig.baseUrl}$img";
          } else {
            catImage = "${AppConfig.baseUrl}/uploads/$img";
          }
        } else {
          // Assign default images based on category name
          String catName = categoryName.toLowerCase();
          if (catName.contains("electronic")) {
            catImage = "assets/featured/electronic.jpg";
          } else if (catName.contains("food") || catName.contains("beverage")) {
            catImage = "assets/featured/foods.jpg";
          } else if (catName.contains("book") || catName.contains("stationary")) {
            catImage = "assets/featured/stationary.jpg";
          } else if (catName.contains("cloth")) {
            catImage = "assets/featured/clothing.jpg";
          } else if (catName.contains("pharmacy") || catName.contains("medical")) {
            catImage = "assets/featured/pharmacy.jpg";
          } else if (catName.contains("spice")) {
            catImage = "assets/featured/spice.jpg";
          } else if (catName.contains("grocery")) {
            catImage = "assets/featured/local.jpg";
          }
        }
        
        formattedCategories.add({
          "id": categoryId,
          "name": categoryName,
          "image": catImage,
          "productCount": productCount,
          "subtitle": productCount > 0 
              ? "$productCount ${productCount == 1 ? 'Product' : 'Products'}" 
              : "Coming Soon",
        });
      }
      
      print("✅ Total formatted categories: ${formattedCategories.length}");
      
      setState(() {
        categories = formattedCategories;
        isLoading = false;
      });
      
    } catch (e) {
      print("❌ Error loading categories: $e");
      setState(() {
        errorMessage = 'Error loading categories: $e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Featured Categories",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Center(child: CircularProgressIndicator()),
          ],
        ),
      );
    }

    if (errorMessage.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Featured Categories",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Center(
              child: Column(
                children: [
                  Icon(Icons.error_outline, size: 50, color: Colors.red[400]),
                  const SizedBox(height: 8),
                  Text(
                    errorMessage,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: loadCategories,
                    child: const Text("Retry"),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    if (categories.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Featured Categories",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Center(
              child: Column(
                children: [
                  Icon(Icons.category, size: 50, color: Colors.grey[400]),
                  const SizedBox(height: 8),
                  Text(
                    "No categories found.\nPlease add categories in vendor app.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: loadCategories,
                    child: const Text("Refresh"),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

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
            itemCount: categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 0.95,
            ),
            itemBuilder: (context, index) {
              final category = categories[index];
              final isNetworkImage = category["image"].toString().startsWith('http');
              
              return GestureDetector(
                onTap: () {
                  if (category["productCount"] > 0) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CategoryProductsPage(
                          category: category["name"],
                          categoryId: category["id"],
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("No products available in ${category["name"]} yet"),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  }
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    children: [
                      // IMAGE
                      Positioned.fill(
                        child: isNetworkImage
                            ? Image.network(
                                category["image"],
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: Colors.grey[800],
                                    child: const Icon(Icons.category, size: 50, color: Colors.white54),
                                  );
                                },
                              )
                            : Image.asset(
                                category["image"],
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: Colors.grey[800],
                                    child: const Icon(Icons.category, size: 50, color: Colors.white54),
                                  );
                                },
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
                              category["name"],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              category["subtitle"],
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                            const Spacer(),
                            Container(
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
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}