import 'package:flutter/material.dart';
import '../widgets/search_bar_section.dart';
import '../widgets/banner_slider.dart';
import '../widgets/trust_bar.dart';
import '../widgets/top_brands_section.dart';
import '../widgets/mid_banner_slider.dart';
import '../widgets/featured_categories_section.dart';
import '../widgets/hot_selling_section.dart';
import '../widgets/footer.dart';
import '../widgets/recommended_section.dart';
import '../widgets/shops_near_you_section.dart';
import '../widgets/fast_delivery_banner.dart';
import '../widgets/animated_cart.dart';
import '../widgets/whats_on_your_mind_section.dart';
import '../widgets/app_bottom_navigation.dart';
import '../pages/wishlist_page.dart';
import 'cart_page.dart';
import '../data/cart_data.dart';
import '../data/wishlist_data.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 📍 MANUAL LOCATION STATE
  String _selectedLocation = "Pumpwell, Mangaluru";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 16,

        // 📍 LOCATION BAR
        title: GestureDetector(
          onTap: _openLocationSheet,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.location_on, color: Colors.red, size: 20),
                  SizedBox(width: 4),
                  Text(
                    "Home",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.keyboard_arrow_down, color: Colors.black),
                ],
              ),
              Text(
                _selectedLocation,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),

        // ❤️ Wishlist + 🛒 Cart
        actions: [
          // ❤️ Wishlist
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.favorite_border, color: Colors.black),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WishlistPage(),
                    ),
                  ).then((_) => setState(() {}));
                },
              ),
              if (wishlist.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      wishlist.length.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),

          // 🛒 Cart icon
          AnimatedCartIcon(
            itemCount: cart.length,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartPage()),
              );
            },
          ),
        ],
      ),

      body: const SingleChildScrollView(
        child: Column(
          children: [
            SearchBarSection(),
            BannerSlider(),
            TrustBar(),
            SizedBox(height: 20),
            TopBrandsSection(),
            ShopsNearYouSection(),
            SizedBox(height: 24),
            MidBannerSlider(),
            FeaturedCategoriesSection(),
            SizedBox(height: 24),
            HotSellingSection(),
            SizedBox(height: 32),
            RecommendedSection(),
            SizedBox(height: 32),
            WhatsOnYourMindSection(),
            SizedBox(height: 24),
            FastDeliveryBanner(),
            SizedBox(height: 32),
            VyomaFooter(),
          ],
        ),
      ),

      // ✅ COMMON BOTTOM NAVIGATION
      bottomNavigationBar: const AppBottomNavigation(currentIndex: 0),
    );
  }

  // 📍 LOCATION BOTTOM SHEET
  void _openLocationSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Select location",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              _locationTile("Pumpwell, Mangaluru"),
              _locationTile("Hampankatta, Mangaluru"),
              _locationTile("Surathkal"),
              _locationTile("Kadri"),
              _locationTile("Kankanady"),
            ],
          ),
        );
      },
    );
  }

  Widget _locationTile(String location) {
    return ListTile(
      leading: const Icon(Icons.location_on_outlined),
      title: Text(location),
      onTap: () {
        setState(() {
          _selectedLocation = location;
        });
        Navigator.pop(context);
      },
    );
  }
}
