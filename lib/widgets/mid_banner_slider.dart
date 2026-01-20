import 'package:flutter/material.dart';
import 'dart:async';

class MidBannerSlider extends StatefulWidget {
  const MidBannerSlider({super.key});

  @override
  State<MidBannerSlider> createState() => _MidBannerSliderState();
}

class _MidBannerSliderState extends State<MidBannerSlider> {
  final PageController _controller = PageController();
  int _current = 0;

  final List<String> banners = [
    "assets/midbanner/banner1.jpg",
    "assets/midbanner/banner2.jpg",
    "assets/midbanner/banner3.jpg",
  ];

  @override
  void initState() {
    super.initState();
    _autoSlide();
  }

  void _autoSlide() async {
    while (mounted) {
      await Future.delayed(const Duration(seconds: 3));
      _current = (_current + 1) % banners.length;
      _controller.animateToPage(
        _current,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _controller,
            itemCount: banners.length,
            itemBuilder: (context, index) {
              return Image.asset(
                banners[index],
                fit: BoxFit.cover,
              );
            },
          ),
        ),
      ),
    );
  }
}
