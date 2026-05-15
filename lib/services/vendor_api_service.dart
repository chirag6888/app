import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../config/app_config.dart';

class VendorApiService {
  static String get baseUrl => "${AppConfig.baseUrl}/api/v1";
  
  // ✅ Get auth token from storage (for user app)
  static Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('user_auth_token');
  }
  
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_auth_token', token);
  }
  
  // ✅ Get user ID
  static Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('user_id');
  }
  
  static Future<void> saveUserId(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_id', userId);
  }
  
  // ================= SHOPS API =================
  
  /// Get all shops for user
  static Future<List<dynamic>> getAllShops() async {
    try {
      final userId = await getUserId();
      final response = await http.get(
        Uri.parse("$baseUrl/shops/user/${userId ?? ''}"),
      ).timeout(const Duration(seconds: 10));
      
      print("=== GET SHOPS ===");
      print("Status: ${response.statusCode}");
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        List shops = data["data"] ?? [];
        print("✅ Found ${shops.length} shops");
        return shops;
      }
      return [];
    } catch (e) {
      print("❌ Get shops error: $e");
      return [];
    }
  }
  
  // ================= PRODUCTS API =================
  
  /// Get all products
  static Future<List<dynamic>> getAllProducts() async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/products"),
      ).timeout(const Duration(seconds: 10));
      
      print("=== GET ALL PRODUCTS ===");
      print("Status: ${response.statusCode}");
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data["data"] ?? [];
      }
      return [];
    } catch (e) {
      print("❌ Get products error: $e");
      return [];
    }
  }
  
  /// Get products by shop ID
  static Future<List<dynamic>> getProductsByShop(String shopId) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/products/shop/$shopId"),
      ).timeout(const Duration(seconds: 10));
      
      print("=== GET PRODUCTS BY SHOP ===");
      print("Shop ID: $shopId");
      print("Status: ${response.statusCode}");
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data["data"] ?? [];
      }
      return [];
    } catch (e) {
      print("❌ Get products by shop error: $e");
      return [];
    }
  }
  
  // ================= CART API =================
  
  /// Get user's cart
  static Future<List<dynamic>> getCart() async {
    try {
      final userId = await getUserId();
      final response = await http.get(
        Uri.parse("$baseUrl/cart/user/${userId ?? ''}"),
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data["data"] ?? [];
      }
      return [];
    } catch (e) {
      print("❌ Get cart error: $e");
      return [];
    }
  }
  
  /// Add item to cart
  static Future<Map<String, dynamic>> addToCart({
    required String productId,
    required int quantity,
    required String shopId,
  }) async {
    try {
      final userId = await getUserId();
      final response = await http.post(
        Uri.parse("$baseUrl/cart/add"),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          "userId": userId,
          "productId": productId,
          "quantity": quantity,
          "shopId": shopId,
        }),
      ).timeout(const Duration(seconds: 10));
      
      print("Add to Cart Response: ${response.statusCode}");
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {"success": true, "data": json.decode(response.body)};
      }
      return {"success": false, "message": "Failed to add to cart"};
    } catch (e) {
      print("❌ Add to cart error: $e");
      return {"success": false, "message": e.toString()};
    }
  }
  
  /// Update cart item quantity
  static Future<Map<String, dynamic>> updateCartItem({
    required String cartItemId,
    required int quantity,
  }) async {
    try {
      final response = await http.patch(
        Uri.parse("$baseUrl/cart/items/$cartItemId"),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({"quantity": quantity}),
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        return {"success": true};
      }
      return {"success": false};
    } catch (e) {
      return {"success": false};
    }
  }
  
  /// Remove item from cart
  static Future<Map<String, dynamic>> removeFromCart(String cartItemId) async {
    try {
      final response = await http.delete(
        Uri.parse("$baseUrl/cart/items/$cartItemId"),
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200 || response.statusCode == 204) {
        return {"success": true};
      }
      return {"success": false};
    } catch (e) {
      return {"success": false};
    }
  }
  
  // ================= ORDERS API =================
  
  /// Create new order
  static Future<Map<String, dynamic>> createOrder({
    required String userId,
    required List<Map<String, dynamic>> items,
    required String address,
    required double totalAmount,
    required double deliveryCharge,
  }) async {
    try {
      final orderData = {
        "userId": userId,
        "items": items.map((item) => {
          "productId": item["_id"],
          "name": item["name"],
          "price": item["price"],
          "quantity": item["qty"] ?? 1,
          "shopId": item["shopId"],
          "shopName": item["shopName"],
          "image": item["images"] != null && (item["images"] as List).isNotEmpty
              ? item["images"][0]
              : null,
        }).toList(),
        "address": address,
        "totalAmount": totalAmount,
        "deliveryCharge": deliveryCharge,
        "grandTotal": totalAmount + deliveryCharge,
        "status": "pending",
        "createdAt": DateTime.now().toIso8601String(),
      };
      
      final response = await http.post(
        Uri.parse("$baseUrl/orders"),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(orderData),
      ).timeout(const Duration(seconds: 15));
      
      print("Create Order Response: ${response.statusCode}");
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {"success": true, "data": json.decode(response.body)};
      }
      return {"success": false, "message": "Failed to create order"};
    } catch (e) {
      print("❌ Create order error: $e");
      return {"success": false, "message": e.toString()};
    }
  }
  
  /// Get user orders
  static Future<List<dynamic>> getUserOrders(String userId) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/orders/user/$userId"),
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data["data"] ?? [];
      }
      return [];
    } catch (e) {
      print("❌ Get user orders error: $e");
      return [];
    }
  }
  
  // ================= CATEGORIES API =================
  
  /// Get all categories
  static Future<List<dynamic>> getAllCategories() async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/categories"),
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data["data"] ?? [];
      }
      return [];
    } catch (e) {
      print("❌ Get categories error: $e");
      return [];
    }
  }
}