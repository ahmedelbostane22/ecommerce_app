import 'package:flutter/material.dart';

class CounterWidget extends StatelessWidget {
  final int value;
  final String itemid;
  final dynamic cubit;

  const CounterWidget({
    super.key,
    required this.value,
    required this.itemid,
    this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        width: 150,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // زرار -
            _buildCircleButton(
              icon: Icons.remove,
              onTap: () => cubit?.decrement(itemid),
            ),

            // العدد
            Text(
              value.toString(),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            // زرار +
            _buildCircleButton(
              icon: Icons.add,
              onTap: () => cubit?.increment(itemid),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCircleButton({required IconData icon, required VoidCallback onTap}) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 2, // ظل خفيف
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        splashColor: Colors.blue.withOpacity(0.3), // لون التأثير عند الضغط
        highlightColor: Colors.blue.withOpacity(0.1),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(icon, size: 20, color: Colors.black87),
        ),
      ),
    );
  }
}
