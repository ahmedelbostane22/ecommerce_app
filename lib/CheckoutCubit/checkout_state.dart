part of 'checkout_cubit.dart';

@immutable
sealed class CheckoutState {}

final class CheckoutInitial extends CheckoutState {}

final class CheckoutLoading extends CheckoutState {}
final class CheckoutLoaded extends CheckoutState {
  final List<MyCartModel> checkoutItem;
  final double totalPrice;
  final int numberOfItems;
  final AddCardPaymentModel? chosenCardPayment;
  final AddLocationModel? chosenAddress;

  CheckoutLoaded({
    required this.checkoutItem,
    required this.totalPrice,
    required this.numberOfItems,
    required this.chosenCardPayment,
    required this.chosenAddress,
  });
}

final class CheckoutError extends CheckoutState {
  final String message;
  CheckoutError({required this.message});
}
