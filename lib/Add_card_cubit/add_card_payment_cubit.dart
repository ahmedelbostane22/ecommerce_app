import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/model/Add_CardPayment_model.dart';
import 'package:ecommerce_app/services/AuthService.dart';
import 'package:ecommerce_app/services/checkout_service.dart';
import 'package:meta/meta.dart';

part 'add_card_payment_state.dart';

class AddCardPaymentCubit extends Cubit<AddCardPaymentState> {
  AddCardPaymentCubit() : super(AddCardPaymentInitial());

  String? selectedCardId;
  final checkoutServices = CheckoutServiceimp();
  final authServices = AuthserviceImp();

  Future<void> addNewCard({
    required String cardNumber,
    required String cvv,
    required String expiryDate,
    required String cardHolderName,
    required String password,
  }) async {
    emit(AddCardPaymentLoading());
    try {
      // إنشاء كارت جديد
      final newCard = AddCardPaymentModel(
        id: DateTime.now().toIso8601String(),
        cardNumber: cardNumber,
        cvv: cvv,
        expiryDate: expiryDate,
        cardHolderName: cardHolderName,
        password: password,
      );

      final currentUser = authServices.currentUser();
      await checkoutServices.addPaymentMethod(currentUser!.uid, newCard);

      // await Future.delayed(const Duration(seconds: 2));

      // cardPaymentList.add(newCard);

      emit(AddCardPaymentSuccess(newCard));
    } catch (e) {
      emit(AddCardPaymentError(e.toString()));
    }
  }

  //  Future <void> fetchCardPayment() async {
  //   emit(fetchCardPaymentLoading());

  // try {

  //   final checkoutServices = CheckoutServiceimp();
  //   final authServices = AuthserviceImp();
  //   final currentUser = authServices.currentUser();
  //   final cardPaymentservices = await checkoutServices.getPaymentMethod(currentUser!.uid);

  //   await Future.delayed(const Duration(seconds: 2)); // تمثيل تحميل الداتا

  //   if (cardPaymentList.isNotEmpty) {
  //     // ✅ أول كارت بيكون مختار افتراضيًا
  //     cardPaymentList[0] = cardPaymentList[0].copyWith(isSelected: true);

  //     emit(fetchCardPaymentSuccess(cardPaymentList));

  //     // ✅ كمان نبعث حدث إن تم اختيار الكارت الأول (عشان الزر يظهر)
  //     emit(PaymentMethodChosen(cardPaymentList[0]));
  //   } else {
  //     emit(fetchCardPaymentError("No Cards Found"));
  //   }

  // } catch (e) {
  //   emit(fetchCardPaymentError(e.toString()));

  // }

  // }

  Future<void> fetchPaymentMethods() async {
    emit(fetchCardPaymentLoading());
    try {
      final currentUser = authServices.currentUser();

      // 1) هات الكروت من Firestore
      final paymentCards = await checkoutServices.getPaymentMethod(
        currentUser!.uid,
      );

      // 2) ابعت الليست دي صح
      emit(fetchCardPaymentSuccess(paymentCards));

      // 3) لو فيه كارت مختار — ابعته
      if (paymentCards.isNotEmpty) {
        final chosenPaymentMethod = paymentCards.firstWhere(
          (element) => element.isSelected == true,
          orElse: () => paymentCards.first,
        );

        selectedCardId = chosenPaymentMethod.id;

        emit(PaymentMethodChosen(chosenPaymentMethod));
      }
    } catch (e) {
      emit(fetchCardPaymentError(e.toString()));
    }
  }

  Future<void> changePaymentMethod(String id) async {
    selectedCardId = id;

    try {
      final currentUser = authServices.currentUser();

      // جلب كل الكروت
      final paymentCards = await checkoutServices.getPaymentMethod(
        currentUser!.uid,
      );

      if (paymentCards.isEmpty) {
        emit(fetchCardPaymentError("No cards found"));
        return;
      }

      // عمل unselect لكل الكروت
      final updatedCards = paymentCards.map<AddCardPaymentModel>((card) {
        return card.copyWith(isSelected: card.id == id);
      }).toList();

      // رجّع الليست للـ UI
      emit(fetchCardPaymentSuccess(updatedCards));

      // ابعت الكارت المختار لوحده
      final chosenCard = updatedCards.firstWhere(
        (c) => c.id == id,
        orElse: () => updatedCards.first,
      );
      emit(PaymentMethodChosen(chosenCard));
    } catch (e) {
      emit(fetchCardPaymentError(e.toString()));
    }
  }

Future<void> confirmPaymentMethod() async {
  emit(ConfirmPaymentLoading());
  try {
    final currentUser = authServices.currentUser();
    if (currentUser == null) {
      emit(ConfirmPaymentError("No current user"));
      return;
    }

    final previousChosenPayment = await checkoutServices.getPaymentMethod(
      currentUser.uid,
      true,
    );

    AddCardPaymentModel? previousChosenPaymentMethod;
    if (previousChosenPayment.isNotEmpty) {
      previousChosenPaymentMethod = previousChosenPayment.first.copyWith(
        isSelected: false,
      );
    }

    if (selectedCardId == null) {
      emit(ConfirmPaymentError("No card selected"));
      return;
    }

    var chosenPaymentMethod = await checkoutServices.getSelectedPaymentMethod(
      currentUser.uid,
      selectedCardId!,
    );
    chosenPaymentMethod = chosenPaymentMethod.copyWith(isSelected: true);

    // لو فيه كارت مختار قبل كده، اعمله unselect
    if (previousChosenPaymentMethod != null) {
      await checkoutServices.addPaymentMethod(
        currentUser.uid,
        previousChosenPaymentMethod,
      );
    }

    // احفظ الكارت الجديد
    await checkoutServices.addPaymentMethod(
      currentUser.uid,
      chosenPaymentMethod,
    );

    emit(ConfirmPaymentSuccess());
  } catch (e) {
    emit(ConfirmPaymentError(e.toString()));
  }
}

}
