part of 'product_details_cubit.dart';

@immutable
sealed class ProductDetailsState {}

final class ProductDetailsInitial extends ProductDetailsState {}

final class ProductDetailsLoading extends ProductDetailsState {}

final class ProductDetailsLoaded extends ProductDetailsState {
  final ItemModel item;
  final bool isFavorite;


  ProductDetailsLoaded({required this.isFavorite,  required this.item});

}


final class ProductDetailsError extends ProductDetailsState {
  final String message;
  ProductDetailsError(this.message);
}




final class CartAdded extends ProductDetailsState {
  final String itemid;
  CartAdded({required this.itemid});
  
}




final class QuantityLoaded extends ProductDetailsState {
  final int quantity;
  QuantityLoaded({required this.quantity} );
}



class SizeSelected  extends ProductDetailsState {
  final ItemSize size;
  SizeSelected({required this.size});
}

final class ProductAddingToCart extends ProductDetailsState {}

final class productfavorited extends ProductDetailsState {
  final String itemid;
  productfavorited({required this.itemid});
}