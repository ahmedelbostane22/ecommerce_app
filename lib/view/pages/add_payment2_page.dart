import 'package:ecommerce_app/Add_card_cubit/add_card_payment_cubit.dart';
import 'package:ecommerce_app/view/widgets/customtextfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddPaymentPage extends StatefulWidget {
  const AddPaymentPage({super.key});

  @override
  State<AddPaymentPage> createState() => _AddPaymentPageState();
}

class _AddPaymentPageState extends State<AddPaymentPage> {
  final TextEditingController numberController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();
  final TextEditingController expiryController = TextEditingController();
  final TextEditingController cardHolderController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<AddCardPaymentCubit>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Add Payment Method")),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Form(
            autovalidateMode: AutovalidateMode.onUserInteraction,
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextfieldWidget(
                  title: 'Card Number',
                  controller: numberController,
                  iconData: Icons.credit_card,
                  hint: "XXXX XXXX XXXX XXXX", validator: (value) {
                    return null;
                    },
                ),
                const SizedBox(height: 10),

                // expiry + cvv في نفس السطر
                Row(
                  children: [
                    Expanded(
                      child: CustomTextfieldWidget(
                        title: 'Expiry (MM/YY)',
                        controller: expiryController,
                        iconData: Icons.date_range,
                        hint: 'MM/YY', validator: (value) {
                          return null;
                          },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CustomTextfieldWidget(
                        title: 'CVV',
                        controller: cvvController,
                        iconData: Icons.lock,
                        hint: 'XXX', validator: (value) {
                          return null;
                          },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                CustomTextfieldWidget(
                  title: 'Cardholder Name',
                  controller: cardHolderController,
                  iconData: Icons.person,
                  hint: 'Cardholder Name', validator: (value) {
                    return null;
                    },
                ),
                const SizedBox(height: 10),

                CustomTextfieldWidget(
                  title: 'Password',
                  controller: passwordController,
                  iconData: Icons.lock,
                  hint: 'Password', validator: (value) {
                    return null;
                    },
                ),

                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 40,
                  ),
                  child: SizedBox(
                    height: 50,
                    width: double.infinity,
                    child:
                        BlocConsumer<AddCardPaymentCubit, AddCardPaymentState>(
                          listenWhen: (previous, current) =>
                              current is AddCardPaymentSuccess ||
                              current is AddCardPaymentError,

                          listener: (context, state) {
                            if (state is AddCardPaymentSuccess) {
                            Navigator.pop(context, true);
                            } else if (state is AddCardPaymentError) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Colors.red,
                                  shape: const StadiumBorder(),
                                  content: Text(state.message),
                                ),
                              );
                            }
                          },
                          bloc: cubit,
                          buildWhen: (previous, current) =>
                              current is AddCardPaymentLoading ||
                              current is AddCardPaymentSuccess ||
                              current is AddCardPaymentError,
                          builder: (context, state) {
                            if (state is AddCardPaymentLoading) {
                              return ElevatedButton(
                                onPressed: null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey,
                                  shape: const StadiumBorder(),
                                ),
                                child: const CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              );
                            }
                            return ElevatedButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  cubit.addNewCard(
                                    cardNumber: numberController.text,
                                    cvv: cvvController.text,
                                    expiryDate: expiryController.text,
                                    cardHolderName: cardHolderController.text,
                                    password: passwordController.text,
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      backgroundColor: Colors.red,
                                      shape: StadiumBorder(),
                                      content: Text("Please fill all fields"),
                                    ),
                                  );
                                }
                              },

                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                              ),
                              child: Text(
                                "Add card",
                                style: TextStyle(color: Colors.white),
                              ),
                            );
                          },
                        ),
                  ),
                ),

                // child: AddLocatingWidget(onTap: (){}, title: "Add card", color: Colors.green, textColor: Colors.white, height: 50, width: double.infinity, ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
