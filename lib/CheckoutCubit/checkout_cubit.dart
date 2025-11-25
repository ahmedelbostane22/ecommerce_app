import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/model/Add_CardPayment_model.dart';
import 'package:ecommerce_app/model/add_loction_model.dart';
import 'package:ecommerce_app/model/mycart_model.dart';
import 'package:ecommerce_app/services/AddLocation_service.dart';
import 'package:ecommerce_app/services/AuthService.dart';
import 'package:ecommerce_app/services/cart_services.dart';
import 'package:ecommerce_app/services/checkout_service.dart';
import 'package:meta/meta.dart';

part 'checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit() : super(CheckoutInitial());
  final authServices = AuthserviceImp();

  Future<void> getCheckout() async {
    emit(CheckoutLoading());
    Future.delayed(const Duration(seconds: 2));
    final currntUser = authServices.currentUser();
    if (currntUser == null) {
      emit(CheckoutError(message: "No logged in user"));
      return;
    }

    // final checkoutItem = cartmodel;
    final checkoutServices = CheckoutServiceimp();
    final cartServices = CartServicesImp();
    final checkoutItem = await cartServices.getCartItems(
      currntUser.uid,
    );

    final locationServices = AddLocationServiceImp();
    final currentUser = authServices.currentUser();

    final totalPrice = checkoutItem.fold(
      0,
      (previousValue, element) =>
          previousValue + element.cartId.price * element.quantity,
    );
    final numberOfItems = checkoutItem.fold(
      0,
      (previousValue, element) => previousValue + element.quantity,
    );
    final AddCardPaymentModel? chosenCardPayment = cardPaymentList.isNotEmpty
        ? cardPaymentList.first
        : null;
    // final chosenAddress =AddLocationModel.locationList.firstWhere((location) => location.isChosen==true ,orElse: () => AddLocationModel.locationList.first);
    final chosenAddress =
        (await locationServices.getLocations(currentUser!.uid)).firstWhere(
          (location) => location.isChosen == true,
          orElse: () => AddLocationModel.locationList.first,
        );

    emit(
      CheckoutLoaded(
        checkoutItem: checkoutItem,
        totalPrice: totalPrice.toDouble() + 20,
        numberOfItems: numberOfItems,
        chosenCardPayment: chosenCardPayment,
        chosenAddress: chosenAddress,
      ),
    );
  }
}
