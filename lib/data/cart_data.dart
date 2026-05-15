import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Global cart state
ValueNotifier<List<Map<String, dynamic>>> cartNotifier = ValueNotifier([]);
List<Map<String, dynamic>> get cart => cartNotifier.value;

// Load cart from SharedPreferences
Future<void> loadCart() async {
  final prefs = await SharedPreferences.getInstance();
  final cartJson = prefs.getStringList('cart_items') ?? [];
  
  final List<Map<String, dynamic>> loadedCart = [];
  for (var item in cartJson) {
    loadedCart.add(json.decode(item) as Map<String, dynamic>);
  }
  
  cartNotifier.value = loadedCart;
}

// Save cart to SharedPreferences
Future<void> _saveCart() async {
  final prefs = await SharedPreferences.getInstance();
  final cartJson = cartNotifier.value.map((item) => json.encode(item)).toList();
  await prefs.setStringList('cart_items', cartJson);
}

// Add to cart
Future<void> addToCart(Map<String, dynamic> product, {int qty = 1}) async {
  final existingIndex = cartNotifier.value.indexWhere(
    (item) => item["_id"] == product["_id"]
  );
  
  List<Map<String, dynamic>> newCart = List.from(cartNotifier.value);
  
  if (existingIndex != -1) {
    newCart[existingIndex]["qty"] = (newCart[existingIndex]["qty"] ?? 1) + qty;
  } else {
    newCart.add({...product, "qty": qty});
  }
  
  cartNotifier.value = newCart;
  await _saveCart();
}

// Update cart item quantity
Future<void> updateCartItemQuantity(Map<String, dynamic> item, int newQty) async {
  final index = cartNotifier.value.indexWhere((i) => i["_id"] == item["_id"]);
  
  if (index != -1) {
    if (newQty <= 0) {
      await removeFromCart(item);
    } else {
      List<Map<String, dynamic>> newCart = List.from(cartNotifier.value);
      newCart[index]["qty"] = newQty;
      cartNotifier.value = newCart;
      await _saveCart();
    }
  }
}

// Remove from cart
Future<void> removeFromCart(Map<String, dynamic> item) async {
  List<Map<String, dynamic>> newCart = List.from(cartNotifier.value);
  newCart.removeWhere((i) => i["_id"] == item["_id"]);
  cartNotifier.value = newCart;
  await _saveCart();
}

// Clear cart
Future<void> clearCart() async {
  cartNotifier.value = [];
  await _saveCart();
}