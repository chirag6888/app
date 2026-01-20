import 'package:flutter/material.dart';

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
          const Row(
            children: [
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
