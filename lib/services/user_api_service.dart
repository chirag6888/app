import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';

class UserApiService {
  static String get baseUrl => "${AppConfig.baseUrl}/api/v1";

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
      print("Get products error: $e");
      return [];
    }
  }

  static Future<List<dynamic>> getProductsByShop(String shopId) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/products/shop/$shopId"),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data["data"] ?? [];
      }
      return [];
    } catch (e) {
      print("Get products by shop error: $e");
      return [];
    }
  }

  static Future<List<dynamic>> getAllShops() async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/shops/all"),
      ).timeout(const Duration(seconds: 10));

      print("=== GET ALL SHOPS ===");
      print("Status: ${response.statusCode}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data["data"] ?? [];
      }
      return [];
    } catch (e) {
      print("Get shops error: $e");
      return [];
    }
  }

  static Future<List<dynamic>> getAllCategories() async {
    try {
      print("=== GET ALL CATEGORIES ===");
      print("URL: $baseUrl/categories");
      
      final response = await http.get(
        Uri.parse("$baseUrl/categories"),
      ).timeout(const Duration(seconds: 10));

      print("Status Code: ${response.statusCode}");
      print("Raw Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print("Parsed data keys: ${data.keys}");
        print("data['data'] type: ${data["data"].runtimeType}");
        
        List categories = [];
        if (data["data"] != null && data["data"] is List) {
          categories = data["data"];
          print("✅ Found ${categories.length} categories in 'data' field");
        } else if (data is List) {
          categories = data;
          print("✅ Found ${categories.length} categories (direct list)");
        } else {
          print("❌ Unexpected response structure");
        }
        
        // Print each category
        for (int i = 0; i < categories.length; i++) {
          print("   Category $i: ${categories[i]["name"]} (ID: ${categories[i]["_id"]})");
        }
        
        return categories;
      } else {
        print("❌ Failed with status: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      print("❌ Get categories error: $e");
      return [];
    }
  }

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
      print("Create order error: $e");
      return {"success": false, "message": e.toString()};
    }
  }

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
      print("Get user orders error: $e");
      return [];
    }
  }
}