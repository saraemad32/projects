import 'package:flutter/material.dart';

class CustomQtyButton extends StatelessWidget {
  const CustomQtyButton({super.key, required this.icon, required this.color, required this.onTap});
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        iconSize: 14,
        onPressed: onTap,
        icon: Icon(icon, color: Colors.white),
      ),
    );
  }
}
