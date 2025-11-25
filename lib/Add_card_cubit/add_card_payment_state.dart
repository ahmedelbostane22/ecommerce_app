part of 'add_card_payment_cubit.dart';

@immutable
sealed class AddCardPaymentState {}

final class AddCardPaymentInitial extends AddCardPaymentState {}

final class AddCardPaymentLoading extends AddCardPaymentState {}

final class AddCardPaymentSuccess extends AddCardPaymentState {
  final AddCardPaymentModel newCard;
  AddCardPaymentSuccess(this.newCard);
}

final class AddCardPaymentError extends AddCardPaymentState {
  final String message;
  AddCardPaymentError(this.message);
}

// 🔹 Fetch Cards
final class fetchCardPaymentLoading extends AddCardPaymentState {}

final class fetchCardPaymentSuccess extends AddCardPaymentState {
  final List<AddCardPaymentModel> cardPaymentList;
  // final AddCardPaymentModel? chosenCardPayment;


  fetchCardPaymentSuccess(  this.cardPaymentList, );
}

final class fetchCardPaymentError extends AddCardPaymentState {
  final String message;
  fetchCardPaymentError(this.message);
}

// 🔹 When user chooses a card from UI
class PaymentMethodChosen extends AddCardPaymentState {


  final AddCardPaymentModel chosenCardPayment;

  PaymentMethodChosen( this.chosenCardPayment, );
}

class PaymentMethodChosenError extends AddCardPaymentState {
  final String message;
  PaymentMethodChosenError(this.message);
}

// 🔹 Confirm Payment
class ConfirmPaymentLoading extends AddCardPaymentState {

}

class ConfirmPaymentSuccess extends AddCardPaymentState {
  
}

class ConfirmPaymentError extends AddCardPaymentState {
  final String message;
  ConfirmPaymentError(this.message);
}
