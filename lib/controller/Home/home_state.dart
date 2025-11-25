part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}
final class HomeLoading extends HomeState {}
// final class HomeLoaded extends HomeState {
//   final List <ItemModel> items;
//   final List <BannerhomeModel> banners;
//   final List <ItemModel> products;
//   HomeLoaded({ required this.products, required this.items, required this.banners, });
// }


final class HomeLoaded extends HomeState{
   final List <ItemModel>products;
   final List <BannerhomeModel>banners;
   final List <CategoryModel>categories;
  HomeLoaded( { required this.categories, required this.banners, required this.products});
   

}









final class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}


final class SetFavoritesLoading extends HomeState {
  final String productId;
  SetFavoritesLoading(this.productId);
}
final class SetFavoritesSuccess extends HomeState {
  final ItemModel product;
  final bool isFavorite;
  final String productId;
  SetFavoritesSuccess({required this.productId,  required this.isFavorite , required this.product});
}
final class SetFavoritesError extends HomeState {
  final String productId;
  final String message;
  SetFavoritesError(this.message, this.productId);
}