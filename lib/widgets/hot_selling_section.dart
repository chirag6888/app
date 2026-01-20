import 'package:flutter/material.dart';
import '../data/cart_data.dart';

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
          const Row(
            children: [
              Text(
                "Hot Selling 🔥",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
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
