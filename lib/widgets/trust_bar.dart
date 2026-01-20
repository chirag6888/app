import 'package:flutter/material.dart';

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
        const SizedBox(height: 4),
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
