import 'package:flutter/material.dart';
import '../data/cart_data.dart';
import '../config/app_config.dart';

class OrderSummaryPage extends StatelessWidget {
  const OrderSummaryPage({super.key});

  int get totalAmount {
    int sum = 0;
    for (var item in cart) {
      sum += (item["price"] as int) * (item["qty"] as int);
    }
    return sum;
  }

  String getImageUrl(Map<String, dynamic> item) {
    if (item["image"] != null && item["image"].toString().isNotEmpty) {
      String img = item["image"].toString();
      if (img.startsWith('http')) {
        return img;
      } else if (img.startsWith('/')) {
        return "${AppConfig.baseUrl}$img";
      } else {
        return "${AppConfig.baseUrl}/uploads/$img";
      }
    }
    
    if (item["images"] != null && (item["images"] as List).isNotEmpty) {
      String img = item["images"][0].toString();
      if (img.startsWith('http')) {
        return img;
      } else if (img.startsWith('/')) {
        return "${AppConfig.baseUrl}$img";
      } else {
        return "${AppConfig.baseUrl}/uploads/$img";
      }
    }
    
    return "assets/products/image1.jpg";
  }

  @override
  Widget build(BuildContext context) {
    final int deliveryFee = 40;
    final int grandTotal = totalAmount + deliveryFee;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Order Summary"),
        backgroundColor: Colors.white,
        elevation: 1,
        foregroundColor: Colors.black,
      ),

      body: Column(
        children: [
          _StepIndicator(), // Removed const
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _AddressCard(), // Removed const
                  const SizedBox(height: 16),
                  _ProductSummaryCard(),
                  const SizedBox(height: 16),
                  _PriceDetailsCard(
                    total: totalAmount,
                    delivery: deliveryFee,
                    grandTotal: grandTotal,
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 10),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFC107),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  "Continue to Payment",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/* ============================================================
                        STEP INDICATOR
============================================================ */

class _StepIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _StepCircle(label: "Address", done: true),
          _StepLine(active: true),
          _StepCircle(label: "Summary", active: true),
          _StepLine(),
          _StepCircle(label: "Payment"),
        ],
      ),
    );
  }
}

class _StepCircle extends StatelessWidget {
  final String label;
  final bool done;
  final bool active;

  const _StepCircle({
    required this.label,
    this.done = false,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: done || active
              ? Colors.blue
              : Colors.grey.shade300,
          child: done
              ? const Icon(Icons.check, size: 16, color: Colors.white)
              : Text(
                  active ? "2" : "3",
                  style: const TextStyle(
                      color: Colors.white, fontSize: 12),
                ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 11),
        ),
      ],
    );
  }
}

class _StepLine extends StatelessWidget {
  final bool active;

  const _StepLine({this.active = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 2,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      color: active ? Colors.blue : Colors.grey.shade300,
    );
  }
}

/* ============================================================
                        ADDRESS CARD
============================================================ */

class _AddressCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Deliver To",
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text("Change"),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              "Chirag Rathod  •  HOME",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              "1-174/1(10), Bhavani Nivas,\n3rd Cross Mithottu Colony,\nMangaluru - 575019",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 4),
            const Text("📞 6360414013"),
          ],
        ),
      ),
    );
  }
}

/* ============================================================
                    PRODUCT SUMMARY
============================================================ */

class _ProductSummaryCard extends StatelessWidget {
  
  String getImageUrl(Map<String, dynamic> item) {
    if (item["image"] != null && item["image"].toString().isNotEmpty) {
      String img = item["image"].toString();
      if (img.startsWith('http')) {
        return img;
      } else if (img.startsWith('/')) {
        return "${AppConfig.baseUrl}$img";
      } else {
        return "${AppConfig.baseUrl}/uploads/$img";
      }
    }
    
    if (item["images"] != null && (item["images"] as List).isNotEmpty) {
      String img = item["images"][0].toString();
      if (img.startsWith('http')) {
        return img;
      } else if (img.startsWith('/')) {
        return "${AppConfig.baseUrl}$img";
      } else {
        return "${AppConfig.baseUrl}/uploads/$img";
      }
    }
    
    return "assets/products/image1.jpg";
  }

  @override
  Widget build(BuildContext context) {
    if (cart.isEmpty) {
      return Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Padding(
          padding: EdgeInsets.all(40),
          child: Center(
            child: Text("Your cart is empty"),
          ),
        ),
      );
    }

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: cart.map((item) {
          final imageUrl = getImageUrl(item);
          final isNetworkImage = imageUrl.startsWith('http');
          final price = item["price"] as int;
          final qty = item["qty"] as int;
          final total = price * qty;
          
          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: isNetworkImage
                  ? Image.network(
                      imageUrl,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 60,
                          height: 60,
                          color: Colors.grey[200],
                          child: const Icon(Icons.image_not_supported, size: 30, color: Colors.grey),
                        );
                      },
                    )
                  : Image.asset(
                      imageUrl,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 60,
                          height: 60,
                          color: Colors.grey[200],
                          child: const Icon(Icons.image_not_supported, size: 30, color: Colors.grey),
                        );
                      },
                    ),
            ),
            title: Text(
              item["name"] ?? "Product",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text("Qty: $qty"),
            trailing: Text(
              "₹ $total",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.green,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

/* ============================================================
                    PRICE DETAILS
============================================================ */

class _PriceDetailsCard extends StatelessWidget {
  final int total;
  final int delivery;
  final int grandTotal;

  const _PriceDetailsCard({
    required this.total,
    required this.delivery,
    required this.grandTotal,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Price Details",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            _priceRow("Items Total", total),
            _priceRow("Delivery Charges", delivery),
            const Divider(),
            _priceRow(
              "Grand Total",
              grandTotal,
              bold: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _priceRow(String label, int value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            "₹ $value",
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              fontSize: bold ? 16 : 14,
            ),
          ),
        ],
      ),
    );
  }
}