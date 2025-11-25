part of 'favorite_cubit.dart';

@immutable
sealed class FavoriteState {}

final class FavoriteInitial extends FavoriteState {}

final class SetFavoriteLoading extends FavoriteState {}

final class SetFavoriteSuccess extends FavoriteState {
  final List<ItemModel> items;

  SetFavoriteSuccess({required this.items});
}

final class SetFavoriteError extends FavoriteState {
  final String message;
  SetFavoriteError({required this.message});
}

final class RemoveFavoriteLoading extends FavoriteState {}

final class RemoveFavoriteSuccess extends FavoriteState {
  final String itemId;
  RemoveFavoriteSuccess({required this.itemId});
}

final class RemoveFavoriteError extends FavoriteState {
  final String message;
  RemoveFavoriteError({required this.message});
}
