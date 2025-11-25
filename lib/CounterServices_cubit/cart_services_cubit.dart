import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/CounterServices_cubit/cart_services_state.dart';
import 'package:ecommerce_app/model/mycart_model.dart';
import 'package:ecommerce_app/services/AddToCart_service.dart';
import 'package:ecommerce_app/services/AuthService.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit(this.cartService, this.auth) : super(const CartInitial());

  final AddToCartService cartService;
  final AuthserviceImp auth;

  String get userId => auth.currentUser()!.uid;

  // ---------------------------------------------------
  // 🔥 Helper: Calculate subtotal
  // ---------------------------------------------------
  double _calculateSubtotal(List<MyCartModel> items) {
    return items.fold(
      0.0,
      (prev, item) => prev + (item.cartId.price * item.quantity),
    );
  }

  // ---------------------------------------------------
  // 📌 Fetch Cart
  // ---------------------------------------------------
  Future<void> fetchCart() async {
    try {
      emit(const CartLoading());

      final cartItems = await cartService.getCartItems(userId);
      final subtotal = _calculateSubtotal(cartItems);

      emit(CartLoaded(cartItems: cartItems, subtotal: subtotal));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  // ---------------------------------------------------
  // 📌 Add To Cart
  // ---------------------------------------------------
  Future<void> addToCart(MyCartModel item) async {
    try {
      emit(const CartLoading());

      await cartService.addToCart(item, userId);
      final updated = await cartService.getCartItems(userId);

      emit(CartLoaded(
        cartItems: updated,
        subtotal: _calculateSubtotal(updated),
      ));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  // ---------------------------------------------------
  // 📌 Remove From Cart
  // ---------------------------------------------------
  Future<void> removeFromCart(MyCartModel item) async {
    try {
      emit(const CartLoading());

      await cartService.removeFromCart(item, userId);
      final updated = await cartService.getCartItems(userId);

      emit(CartLoaded(
        cartItems: updated,
        subtotal: _calculateSubtotal(updated),
      ));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  // ---------------------------------------------------
  // 📌 Increment Quantity
  // ---------------------------------------------------
  Future<void> increment(MyCartModel item) async {
    try {
      emit(const CartLoading());

      item.quantity += 1;
      await cartService.addToCart(item, userId);

      final updated = await cartService.getCartItems(userId);
      emit(CartLoaded(
        cartItems: updated,
        subtotal: _calculateSubtotal(updated),
      ));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  // ---------------------------------------------------
  // 📌 Decrement Quantity
  // ---------------------------------------------------
  Future<void> decrement(MyCartModel item) async {
    try {
      emit(const CartLoading());

      if (item.quantity > 1) {
        item.quantity -= 1;
        await cartService.addToCart(item, userId);
      } else {
        await cartService.removeFromCart(item, userId);
      }

      final updated = await cartService.getCartItems(userId);
      emit(CartLoaded(
        cartItems: updated,
        subtotal: _calculateSubtotal(updated),
      ));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }
}
