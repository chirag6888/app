import 'package:flutter/material.dart';
import '../data/wishlist_data.dart';
import '../data/cart_data.dart';
import '../widgets/app_bottom_navigation.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Wishlist"),
      ),

      body: wishlist.isEmpty
          ? const Center(
              child: Text(
                "Your wishlist is empty ❤️",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: wishlist.length,
              itemBuilder: (context, index) {
                final product = wishlist[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Image.asset(
                      product["image"],
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(product["name"]),
                    subtitle: Text("₹ ${product["price"]}"),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.shopping_cart,
                        color: Colors.green,
                      ),
                      onPressed: () {
                        cart.add({
                          ...product,
                          "qty": 1,
                        });

                        wishlist.removeAt(index);

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Moved to cart successfully",
                            ),
                          ),
                        );

                        setState(() {});
                      },
                    ),
                  ),
                );
              },
            ),

      // ✅ SAME BOTTOM NAVIGATION AS HOME
      bottomNavigationBar: const AppBottomNavigation(currentIndex: 0),
    );
  }
}
