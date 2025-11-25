import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/cart_cubit/cart_cubit.dart';
import 'package:ecommerce_app/model/mycart_model.dart';
import 'package:ecommerce_app/view/widgets/counter_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartWidget extends StatelessWidget {
  const CartWidget({super.key, required this.myCartModel});

  final MyCartModel myCartModel;

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<CartCubit>(context);
    final item = myCartModel.cartId;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 220,
        width: double.infinity,
        padding: const EdgeInsets.all(12),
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
          children: [
            // 🖼️ صورة المنتج
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: item.image,
                width: 120,
                height: 120,
                fit: BoxFit.cover,
                errorWidget: (context, url, error) => const Icon(
                  Icons.broken_image,
                  color: Colors.grey,
                  size: 50,
                ),
              ),
            ),

            const SizedBox(width: 12),

  
            Expanded(
              child: BlocBuilder<CartCubit, CartState>(
                bloc: cubit,
                buildWhen: (previous, current) =>
                    current is QuantityChanged &&
                    current.itemid == myCartModel.cartId.id.toString(),
                builder: (context, state) {
                  final quantity = state is QuantityChanged
                      ? state.quantity
                      : myCartModel.quantity;

      
                  final totalPrice = item.price * quantity;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),

                      Text(
                        "Size: ${myCartModel.size}",
                        style: const TextStyle(fontSize: 14, color: Colors.black54),
                      ),

                      const SizedBox(height: 10),

            
                      Text(
                        "${totalPrice.toStringAsFixed(2)} EGP",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green.shade700,
                        ),
                      ),

                      const Spacer(),

               
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          CounterWidget(
                            value: quantity,
                            itemid: myCartModel.cartId.id.toString(),
                            cubit: cubit,
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
