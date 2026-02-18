import 'package:flutter/material.dart';
import '../data/cart_data.dart';

class OrderSummaryPage extends StatelessWidget {
  const OrderSummaryPage({super.key});

  int get totalAmount {
    int sum = 0;
    for (var item in cart) {
      sum += (item["price"] as int) * (item["qty"] as int);
    }
    return sum;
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
          // ================= STEP INDICATOR =================
          _StepIndicator(),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // ================= ADDRESS =================
                  _AddressCard(),

                  const SizedBox(height: 16),

                  // ================= PRODUCTS =================
                  _ProductSummaryCard(),

                  const SizedBox(height: 16),

                  // ================= PRICE DETAILS =================
                  _PriceDetailsCard(
                    total: totalAmount,
                    delivery: deliveryFee,
                    grandTotal: grandTotal,
                  ),
                ],
              ),
            ),
          ),

          // ================= CONTINUE BUTTON =================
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
                onPressed: () {
                  // TODO: Go to payment page
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFC107), // Flipkart yellow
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
        children: const [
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
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: cart.map((item) {
          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                item["image"],
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(
              item["name"],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text("Qty: ${item["qty"]}"),
            trailing: Text(
              "₹ ${item["price"] * item["qty"]}",
              style: const TextStyle(fontWeight: FontWeight.bold),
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
              style:
                  TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
            ),
          ),
        ],
      ),
    );
  }
}
