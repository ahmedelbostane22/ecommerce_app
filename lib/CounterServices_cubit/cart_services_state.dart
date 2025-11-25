import 'package:ecommerce_app/model/mycart_model.dart';

sealed class CartState {
  const CartState();
}

final class CartInitial extends CartState {
  const CartInitial();
}

final class CartLoading extends CartState {
  const CartLoading();
}

final class CartLoaded extends CartState {
  final List<MyCartModel> cartItems;
  final double subtotal;

  const CartLoaded({
    required this.cartItems,
    required this.subtotal,
  });

  CartLoaded copyWith({
    List<MyCartModel>? cartItems,
    double? subtotal,
  }) {
    return CartLoaded(
      cartItems: cartItems ?? this.cartItems,
      subtotal: subtotal ?? this.subtotal,
    );
  }
}

final class CartError extends CartState {
  final String message;
  const CartError(this.message);
}
