part of 'cart_cubit.dart';

@immutable
sealed class CartState {}

final class CartInitial extends CartState {}
final class CartLoading extends CartState {}
final class CartLoaded extends CartState {
  
  final List<MyCartModel> cartAdded;
  final double subtotal;
  
  CartLoaded({required this.subtotal , required this.cartAdded});
  
}
final class CartError extends CartState {
  final String message;
  CartError( {required this.message});
}


final class CartAddingToCart extends CartState {}
final class CartAdded extends CartState {
  
}
final class CartAddingError extends CartState {
  final String message;
  CartAddingError( {required this.message});
}

final class QuantityChanged extends CartState {
  final int quantity;
  final String itemid;
  QuantityChanged({required this.quantity , required this.itemid});
}

final class SubtotalUpdate extends CartState {
  final double subtotal;
  SubtotalUpdate({required this.subtotal});
}