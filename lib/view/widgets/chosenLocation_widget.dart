import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/model/add_loction_model.dart';
import 'package:flutter/material.dart';

class ChosenlocationWidget extends StatelessWidget {
  final Color? borderColor;
  final AddLocationModel location;
  final VoidCallback onTap;
  final String imageurl;
  final VoidCallback onDelete;
  final Color textColor;

  const ChosenlocationWidget({
    super.key,
    required this.borderColor,
    required this.location,
    required this.onTap,
    required this.imageurl,
    required this.onDelete,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: borderColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // الصورة
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CachedNetworkImage(
                imageUrl: location.image ?? "https://via.placeholder.com/150",
                height: 60,
                width: 60,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 12),

            // النصوص
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    location.street,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${location.city}, ${location.country}",
                    style: TextStyle(fontSize: 14, color: textColor),
                  ),
                ],
              ),
            ),

            // زر الحذف
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
