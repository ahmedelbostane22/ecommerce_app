import 'package:ecommerce_app/model/add_loction_model.dart';
import 'package:flutter/material.dart';

class AddLocatingWidget extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final Color? color;
  final Color? textColor;
  final double? height;
  final double? width;
  final IconData? icon;
  final AddLocationModel? addLocationModel;

  const AddLocatingWidget({
    super.key,
    required this.onTap,
    required this.title,
    this.color,
    this.textColor,
    this.height,
    this.width, this.icon, this.addLocationModel,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      
      splashColor: Colors.grey.withOpacity(0.2),
      highlightColor: Colors.grey.withOpacity(0.1),
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        height: height ?? 100, // القيمة الافتراضية 100
        width: width ?? double.infinity, // القيمة الافتراضية تاخد العرض كله
        decoration: BoxDecoration(
          color: color ?? Colors.grey[200],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             if(icon != null) 
              Icon(icon, size: 30, color: textColor ?? Colors.grey),
              const SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: textColor ?? Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
