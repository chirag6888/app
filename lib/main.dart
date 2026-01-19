import 'package:flutter/material.dart';
import 'dart:async';
import 'shop_list_page.dart';
import 'category_products_page.dart';






void main() {
  runApp(const VyomaApp());
}

class VyomaApp extends StatelessWidget {
  const VyomaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "VYOMA",
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
      ),
      home: const SplashScreen(),

    );
  }
}

List<Map<String, dynamic>> cart = [];


// ================== HOME PAGE ==================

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
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartPage()),
              );
            },
          ),
          const SizedBox(width: 16),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: const [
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

      // ✅ BOTTOM NAVIGATION BAR ADDED
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() => _currentIndex = index);

          if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront_outlined),
            activeIcon: Icon(Icons.storefront),
            label: "Products",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

// ================== PROFILE PAGE ==================

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Profile")),
      body: const Center(
        child: Text("User Profile Page",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

// ================== CART PAGE ==================

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Cart")),
     body: cart.isEmpty
    ? const Center(child: Text("Your cart is empty"))
    : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cart.length,
        itemBuilder: (context, index) {
          final item = cart[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.horizontal(
                      left: Radius.circular(16)),
                  child: Image.asset(
                    item["image"],
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item["name"],
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "₹ ${item["price"]}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    cart.removeAt(index);
                    (context as Element).markNeedsBuild();
                  },
                ),
              ],
            ),
          );
        },
      ),

    );
  }
}

// ================== SIDE MENU ==================

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SizedBox(height: 30),
          Text("Home", style: TextStyle(fontSize: 18)),
          SizedBox(height: 20),
          Text("Shops", style: TextStyle(fontSize: 18)),
          SizedBox(height: 20),
          Text("Brands", style: TextStyle(fontSize: 18)),
          SizedBox(height: 20),
          Text("New Arrivals", style: TextStyle(fontSize: 18)),
          SizedBox(height: 20),
          Text("Category", style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}

// ================== SEARCH BAR ==================



class SearchBarSection extends StatefulWidget {
  const SearchBarSection({super.key});

  @override
  State<SearchBarSection> createState() => _SearchBarSectionState();
}

class _SearchBarSectionState extends State<SearchBarSection> {
  bool focused = false;
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      height: 50, // 👈 Bigger like your screenshot
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: focused ? Colors.black26 : Colors.black12,
            blurRadius: focused ? 10 : 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.redAccent, size: 22),
          const SizedBox(width: 10),

          Expanded(
            child: Focus(
              onFocusChange: (hasFocus) => setState(() => focused = hasFocus),
              child: TextField(
                controller: _controller,
                style: const TextStyle(fontSize: 15),
                decoration: InputDecoration(
                  hintText: 'Search "Shops"',
                  hintStyle: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 15,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: const EdgeInsets.only(top: 9), 
                  // 👆 pushes text down inside like your screenshot
                ),
              ),
            ),
          ),

          const VerticalDivider(thickness: 1, color: Colors.black12),

          const SizedBox(width: 8),
          const Icon(Icons.mic, color: Colors.redAccent, size: 22),
        ],
      ),
    );
  }
}


// ================== BANNER SLIDER ==================



class BannerSlider extends StatefulWidget {
  const BannerSlider({super.key});

  @override
  State<BannerSlider> createState() => _BannerSliderState();
}

class _BannerSliderState extends State<BannerSlider> {
  final PageController _controller = PageController();
  int _current = 0;

  final List<String> banners = [
    "assets/banners/banner1.jpg",
    "assets/banners/banner2.jpg",
    "assets/banners/banner3.jpg",
  ];

  @override
  void initState() {
    super.initState();
    _autoSlide();
  }

  void _autoSlide() async {
    while (mounted) {
      await Future.delayed(const Duration(seconds: 3));
      _current = (_current + 1) % banners.length;
      _controller.animateToPage(
        _current,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _controller,
            itemCount: banners.length,
            itemBuilder: (context, index) {
              return Image.asset(
                banners[index],
                fit: BoxFit.cover,
                width: double.infinity,
              );
            },
          ),
        ),
      ),
    );
  }
}


// ================== TRUST BAR ==================

class TrustBar extends StatelessWidget {
  const TrustBar({super.key});

 Widget buildItem(IconData icon, String text) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      CircleAvatar(
        radius: 15,
        backgroundColor: Colors.black,
        child: Icon(icon, color: Colors.white, size: 16),
      ),
      const SizedBox(height:4),
      Text(
        text,
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
      ),
    ],
  );
}


  @override
  Widget build(BuildContext context) {
    return Container(
     margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFE7F5FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          buildItem(Icons.inventory_2_outlined, "20k+Shops"),
          buildItem(Icons.star_outline, "450+Brands"),
          buildItem(Icons.verified, "100%trust"),
          buildItem(Icons.currency_rupee, "Best"),
        ],
      ),
    );
  }
}

// ================== TOP BRANDS ==================

// ================== TOP SHOPS (Fixed UI) ==================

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
          Row(
            children: const [
              Text(
                "Top Shops ✨",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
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
        builder: (_) => ShopListPage(
          shopType: brand["name"]!,
        ),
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
                          fit: BoxFit.cover,          // 👈 SAME as Top Categories
                          width: double.infinity,
                          height: double.infinity,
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
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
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

// ================== TOP CATEGORIES ==================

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
          Row(
            children: const [
              Text(
                "Top Categories",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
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
                      padding: const EdgeInsets.all(0),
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
    width: double.infinity,
    height: double.infinity,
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
// ================== MID BANNER SLIDER ==================

class MidBannerSlider extends StatefulWidget {
  const MidBannerSlider({super.key});

  @override
  State<MidBannerSlider> createState() => _MidBannerSliderState();
}

class _MidBannerSliderState extends State<MidBannerSlider> {
  final PageController _controller = PageController();
  int _current = 0;

  final List<String> banners = [
    "assets/midbanner/banner1.jpg",
    "assets/midbanner/banner2.jpg",
    "assets/midbanner/banner3.jpg",
  ];

  @override
  void initState() {
    super.initState();
    _autoSlide();
  }

  void _autoSlide() async {
    while (mounted) {
      await Future.delayed(const Duration(seconds: 3));
      _current = (_current + 1) % banners.length;
      _controller.animateToPage(
        _current,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _controller,
            itemCount: banners.length,
            itemBuilder: (context, index) {
              return Image.asset(
                banners[index],
                fit: BoxFit.cover,
                width: double.infinity,
              );
            },
          ),
        ),
      ),
    );
  }
}

// ================== FEATURED CATEGORIES ==================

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
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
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
                    Positioned.fill(
                      child: Image.asset(
                        item["image"]!,
                        fit: BoxFit.cover,
                      ),
                    ),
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
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 6),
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
                    )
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
//=================== HOT SELLING ==================
class HotSellingSection extends StatefulWidget {
  const HotSellingSection({super.key});

  @override
  State<HotSellingSection> createState() => _HotSellingSectionState();
}

class _HotSellingSectionState extends State<HotSellingSection>
    with SingleTickerProviderStateMixin {
  final List<Map<String, dynamic>> products = [
    {"name": "Trending Product 1", "price": 499, "image": "assets/products/image1.jpg"},
    {"name": "Trending Product 2", "price": 699, "image": "assets/products/image2.jpg"},
    {"name": "Trending Product 3", "price": 899, "image": "assets/products/image3.jpg"},
    {"name": "Trending Product 4", "price": 999, "image": "assets/products/image4.jpg"},
    {"name": "Trending Product 5", "price": 1299, "image": "assets/products/image5.jpg"},
    {"name": "Trending Product 6", "price": 1499, "image": "assets/products/image6.jpg"},
    {"name": "Trending Product 7", "price": 1699, "image": "assets/products/image7.jpg"},
    {"name": "Trending Product 8", "price": 1899, "image": "assets/products/image8.jpg"},
    {"name": "Trending Product 9", "price": 1999, "image": "assets/products/image9.jpg"},
    {"name": "Trending Product 10", "price": 2199, "image": "assets/products/image10.jpg"},
  ];

  int index = 0;
  bool goNext = true;

  late AnimationController _controller;
  late Animation<double> _frontMove;
  late Animation<double> _backScale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    );

    _frontMove = Tween<double>(begin: 0, end: 240).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _backScale = Tween<double>(begin: 0.94, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  void animateSwap(bool next) async {
    if (_controller.isAnimating) return;

    setState(() => goNext = next);
    await _controller.forward();

    setState(() {
      index = next
          ? (index + 1) % products.length
          : (index - 1 + products.length) % products.length;
    });

    _controller.reset();
  }

  @override
  Widget build(BuildContext context) {
    final front = products[index];
    final back = goNext
        ? products[(index + 1) % products.length]
        : products[(index - 1 + products.length) % products.length];
    final prev = products[(index - 1 + products.length) % products.length];
    final next = products[(index + 1) % products.length];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Text("Hot Selling 🔥",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              Spacer(),
              Text("Swipe", style: TextStyle(color: Colors.blue)),
            ],
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onHorizontalDragEnd: (d) {
              if (d.primaryVelocity == null) return;
              d.primaryVelocity! < 0
                  ? animateSwap(true)
                  : animateSwap(false);
            },
            child: SizedBox(
              height: 470,
              width: double.infinity,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (_, __) {
                  double dir = goNext ? 1 : -1;
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      Transform.translate(
                        offset: const Offset(-120, 20),
                        child: Transform.scale(
                          scale: 0.9,
                          child: _ProductCard(product: prev),
                        ),
                      ),
                      Transform.translate(
                        offset: const Offset(120, 20),
                        child: Transform.scale(
                          scale: 0.9,
                          child: _ProductCard(product: next),
                        ),
                      ),
                      Transform.scale(
                        scale: _backScale.value,
                        child: _ProductCard(product: back),
                      ),
                      Transform.translate(
                        offset: Offset(_frontMove.value * dir, 0),
                        child: _ProductCard(product: front),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;

  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 440,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            child: Image.asset(
              product["image"],
              height: 260,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
            child: Text(
              product["name"],
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Text(
              "₹ ${product["price"]}",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(14),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
               onPressed: () {
    cart.add(product);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${product["name"]} added to cart"),
        duration: const Duration(seconds: 1),
      ),
    );
  },
  style: ElevatedButton.styleFrom(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    ),
    padding: const EdgeInsets.symmetric(vertical: 14),
  ),
  child: const Text("Add to Cart"),
),
            ),
          ),
        ],
      ),
    );
  }
}


// ================== FOOTER ==================

// ================== FOOTER ==================

class VyomaFooter extends StatelessWidget {
  const VyomaFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===== LINKS =====
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _footerColumn("ABOUT", [
                "Contact Us",
                "About Us",
                "Careers",
              ]),
              _footerColumn("HELP", [
                "Orders",
                "Refunds",
                "Payments",
                "Rewards",
              ]),
              _footerColumn("POLICY", [
                "Return Policy",
                "Terms of Use",
                "Privacy",
                "Sitemap",
              ]),
            ],
          ),

          const SizedBox(height: 24),
          const Divider(color: Colors.white24),

          const SizedBox(height: 16),

          // ===== OFFICE INFO =====
          const Text(
            "REGISTERED OFFICE",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Vyoma Technologies Pvt Ltd",
            style: TextStyle(color: Colors.white70),
          ),
          const Text(
            "Mangalore, India",
            style: TextStyle(color: Colors.white70),
          ),
          const Text(
            "+91 728-9999-456",
            style: TextStyle(color: Colors.white70),
          ),
          const Text(
            "support@vyoma.com",
            style: TextStyle(color: Colors.white70),
          ),
          

          const SizedBox(height: 24),
          const Divider(color: Colors.white24),
          const SizedBox(height: 12),

          // ===== BOTTOM BAR =====
          Row(
            children: const [
              Icon(Icons.credit_card, color: Colors.white70, size: 20),
              SizedBox(width: 8),
              Icon(Icons.payment, color: Colors.white70, size: 20),
              SizedBox(width: 8),
              Icon(Icons.account_balance_wallet,
                  color: Colors.white70, size: 20),
              Spacer(),
              Text(
                "© 2026 Vyoma Technologies Pvt Ltd",
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _footerColumn(String title, List<String> items) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            ...items.map(
              (e) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  e,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// ================== SPLASH SCREEN ==================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _scale = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );

    _controller.forward();

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: ScaleTransition(
          scale: _scale,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(
                Icons.storefront,
                color: Colors.white,
                size: 90,
              ),
              SizedBox(height: 16),
              Text(
                "VYOMA",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


