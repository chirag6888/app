import 'package:flutter/material.dart';
import '../data/cart_data.dart';
import '../data/wishlist_data.dart';
import '../widgets/app_bottom_navigation.dart';

class AllProductsFilteredPage extends StatelessWidget {
  final String selectedCategory;
  final List<Map<String, dynamic>> allProducts;

  const AllProductsFilteredPage({
    super.key,
    required this.selectedCategory,
    required this.allProducts,
  });

  List<Map<String, dynamic>> get filteredProducts {
    if (selectedCategory == "All") return allProducts;

    return allProducts.where((product) {
      switch (selectedCategory) {
        case "Electronics":
          return product["name"]
              .toString()
              .toLowerCase()
              .contains("headphone") ||
              product["shop"]
                  .toString()
                  .toLowerCase()
                  .contains("digital");
        case "Beauty":
          return product["shop"]
              .toString()
              .toLowerCase()
              .contains("pharmacy");
        case "Decor":
          return product["shop"]
              .toString()
              .toLowerCase()
              .contains("decor");
        case "Kids":
          return product["name"]
              .toString()
              .toLowerCase()
              .contains("toy");
        default:
          return true;
      }
    }).toList();
  }

  void _openCategory(
      BuildContext context, String category) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => AllProductsFilteredPage(
          selectedCategory: category,
          allProducts: allProducts,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(selectedCategory),
      ),

      body: Column(
        children: [
          // 🔹 CATEGORY BAR
          SizedBox(
            height: 70,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding:
                  const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _CategoryItem(
                  label: "All",
                  icon: Icons.category,
                  isSelected: selectedCategory == "All",
                  onTap: () => _openCategory(context, "All"),
                ),
                _CategoryItem(
                  label: "Electronics",
                  icon: Icons.headphones,
                  isSelected:
                      selectedCategory == "Electronics",
                  onTap: () =>
                      _openCategory(context, "Electronics"),
                ),
                _CategoryItem(
                  label: "Beauty",
                  icon: Icons.brush,
                  isSelected:
                      selectedCategory == "Beauty",
                  onTap: () =>
                      _openCategory(context, "Beauty"),
                ),
                _CategoryItem(
                  label: "Decor",
                  icon: Icons.chair_alt,
                  isSelected:
                      selectedCategory == "Decor",
                  onTap: () =>
                      _openCategory(context, "Decor"),
                ),
                _CategoryItem(
                  label: "Kids",
                  icon: Icons.child_care,
                  isSelected:
                      selectedCategory == "Kids",
                  onTap: () =>
                      _openCategory(context, "Kids"),
                ),
              ],
            ),
          ),

          // 🔹 PRODUCT GRID
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredProducts.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.60,
              ),
              itemBuilder: (context, index) {
                final product =
                    filteredProducts[index];
                return _ProductCard(product: product);
              },
            ),
          ),
        ],
      ),

      bottomNavigationBar:
          const AppBottomNavigation(currentIndex: 2),
    );
  }
}

// ================= CATEGORY ITEM =================

class _CategoryItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryItem({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin:
            const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.symmetric(
            horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color:
              isSelected ? Colors.black : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                color: isSelected
                    ? Colors.white
                    : Colors.black),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: isSelected
                    ? Colors.white
                    : Colors.black,
                fontWeight: isSelected
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= PRODUCT CARD =================

class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;

  const _ProductCard({required this.product});

  bool _isWishlisted() {
    return wishlist.any(
        (item) => item["name"] == product["name"]);
  }

  @override
  Widget build(BuildContext context) {
    final isWishlisted = _isWishlisted();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                Image.asset(
                  product["image"],
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    icon: Icon(
                      isWishlisted
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: isWishlisted
                          ? Colors.red
                          : Colors.white,
                    ),
                    onPressed: () {
                      isWishlisted
                          ? wishlist.removeWhere((i) =>
                              i["name"] ==
                              product["name"])
                          : wishlist.add(product);
                      (context as Element)
                          .markNeedsBuild();
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 6,
            child: Padding(
              padding:
                  const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    product["name"],
                    maxLines: 2,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight:
                            FontWeight.bold),
                  ),
                  const Spacer(),
                  Text(
                    "₹ ${product["price"]}",
                    style: const TextStyle(
                        fontWeight:
                            FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: double.infinity,
                    height: 32,
                    child: OutlinedButton(
                      onPressed: () {
                        cart.add({
                          ...product,
                          "qty": 1
                        });
                      },
                      child:
                          const Text("ADD TO CART"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
