import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/model/mycart_model.dart';
import 'package:ecommerce_app/services/AuthService.dart';
import 'package:ecommerce_app/services/cart_services.dart';
import 'package:flutter/foundation.dart';
import 'package:meta/meta.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final cartServies = CartServicesImp();
  final _authservice = AuthserviceImp();

  List<MyCartModel> cartItems = [];

  // Fetch cart items
  Future<void> getCart() async {
    try {
      emit(CartLoading());

      final currentUser = _authservice.currentUser();
      if (currentUser == null) {
        emit(CartError(message: "No logged in user"));
        return;
      }

      cartItems = await cartServies.getCartItems(currentUser.uid);

      final subtotal = _calculateSubtotal();

      emit(CartLoaded(cartAdded: cartItems, subtotal: subtotal));

    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  // Add quantity
  void increment(String itemId) {
    final index = cartItems.indexWhere(
        (item) => item.cartId.id.toString() == itemId);

    if (index == -1) return;

    cartItems[index] =
        cartItems[index].copyWith(quantity: (cartItems[index].quantity ?? 1) + 1);

    emit(CartLoaded(cartAdded: List.from(cartItems), subtotal: _calculateSubtotal()));
  }

  // Reduce quantity
  void decrement(String itemId) {
    final index = cartItems.indexWhere(
        (item) => item.cartId.id.toString() == itemId);

    if (index == -1) return;

    if ((cartItems[index].quantity ?? 1) > 1) {
      cartItems[index] = cartItems[index]
          .copyWith(quantity: (cartItems[index].quantity ?? 1) - 1);

      emit(CartLoaded(cartAdded: List.from(cartItems), subtotal: _calculateSubtotal()));
    }
  }

  // Remove from cart
  Future<void> removeItem(MyCartModel model) async {
    try {
      final user = _authservice.currentUser();
      if (user == null) return;

      await cartServies.removeFromCart(model, user.uid);

      cartItems.removeWhere(
          (item) => item.cartId.id == model.cartId.id);

      emit(CartLoaded(cartAdded: List.from(cartItems), subtotal: _calculateSubtotal()));

    } catch (e) {
      emit(CartError(message: e.toString()));
    }
  }

  // Calculate subtotal
  double _calculateSubtotal() {
    return cartItems.fold(
      0,
      (total, item) =>
          total + ((item.cartId.price ?? 0) * (item.quantity ?? 1)),
    );
  }
}
