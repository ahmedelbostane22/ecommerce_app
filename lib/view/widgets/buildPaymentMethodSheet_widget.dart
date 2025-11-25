import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/constant/App_routes.dart';
import 'package:ecommerce_app/Add_card_cubit/add_card_payment_cubit.dart';
import 'package:ecommerce_app/model/Add_CardPayment_model.dart';
import 'package:ecommerce_app/view/widgets/main_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BuildPaymentMethodSheet extends StatelessWidget {
  const BuildPaymentMethodSheet({super.key});
  // final AddCardPaymentModel selectedCard;

  @override
  Widget build(BuildContext context) {
    final addCardPaymentCubit = BlocProvider.of<AddCardPaymentCubit>(context);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(top: 30, left: 12, right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                "Payment Method",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<AddCardPaymentCubit, AddCardPaymentState>(
              bloc: addCardPaymentCubit,
              buildWhen: (previous, current) =>
                  current is fetchCardPaymentLoading ||
                  current is fetchCardPaymentSuccess ||
                  current is fetchCardPaymentError,
              builder: (context, state) {
                if (state is fetchCardPaymentLoading) {
                  return const Center(
                    child: CircularProgressIndicator.adaptive(),
                  );
                } else if (state is fetchCardPaymentError) {
                  return Center(child: Text(state.message));
                } else if (state is fetchCardPaymentSuccess) {
                  final cardPaymentList = state.cardPaymentList;

                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: cardPaymentList.length,
                    itemBuilder: (context, index) {
                      final card = cardPaymentList[index];
                      return Card(
                        elevation: 0,
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        color: Colors.grey[200],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              // صورة اللوجو
                              CachedNetworkImage(
                                imageUrl:
                                    'https://logosmarcas.net/wp-content/uploads/2020/09/Mastercard-Simbolo.jpg',
                                height: 60,
                                width: 60,
                              ),
                              const SizedBox(width: 12),

                              // تفاصيل البطاقة كلها داخل Expanded
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "MasterCard",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      card.cardNumber,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            "Exp: ${card.expiryDate}",
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: Colors.black54,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            card.cardHolderName,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.end,
                                            style: const TextStyle(
                                              color: Colors.black54,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              BlocBuilder<
                                AddCardPaymentCubit,
                                AddCardPaymentState
                              >(
                                bloc: addCardPaymentCubit,
                                buildWhen: (previous, current) =>
                                    current is PaymentMethodChosen ||
                                    current is fetchCardPaymentSuccess ||
                                    current is fetchCardPaymentError ||
                                    current is fetchCardPaymentLoading,

                                builder: (context, state) {
                                  return Container(
                                    child: Radio<String>(
                                      value: card.id,
                                      groupValue: cardPaymentList.isNotEmpty
                                          ? cardPaymentList
                                                .firstWhere(
                                                  (c) => c.isSelected == true,
                                                  orElse: () =>
                                                      cardPaymentList.first,
                                                )
                                                .id
                                          : null,
                                      onChanged: (value) {
                                        addCardPaymentCubit.changePaymentMethod(
                                          card.id,
                                        );
                                      },
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                } else {
                  return const SizedBox();
                }
              },
            ),

            // 🔹 زر لإضافة كارت جديد
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                elevation: 0,
                color: Colors.grey[200],
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  leading: const CircleAvatar(child: Icon(Icons.add)),
                  title: const Text("Add New Card"),
                  onTap: () {
                    Navigator.of(context).pushNamed(
                      App_routes.addPaymentPage,
                      arguments: addCardPaymentCubit,
                    );
                  },
                ),
              ),
            ),

            // 🔹 زر الاستمرار
            BlocConsumer<AddCardPaymentCubit, AddCardPaymentState>(
              bloc: addCardPaymentCubit,
              listenWhen: (previous, current) =>
                  current is ConfirmPaymentSuccess ||
                  current is ConfirmPaymentError,
              listener: (context, state) {
                if (state is ConfirmPaymentSuccess) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("✅ Payment confirmed successfully!"),
                      backgroundColor: Colors.green,
                    ),
                  );

                  // بعد النجاح يروح لصفحة الـ checkout
                  Navigator.of(context).pushNamed(App_routes.checkoutPage);
                } else if (state is ConfirmPaymentError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("❌ ${state.message}"),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              buildWhen: (previous, current) =>
                  current is PaymentMethodChosen ||
                  current is ConfirmPaymentLoading ||
                  current is ConfirmPaymentSuccess ||
                  current is ConfirmPaymentError ||
                  current is fetchCardPaymentSuccess,
              builder: (context, state) {
                if (state is PaymentMethodChosen) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: MainButtonWidget(
                      textColor: Colors.white,
                      text: "Confirm Payment",
                      onTap: () {
                        addCardPaymentCubit.confirmPaymentMethod();
                      },
                    ),
                  );
                } else if (state is ConfirmPaymentLoading) {
                  return const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Center(child: CircularProgressIndicator.adaptive()),
                  );
                } else {
                  return const SizedBox();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
