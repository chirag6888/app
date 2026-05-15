import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/address_model.dart';
import '../widgets/search_bar_section.dart';
import '../widgets/banner_slider.dart';
import '../widgets/trust_bar.dart';
import '../widgets/top_brands_section.dart';
import '../widgets/mid_banner_slider.dart';
import '../widgets/featured_categories_section.dart';
import '../widgets/hot_selling_section.dart';
import '../widgets/footer.dart';
import '../widgets/recommended_section.dart';
import '../widgets/shops_near_you_section.dart';
import '../widgets/fast_delivery_banner.dart';
import '../widgets/animated_cart.dart';
import '../widgets/whats_on_your_mind_section.dart';
import '../widgets/app_bottom_navigation.dart';
import '../pages/wishlist_page.dart';
import 'cart_page.dart';
import '../data/cart_data.dart';
import '../data/wishlist_data.dart';
import '../services/location_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _selectedLocation = "Select your location";

  double? userLat;
  double? userLng;
  bool isLoadingLocation = false;
  bool _locationInitialized = false;

  List<AddressModel> savedAddresses = [];

  @override
  void initState() {
    super.initState();
    _loadSavedLocation();
    _loadSavedAddresses();
  }

  Future<void> _loadSavedLocation() async {
    final prefs = await SharedPreferences.getInstance();

    double? lat = prefs.getDouble("lat");
    double? lng = prefs.getDouble("lng");
    String? address = prefs.getString("address");

    if (lat != null && lng != null && address != null) {
      setState(() {
        userLat = lat;
        userLng = lng;
        _selectedLocation = address;
      });
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_locationInitialized) {
          _openLocationSheet();
          _locationInitialized = true;
        }
      });
    }
  }

  Future<void> _loadSavedAddresses() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? addressList = prefs.getStringList("saved_addresses");

    if (addressList != null) {
      setState(() {
        savedAddresses = addressList
            .map((e) => AddressModel.fromJson(jsonDecode(e)))
            .toList();
      });
    }
  }

  Future<void> _saveAddress(AddressModel address) async {
    final prefs = await SharedPreferences.getInstance();

    savedAddresses.add(address);

    List<String> encodedList =
        savedAddresses.map((e) => jsonEncode(e.toJson())).toList();

    await prefs.setStringList("saved_addresses", encodedList);

    setState(() {});
  }

  Future<void> _fetchLocation() async {
    setState(() => isLoadingLocation = true);

    bool serviceEnabled =
        await LocationService.isServiceEnabled();

    if (!serviceEnabled) {
      setState(() => isLoadingLocation = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enable GPS")),
      );
      return;
    }

    final position =
        await LocationService.getCurrentLocation();

    if (position == null) {
      setState(() => isLoadingLocation = false);
      return;
    }

    userLat = position.latitude;
    userLng = position.longitude;

    String address =
        await LocationService.getAddressFromLatLng(
      userLat!,
      userLng!,
    );

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setDouble("lat", userLat!);
    await prefs.setDouble("lng", userLng!);
    await prefs.setString("address", address);

    setState(() {
      _selectedLocation = address;
      isLoadingLocation = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 16,
        title: GestureDetector(
          onTap: _openLocationSheet,
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.location_on,
                      color: Colors.red, size: 20),
                  SizedBox(width: 4),
                  Text(
                    "Home",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.keyboard_arrow_down,
                      color: Colors.black),
                ],
              ),
              Text(
                isLoadingLocation
                    ? "Fetching location..."
                    : _selectedLocation,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(
                    Icons.favorite_border,
                    color: Colors.black),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const WishlistPage(),
                    ),
                  ).then((_) => setState(() {}));
                },
              ),
              if (wishlist.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding:
                        const EdgeInsets.all(4),
                    decoration:
                        const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      wishlist.length
                          .toString(),
                      style:
                          const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          AnimatedCartIcon(
            itemCount: cart.length,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) =>
                        const CartPage()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SearchBarSection(),
            const BannerSlider(),
            const TrustBar(),
            const SizedBox(height: 20),
            const TopBrandsSection(),
            ShopsNearYouSection(
              userLat: userLat,
              userLng: userLng,
            ),
            const SizedBox(height: 24),
            const MidBannerSlider(),
            const FeaturedCategoriesSection(),
            const SizedBox(height: 24),
            const HotSellingSection(),
            const SizedBox(height: 32),
            const RecommendedSection(),
            const SizedBox(height: 32),
            const WhatsOnYourMindSection(),
            const SizedBox(height: 24),
            const FastDeliveryBanner(),
            const SizedBox(height: 32),
            const VyomaFooter(),
          ],
        ),
      ),
      bottomNavigationBar:
          const AppBottomNavigation(currentIndex: 0),
    );
  }

  void _openLocationSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(
                top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding:
              const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  "Select your delivery location",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () async {
                    Navigator.pop(context);
                    await _fetchLocation();
                  },
                  style: ElevatedButton
                      .styleFrom(
                    backgroundColor:
                        Colors.black,
                  ),
                  child: const Text(
                      "Use Current Location"),
                ),

                const SizedBox(height: 20),

                if (savedAddresses.isNotEmpty) ...[
                  const Text(
                    "Saved Addresses",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight:
                            FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ...savedAddresses
                      .map((address) {
                    return ListTile(
                      leading:
                          const Icon(Icons.home),
                      title:
                          Text(address.type),
                      subtitle: Text(
                          address.fullAddress),
                      onTap: () {
                        setState(() {
                          _selectedLocation =
                              address
                                  .fullAddress;
                        });
                        Navigator.pop(
                            context);
                      },
                    );
                  }).toList(),
                ],

                ListTile(
                  leading: const Icon(
                      Icons.add_location),
                  title:
                      const Text("Add New Address"),
                  onTap: () {
                    Navigator.pop(context);
                    _showAddAddressDialog();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showAddAddressDialog() {
    TextEditingController doorController =
        TextEditingController();
    TextEditingController streetController =
        TextEditingController();
    TextEditingController areaController =
        TextEditingController();
    TextEditingController cityController =
        TextEditingController();
    TextEditingController pinController =
        TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add Address"),
          content:
              SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                    controller:
                        doorController,
                    decoration:
                        const InputDecoration(
                            labelText:
                                "Door No")),
                TextField(
                    controller:
                        streetController,
                    decoration:
                        const InputDecoration(
                            labelText:
                                "Street")),
                TextField(
                    controller:
                        areaController,
                    decoration:
                        const InputDecoration(
                            labelText:
                                "Area")),
                TextField(
                    controller:
                        cityController,
                    decoration:
                        const InputDecoration(
                            labelText:
                                "City")),
                TextField(
                    controller:
                        pinController,
                    decoration:
                        const InputDecoration(
                            labelText:
                                "Pincode")),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(context),
              child:
                  const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                AddressModel address =
                    AddressModel(
                  type: "Home",
                  doorNo:
                      doorController.text,
                  street:
                      streetController
                          .text,
                  area:
                      areaController.text,
                  city:
                      cityController.text,
                  pincode:
                      pinController.text,
                );

                _saveAddress(address);
                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }
}