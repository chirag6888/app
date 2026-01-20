import 'package:flutter/material.dart';
import '../widgets/side_menu.dart';
import '../widgets/search_bar_section.dart';
import '../widgets/banner_slider.dart';
import '../widgets/trust_bar.dart';
import '../widgets/top_brands_section.dart';
import '../widgets/top_categories_section.dart';
import '../widgets/mid_banner_slider.dart';
import '../widgets/featured_categories_section.dart';
import '../widgets/hot_selling_section.dart';
import '../widgets/footer.dart';
import 'profile_page.dart';
import 'cart_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 217, 204, 204),
        elevation: 0,
        title: const Text("Vyoma", style: TextStyle(color: Colors.black)),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black),
            onPressed: () {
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
            TopCategoriesSection(),
            MidBannerSlider(),
            FeaturedCategoriesSection(),
            SizedBox(height: 24),
            HotSellingSection(),
            SizedBox(height: 32),
            VyomaFooter(),
          ],
        ),
      ),
     bottomNavigationBar: Container(
  decoration: const BoxDecoration(
    color: Colors.black,
    boxShadow: [
      BoxShadow(
        color: Colors.black26,
        blurRadius: 10,
        offset: Offset(0, -2),
      ),
    ],
  ),
  child: BottomNavigationBar(
    currentIndex: _currentIndex,
    type: BottomNavigationBarType.fixed,
    backgroundColor: Colors.black,
    selectedItemColor: Colors.white,
    unselectedItemColor: Colors.white70,
    showSelectedLabels: true,
    showUnselectedLabels: true,
    onTap: (index) {
      setState(() => _currentIndex = index);

      if (index == 3) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProfilePage()),
        );
      }
    },
    items: [
      _animatedItem(
        icon: Icons.home_outlined,
        activeIcon: Icons.home,
        label: "Home",
        index: 0,
      ),
      _animatedItem(
        icon: Icons.search,
        activeIcon: Icons.search,
        label: "Search",
        index: 1,
      ),
      _animatedItem(
        icon: Icons.storefront_outlined,
        activeIcon: Icons.storefront,
        label: "Products",
        index: 2,
      ),
      _animatedItem(
        icon: Icons.person_outline,
        activeIcon: Icons.person,
        label: "Profile",
        index: 3,
      ),
    ],
  ),
),

    );
  }
}
