import 'package:ecommerce_app/cart_cubit/cart_cubit.dart';
import 'package:ecommerce_app/constant/App_routes.dart';
import 'package:ecommerce_app/model/mycart_model.dart';
import 'package:ecommerce_app/view/widgets/cart_widget.dart';
import 'package:ecommerce_app/view/widgets/counterServices_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<CartCubit>(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: BlocBuilder<CartCubit, CartState>(
        bloc: cubit,

        // 🔹 مهم جدًا عشان ما تعيدش بناء الصفحة لما الكمية بس تتغير
        buildWhen: (previous, current) =>
            current is CartLoaded ||
            current is CartLoading ||
            current is CartError,

        builder: (context, state) {
          if (state is CartLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is CartError) {
            return Center(child: Text(state.message));
          }

          if (state is CartLoaded) {
            final List<MyCartModel> cart = state.cartAdded;
            final subtotal = state.subtotal;

            if (cart.isEmpty) {
              return const Center(
                child: Text(
                  "Your cart is empty 🛒",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              );
            }

            // 🔹 نحسب subtotal, shipping, total هنا

            return Column(
              children: [
                // ✅ الجزء المتحرك
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 120),
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      return CartWidget(myCartModel: cart[index]);
                        // return SizedBox(
                        //   height: 100,
                        //   child: CounterservicesWidget(
                        //     item: cart[index],
                        //     cubit: cubit,
                        //   ),
                        // );
                      
                    },
                  ),
                ),

                // ✅ الجزء الثابت
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade400,
                        blurRadius: 8,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      BlocBuilder<CartCubit, CartState>(
                        bloc: BlocProvider.of<CartCubit>(context),
                        buildWhen: (previous, current) =>
                            current is SubtotalUpdate || current is CartLoaded,
                        builder: (context, state) {
                          double subtotal = 0;

                          // أول مرة - من CartLoaded
                          if (state is CartLoaded) {
                            subtotal = state.subtotal;
                          }
                          // عند التحديث - من SubtotalUpdate
                          else if (state is SubtotalUpdate) {
                            subtotal = state.subtotal;
                          }

                          return Column(
                            children: [
                              _buildRow(
                                "Subtotal:",
                                "${subtotal.toStringAsFixed(2)} EGP",
                              ),
                              _buildRow("Shipping:", "20.00 EGP"),
                              const Divider(),
                              _buildRow(
                                "Total:",
                                "${(subtotal + 20).toStringAsFixed(2)} EGP",
                                isBold: true,
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(
                            context,
                            rootNavigator: true,
                          ).pushNamed(App_routes.checkoutPage);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        child: const Text(
                          "Checkout",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  // 🔹 دالة مساعدة لتنسيق الصفوف
  Widget _buildRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
