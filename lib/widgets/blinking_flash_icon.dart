import 'package:flutter/material.dart';

class BlinkingFlashIcon extends StatefulWidget {
  const BlinkingFlashIcon({super.key, this.size = 26});

  final double size;

  @override
  State<BlinkingFlashIcon> createState() => _BlinkingFlashIconState();
}

class _BlinkingFlashIconState extends State<BlinkingFlashIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    _opacity = Tween<double>(begin: 0.4, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _scale = Tween<double>(begin: 0.9, end: 1.15).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return Opacity(
          opacity: _opacity.value,
          child: Transform.scale(
            scale: _scale.value,
            child: Icon(
              Icons.flash_on,
              color: Colors.amber,
              size: widget.size,
            ),
          ),
        );
      },
    );
  }
}
