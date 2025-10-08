import 'package:flutter/material.dart';
import '../models/game_item.dart';

class AnimatedItem extends StatefulWidget {
  final GameItem item;
  final VoidCallback onTap;

  const AnimatedItem({super.key, required this.item, required this.onTap});

  @override
  _AnimatedItemState createState() => _AnimatedItemState();
}

class _AnimatedItemState extends State<AnimatedItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0, end: 10).animate(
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
      animation: _animation,
      builder: (context, child) {
        return Positioned(
          left: widget.item.position.dx,
          top: widget.item.position.dy + _animation.value,
          child: GestureDetector(
            onTap: widget.onTap,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withOpacity(0.5),
                    blurRadius: 10,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Transform.scale(
                scale: widget.item.scale,
                child: Image.asset(
                  widget.item.imagePath,
                  width: 50,
                  height: 50,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}