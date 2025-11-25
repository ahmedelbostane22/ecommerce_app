// import 'package:bloc/bloc.dart';
// import 'package:ecommerce_app/model/item_model.dart';
// import 'package:ecommerce_app/services/home_services.dart';
// import 'package:ecommerce_app/services/AuthService.dart';
// import 'package:meta/meta.dart';

// part 'fav_state.dart';

// class FavCubit extends Cubit<FavState> {
//   final HomeServices homeServices;
//   final AuthserviceImp _authservice;

//   final ItemModel item; // كل Cubit مسؤول عن عنصر واحد فقط

//   FavCubit({required this.homeServices, required this.item, AuthserviceImp? authservice})
//       : _authservice = authservice ?? AuthserviceImp(),
//         super(FavInitial()) {
//     _loadInitialState();
//   }

//   Future<void> _loadInitialState() async {
//     try {
//       final currentUser = _authservice.currentUser();
//       if (currentUser != null) {
//         final favItems = await homeServices.fetchFav(currentUser.uid);
//         final isFav = favItems.any((i) => i.id == item.id);
//         emit(SetFavoritesSuccess(item: item, isFavorite: isFav));
//       }
//     } catch (_) {}
//   }

//   Future<void> toggleFavorite() async {
//     emit(SetFavoritesLoading(item: item));
//     try {
//       final currentUser = _authservice.currentUser();
//       if (currentUser == null) throw Exception("User not logged in");

//       final favItems = await homeServices.fetchFav(currentUser.uid);
//       final isFav = favItems.any((i) => i.id == item.id);

//       if (isFav) {
//         await homeServices.removeFromFavorites(userId: currentUser.uid, item: item);
//       } else {
//         await homeServices.addToFavorites(userId: currentUser.uid, item: item);
//       }

//       emit(SetFavoritesSuccess(item: item, isFavorite: !isFav));
//     } catch (e) {
//       emit(SetFavoritesError(item: item, message: e.toString()));
//     }
//   }
// }
