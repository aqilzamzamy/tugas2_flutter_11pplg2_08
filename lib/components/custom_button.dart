import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String myText;
  final Color myTextColor;
  final Color? myBackgroundColor;
  final VoidCallback onPressed;
  final IconData? icon; 

  const CustomButton({
    super.key,
    required this.myText,
    required this.myTextColor,
    required this.onPressed,
    this.myBackgroundColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: icon != null ? Icon(icon, color: myTextColor, size: 18) : const SizedBox.shrink(),
      label: Text(
        myText,
        style: TextStyle(color: myTextColor, fontWeight: FontWeight.bold),
      ),
      
      style: ElevatedButton.styleFrom(
        backgroundColor: myBackgroundColor ?? Theme.of(context).primaryColor,
        padding: const EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
      ),
    );
  }
}