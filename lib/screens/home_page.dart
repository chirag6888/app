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
        backgroundColor: Colors.white,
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
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) {
          setState(() => _currentIndex = i);
          if (i == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: "Products"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
