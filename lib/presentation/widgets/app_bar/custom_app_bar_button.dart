import 'package:flutter/material.dart';

class CustomAppBarButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const CustomAppBarButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEDEDED), width: 1.0),
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.black87, size: 24),
        onPressed: onPressed,
        padding: const EdgeInsets.all(14),
        splashRadius: 26,
      ),
    );
  }
}
