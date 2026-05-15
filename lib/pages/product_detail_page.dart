import 'package:flutter/material.dart';
import '../data/cart_data.dart';
import '../data/wishlist_data.dart';
import '../widgets/app_bottom_navigation.dart';
import '../config/app_config.dart';

class ProductDetailPage extends StatefulWidget {
  final Map<String, dynamic> product;

  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  bool isWishlisted = false;
  int quantity = 1;
  String selectedVariant = "";
  List<Map<String, dynamic>> variants = [];

  @override
  void initState() {
    super.initState();
    isWishlisted = wishlist.any(
      (item) => item["_id"] == widget.product["_id"],
    );
    _loadVariants();
  }

  void _loadVariants() {
    // Load variants from product data
    if (widget.product["variants"] != null && (widget.product["variants"] as List).isNotEmpty) {
      variants = List<Map<String, dynamic>>.from(widget.product["variants"]);
      selectedVariant = variants.first["name"];
    } else if (widget.product["weight"] != null && widget.product["weight"].toString().isNotEmpty) {
      variants = [
        {"name": widget.product["weight"], "price": widget.product["price"]}
      ];
      selectedVariant = variants.first["name"];
    }
  }

  String getImageUrl() {
    String? imagePath;
    
    if (widget.product["images"] != null && (widget.product["images"] as List).isNotEmpty) {
      imagePath = widget.product["images"][0].toString();
    }
    else if (widget.product["image"] != null && widget.product["image"].toString().isNotEmpty) {
      imagePath = widget.product["image"].toString();
    }
    else if (widget.product["productImage"] != null && widget.product["productImage"].toString().isNotEmpty) {
      imagePath = widget.product["productImage"].toString();
    }
    
    if (imagePath == null || imagePath.isEmpty) {
      return "assets/products/image1.jpg";
    }
    
    if (imagePath.startsWith('http')) {
      return imagePath;
    } else if (imagePath.startsWith('/')) {
      return "${AppConfig.baseUrl}$imagePath";
    } else {
      return "${AppConfig.baseUrl}/uploads/$imagePath";
    }
  }

  int getCurrentPrice() {
    if (selectedVariant.isNotEmpty && variants.isNotEmpty) {
      for (var variant in variants) {
        if (variant["name"] == selectedVariant) {
          return variant["price"] ?? widget.product["price"] ?? 0;
        }
      }
    }
    return widget.product["price"] ?? 0;
  }

  int getOriginalPrice() {
    return widget.product["mrp"] ?? widget.product["originalPrice"] ?? getCurrentPrice();
  }

  double getDiscountPercentage() {
    int original = getOriginalPrice();
    int current = getCurrentPrice();
    if (original > current && original > 0) {
      return ((original - current) / original * 100);
    }
    return widget.product["discount"]?.toDouble() ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = getImageUrl();
    final isNetworkImage = imageUrl.startsWith('http');
    final currentPrice = getCurrentPrice();
    final originalPrice = getOriginalPrice();
    final discount = getDiscountPercentage();
    final totalPrice = currentPrice * quantity;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          IconButton(
            icon: Icon(
              isWishlisted ? Icons.favorite : Icons.favorite_border,
              color: isWishlisted ? Colors.red : Colors.black,
            ),
            onPressed: () {
              setState(() {
                if (isWishlisted) {
                  wishlist.removeWhere(
                    (item) => item["_id"] == widget.product["_id"],
                  );
                } else {
                  wishlist.add(widget.product);
                }
                isWishlisted = !isWishlisted;
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.share, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Image
                  Container(
                    color: Colors.grey.shade50,
                    child: Center(
                      child: isNetworkImage
                          ? Image.network(
                              imageUrl,
                              height: 300,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  height: 300,
                                  color: Colors.grey[200],
                                  child: const Icon(Icons.image_not_supported, size: 80, color: Colors.grey),
                                );
                              },
                            )
                          : Image.asset(
                              imageUrl,
                              height: 300,
                              fit: BoxFit.contain,
                            ),
                    ),
                  ),
                  
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Product Name
                        Text(
                          widget.product["name"] ?? "Product",
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        
                        // Rating Row
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.star, size: 14, color: Colors.white),
                                  const SizedBox(width: 4),
                                  Text(
                                    widget.product["rating"]?.toString() ?? "4.4",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "(${widget.product["reviewCount"] ?? 78} reviews)",
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        
                        // Price Row
                        Row(
                          children: [
                            Text(
                              "₹$currentPrice",
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 8),
                            if (originalPrice > currentPrice)
                              Text(
                                "₹$originalPrice",
                                style: const TextStyle(
                                  fontSize: 16,
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.grey,
                                ),
                              ),
                            const SizedBox(width: 8),
                            if (discount > 0)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade50,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  "${discount.toInt()}% off",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green.shade700,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        
                        // Tax info
                        const Text(
                          "Inclusive of all taxes",
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                        const SizedBox(height: 16),
                        
                        // Stock Status
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            "In Stock",
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // Variants Section
                        if (variants.isNotEmpty) ...[
                          const Text(
                            "Select Option",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 12,
                            children: variants.map((variant) {
                              bool isSelected = selectedVariant == variant["name"];
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedVariant = variant["name"];
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: isSelected ? Colors.orange : Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(25),
                                    border: Border.all(
                                      color: isSelected ? Colors.orange : Colors.transparent,
                                    ),
                                  ),
                                  child: Text(
                                    variant["name"],
                                    style: TextStyle(
                                      color: isSelected ? Colors.white : Colors.black,
                                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 20),
                        ],
                        
                        // Quantity Selector
                        const Text(
                          "Quantity",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () {
                                  if (quantity > 1) {
                                    setState(() {
                                      quantity--;
                                    });
                                  }
                                },
                                icon: const Icon(Icons.remove, size: 20),
                              ),
                              Container(
                                width: 40,
                                child: Text(
                                  quantity.toString(),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    quantity++;
                                  });
                                },
                                icon: const Icon(Icons.add, size: 20),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // Description
                        const Text(
                          "Description",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.product["description"] ?? widget.product["desc"] ?? "No description available",
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // Benefits Section
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: const [
                              _BenefitItem(icon: Icons.verified, label: "100% Genuine"),
                              _BenefitItem(icon: Icons.currency_rupee, label: "Best Price"),
                              _BenefitItem(icon: Icons.local_shipping, label: "Fast Delivery"),
                              _BenefitItem(icon: Icons.receipt, label: "GST Invoice"),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // Key Specifications
                        if (widget.product["specifications"] != null ||
                            widget.product["brand"] != null ||
                            widget.product["weight"] != null) ...[
                          const Text(
                            "Key Specifications",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          if (widget.product["brand"] != null)
                            _buildSpecRow("Brand", widget.product["brand"]),
                          if (widget.product["weight"] != null)
                            _buildSpecRow("Weight", widget.product["weight"]),
                          if (widget.product["material"] != null)
                            _buildSpecRow("Material", widget.product["material"]),
                          if (widget.product["color"] != null)
                            _buildSpecRow("Color", widget.product["color"]),
                          const SizedBox(height: 20),
                        ],
                        
                        // Offers Section
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.orange.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.orange.shade200),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Available Offers",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              _buildOfferItem("🎯 Buy 2 Kg + & get 5% OFF"),
                              _buildOfferItem("🚚 Shop above ₹499 & get Free Delivery"),
                              _buildOfferItem("🎉 Buy 5 Items + & get 10% OFF"),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // Payment Options
                        const Text(
                          "Payment Options",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            _buildPaymentIcon("assets/upi.png", "UPI"),
                            _buildPaymentIcon("assets/card.png", "Card"),
                            _buildPaymentIcon("assets/cod.png", "COD"),
                          ],
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Bottom Bar
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                // Price Column
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Total Price",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      Text(
                        "₹$totalPrice",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                // Add to Cart Button
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      final cartProduct = {
                        "_id": widget.product["_id"],
                        "name": widget.product["name"],
                        "price": currentPrice,
                        "images": widget.product["images"],
                        "image": imageUrl,
                        "shopId": widget.product["shopId"],
                        "shopName": widget.product["shop"] ?? widget.product["shopName"],
                        "variant": selectedVariant,
                        "qty": quantity,
                      };
                      
                      await addToCart(cartProduct, qty: quantity);
                      
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${widget.product["name"]} added to cart"),
                          duration: const Duration(seconds: 1),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Add to Cart",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Buy Now Button
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Navigate to checkout
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Buy Now",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNavigation(currentIndex: 2),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOfferItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, color: Colors.black87),
      ),
    );
  }

  Widget _buildPaymentIcon(String asset, String label) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(Icons.payment, size: 24, color: Colors.grey[600]),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _BenefitItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _BenefitItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 24, color: Colors.green),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 11),
        ),
      ],
    );
  }
}