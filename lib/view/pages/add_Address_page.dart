import 'package:ecommerce_app/addLoction/add_location_cubit.dart';
import 'package:ecommerce_app/view/widgets/chosenLocation_widget.dart';
import 'package:ecommerce_app/view/widgets/customtextfield_widget.dart';
import 'package:ecommerce_app/view/widgets/main_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddAddressPage extends StatefulWidget {
  const AddAddressPage({super.key});

  @override
  State<AddAddressPage> createState() => _AddAddressPageState();
}

class _AddAddressPageState extends State<AddAddressPage> {
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController countryController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;

  @override
  void dispose() {
    cityController.dispose();
    stateController.dispose();
    countryController.dispose();
    super.dispose();
  }

  void saveAddress(AddLocationCubit cubit) async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    await Future.delayed(const Duration(seconds: 1));

    cubit.addNewLocation(
      city: cityController.text,
      country: countryController.text,
      street: stateController.text,
    );

    setState(() => isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Address saved successfully!')),
    );

    cityController.clear();
    stateController.clear();
    countryController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<AddLocationCubit>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Add Address"), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                CustomTextfieldWidget(
                  title: 'Country',
                  controller: countryController,
                  iconData: Icons.flag,
                  hint: "Enter your country",
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your country';
                    }
                    return null;
                  },
                ),
                CustomTextfieldWidget(
                  title: 'City',
                  controller: cityController,
                  iconData: Icons.location_city,
                  hint: "Enter your city",
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your city';
                    }
                    return null;
                  },
                ),
                CustomTextfieldWidget(
                  title: 'Street',
                  controller: stateController,
                  iconData: Icons.map,
                  hint: "Enter your street",
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your street';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : () => saveAddress(cubit),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text("Confirm", style: TextStyle(fontSize: 16)),
                  ),
                ),
                const SizedBox(height: 50),
                Text(
                  "Saved Address",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 20),

                // ✅ BlocBuilder أساسي لعرض الليست
                BlocBuilder<AddLocationCubit, AddLocationState>(
                  buildWhen: (previous, current) =>
                      current is AddLocationLoaded ||
                      current is AddLocationLoading ||
                      current is AddLocationError,
                  builder: (context, state) {
                    if (state is AddLocationLoading) {
                      return const Center(
                        child: CircularProgressIndicator.adaptive(),
                      );
                    } else if (state is AddLocationError) {
                      return Center(child: Text(state.message));
                    } else if (state is AddLocationLoaded) {
                      final locations = state.locationModel;
                      return Column(
                        children: [
                          // 🟢 قائمة العناوين
                           ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: locations.length,
                            itemBuilder: (context, index) {
                              final location = locations[index];
                              final chosenLocationId = cubit.selectedLocationId;

                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                child: BlocBuilder<AddLocationCubit, AddLocationState>(
                                  buildWhen: (previous, current) =>
                                      current is LocationChosen,
                                  builder: (context, state) {
                                    final chosenLocationId =
                                        cubit.selectedLocationId;
                                         
                                    

                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 6,
                                          ),
                                          child: ChosenlocationWidget(
                                            location: location,
                                            imageurl:
                                                "https://files.seniorweb.nl/uploadedimages/wwwseniorwebnl/thema/tabletsmartphone/apps/google-foto-locatie.png",
                                            borderColor:
                                                chosenLocationId == location.id
                                                ? const Color(0xFF4CAF50)
                                                : Colors.white,
                                            onTap: () => cubit.selectLocation(
                                              location.id,
                                            ),
                                            onDelete: () => cubit
                                                .deleteLocation(location.id),
                                            textColor:
                                                chosenLocationId == location.id
                                                ? Colors.white
                                                : Colors.grey,
                                          ),
                                        );
                                      },
                                
                                ),  
                              );
                            },
                          ),

                          // 🟢 الزر في النهاية
                          BlocBuilder<AddLocationCubit, AddLocationState>(
                            buildWhen: (previous, current) =>
                                current is ConfirmLocationLoading ||
                                current is ConfirmLocationLoaded ||
                                current is ConfirmLocationError,
                            builder: (context, state) {
                              if (state is ConfirmLocationLoading) {
                                return const Center(
                                  child: CircularProgressIndicator.adaptive(),
                                );
                              } else if (state is ConfirmLocationError) {
                                return Center(child: Text(state.message));
                              } else if (state is ConfirmLocationLoaded) {
                                return const Text("Location Confirmed ✅");
                              }

                              return MainButtonWidget(
                                text: "Confirm Location",
                                onTap: () => cubit.confirmLocation(),
                                textColor: Colors.white,
                                backgroundColor: const Color(
                                  0xFF4CAF50,
                                ), // نفس اللون المريح
                              );
                            },
                          ),
                        ],
                      );
                    }
                    return Container();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
