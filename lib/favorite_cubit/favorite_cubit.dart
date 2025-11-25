import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/model/item_model.dart';
import 'package:ecommerce_app/services/AuthService.dart';
import 'package:ecommerce_app/services/favorite_services.dart';
import 'package:meta/meta.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit() : super(FavoriteInitial());

  final authservice = AuthserviceImp();
  final favoriteServices = FavoriteServicesImp();

  /// 📌 تحميل قائمة المفضلة
  Future<void> getFavorites() async {
    emit(SetFavoriteLoading());

    try {
      final currentUser = authservice.currentUser();
      final favorites = await favoriteServices.fetchFav(currentUser!.uid);

      emit(SetFavoriteSuccess(items: favorites));
    } catch (e) {
      emit(SetFavoriteError(message: e.toString()));
    }
  }

  /// 📌 حذف عنصر من المفضلة
  Future<void> removeFavorite(String id) async {
    emit(RemoveFavoriteLoading());

    try {
      final currentUser = authservice.currentUser();
      await favoriteServices.removeFromFavorites(
        userId: currentUser!.uid,
        itemId: id,
      );

      emit(RemoveFavoriteSuccess(itemId: id));

      /// بعد الحذف رجّع آخر قائمة مفضلات
      getFavorites();
    } catch (e) {
      emit(RemoveFavoriteError(message: e.toString()));
    }
  }
}
