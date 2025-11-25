import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/CheckoutCubit/checkout_cubit.dart';
import 'package:ecommerce_app/constant/App_routes.dart';
import 'package:ecommerce_app/Add_card_cubit/add_card_payment_cubit.dart';
import 'package:ecommerce_app/model/Add_CardPayment_model.dart';
import 'package:ecommerce_app/model/add_loction_model.dart';
import 'package:ecommerce_app/view/widgets/Add_locatin_widget.dart';
import 'package:ecommerce_app/view/widgets/Add_newCard_widget.dart';
import 'package:ecommerce_app/view/widgets/buildPaymentMethodSheet_widget.dart';
import 'package:ecommerce_app/view/widgets/checkoutheader_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  Widget buildPaymentItems(
    BuildContext context,
    AddCardPaymentModel? cardPayment,
  ) {
    final checkoutcubit = BlocProvider.of<CheckoutCubit>(context);
    final cardcubit = BlocProvider.of<AddCardPaymentCubit>(context);
    if (cardPayment == null) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: SizedBox(
          child: AddLocatingWidget(
            onTap: () {
              final cubit = context.read<CheckoutCubit>();
              Navigator.of(context, rootNavigator: true)
                  .pushNamed(App_routes.addPaymentPage, arguments: cardcubit)
                  .then((value) async {
                   
                      checkoutcubit.getCheckout();
                      await cardcubit.fetchPaymentMethods();
                    
                  });
            },
            height: 80,
            width: double.infinity,
            title: "Add your payment method",
            color: const Color(0xFF7E57C2),
            textColor: Colors.white,
          ),
        ),
      );
    } else {
      return AddNewCardWidget(
        
        cardPayment: cardPayment,
        onTap: () {
 final addCardCubit = context.read<AddCardPaymentCubit>();
addCardCubit.fetchPaymentMethods(); // جلب البيانات أولًا

showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  backgroundColor: Colors.white,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  ),
  builder: (context) {
    return BlocProvider.value(
      value: addCardCubit,
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.6,
        child: BuildPaymentMethodSheet(),
      ),
    );
  },
);

        },  
      );
    }
  }

  Widget buildAddressItems(BuildContext context, AddLocationModel? address) {
    if (address != null) {
      return Row(
        children: [
          CachedNetworkImage(imageUrl: address.image!, height: 80, width: 80),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${address.city}, ${address.country}",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                address.street,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
          SizedBox(width: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                onTap: () => Navigator.of(context)
                    .pushNamed(App_routes.addAddress)
                    .then(
                      (value) => context.read<CheckoutCubit>().getCheckout(),
                    ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(50),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade400,
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Icon(Icons.location_on),
                ),
              ),
            ],
          ),
        ],
      );
    } else {
      return AddLocatingWidget(
        onTap: () {
          final cubit = context.read<CheckoutCubit>();
          Navigator.of(
            context,
            rootNavigator: true,
          ).pushNamed(App_routes.addAddress).then((value) {
            if (value == true && cubit.state is CheckoutLoaded) {
              cubit.getCheckout();
            }
          });
        },
        height: 80,
        width: double.infinity,
        title: "Add your address",
        color: const Color(0xFF7E57C2),
        textColor: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            final cubit = CheckoutCubit();
            cubit.getCheckout();
            return cubit;
          },
        ),
        BlocProvider(create: (context) => AddCardPaymentCubit()
        
        
        
        ),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('Checkout Page')),
        body: Builder(
          builder: (context) {
            final cubit = context.read<CheckoutCubit>();

            return BlocBuilder<CheckoutCubit, CheckoutState>(
              bloc: cubit,
              buildWhen: (previous, current) =>
                  current is CheckoutLoaded ||
                  current is CheckoutLoading ||
                  current is CheckoutError,
              builder: (context, state) {
                if (state is CheckoutLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is CheckoutError) {
                  return Center(child: Text(state.message));
                } else if (state is CheckoutLoaded) {
                  final checkoutItem = state.checkoutItem;
                  final chosenCardPayment = state.chosenCardPayment;
                  final chosenAddress = state.chosenAddress;

                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        buildAddressItems(context, chosenAddress),
                        const SizedBox(height: 16),

                        // 🛒 المنتجات في الفاتورة
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: checkoutItem.length,
                          itemBuilder: (context, index) {
                            return Container(
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: CachedNetworkImage(
                                      imageUrl:
                                          checkoutItem[index].cartId.image,
                                      height: 70,
                                      width: 70,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          checkoutItem[index].cartId.title,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '//${checkoutItem[index].cartId.price * checkoutItem[index].quantity} EGP',
                                          style: const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    'Qty: ${checkoutItem[index].quantity}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 16),

                        CheckoutHeaderWidget(
                          title: 'number of products',
                          numberProducts: state.numberOfItems,
                          total: state.totalPrice,
                          address:
                              "${chosenAddress?.city} , ${chosenAddress?.street} , ${chosenAddress?.country}",
                          icon: Icons.edit,
                          onTap: () {
                            debugPrint("edit address");
                          },
                        ),

                        const SizedBox(height: 30),

                        buildPaymentItems(
                          context,
                          chosenCardPayment,
                        ), // حاليًا مفيش كارت محفوظ

                        const SizedBox(height: 50),

                        Align(
                          alignment: Alignment.center,
                          child: SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              child: const Text(
                                "Place Order",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
            );
          },
        ),
      ),
    );
  }
}
