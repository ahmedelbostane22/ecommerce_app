import 'package:flutter/material.dart';

class CheckoutHeaderWidget extends StatelessWidget {
  final String title;
  final int? numberProducts;
  final double? total;
  final Color? textColor;
  final VoidCallback? onTap;
  final IconData? icon;
  final String? address;

  const CheckoutHeaderWidget({
    super.key,
    required this.title,
    this.numberProducts,
    this.total,
    this.textColor,
    this.onTap,
    this.icon,
    this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      // margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 🟢 المعلومات (العنوان - العدد - السعر - العنوان)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (numberProducts != null) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: textColor ?? Colors.green,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          numberProducts.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),

                // 🟡 السعر الكلي
                if (total != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Total: \$${total!.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ],

                // 🟢 العنوان
                if (address != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 18, color: Colors.grey),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          address!,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          // ✏️ زر التعديل
          if (onTap != null)
            InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: onTap,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.edit, size: 20, color: Colors.black54),
              ),
            ),
        ],
      ),
    );
  }
}
