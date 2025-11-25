import 'package:flutter/material.dart';

class MainButtonWidget extends StatelessWidget {
  final double height;
  final double width;
  final Color backgroundColor;
  final Color textColor;
  final String text;
  final VoidCallback onTap;
  const MainButtonWidget({
    this.backgroundColor = Colors.green,
    this.height = 50,
    this.width = double.infinity,
    super.key,
    required this.textColor,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: backgroundColor),
        onPressed: onTap,
        child: Text(text, style: TextStyle(color: textColor ,fontSize: 20) ),
      ),
    );
  }
}
