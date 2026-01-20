import 'package:flutter/material.dart';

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
