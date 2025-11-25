import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/model/Add_CardPayment_model.dart';
import 'package:flutter/material.dart';

class AddNewCardWidget extends StatelessWidget {
  final AddCardPaymentModel cardPayment;
  final VoidCallback? onTap;
  
  const AddNewCardWidget({super.key, required this.cardPayment,required this.onTap});
  

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        leading:
        CircleAvatar(child:  CachedNetworkImage(
          imageUrl: 'https://logosmarcas.net/wp-content/uploads/2020/09/Mastercard-Simbolo.jpg',
          height: 50,
          width: 50,
        ),
        ),
        title: const Text("MasterCard"),
        subtitle: Text(cardPayment.cardNumber),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),

        onTap: onTap,
      ),
    );
  }
}
