import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/model/banner_model.dart';
import 'package:ecommerce_app/model/category_model.dart';
import 'package:ecommerce_app/model/item_model.dart';
import 'package:ecommerce_app/services/AuthService.dart';
import 'package:ecommerce_app/services/home_services.dart';
import 'package:meta/meta.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  final homeServices = HomeServicesImp();
  final AuthserviceImp _authservice = AuthserviceImp();
  // Future<void> fetchHomedata() async {
  //   emit(HomeLoading());
  //   final result = await homeServices.fetchItems();

  //   await Future.delayed(const Duration(seconds: 2));

  //   if (!isClosed) {
  //     emit(HomeLoaded(items: itemsmodel, banners: bannerhomemodel));
  //   }
  // }

  // Future<void> fetchHomedata()async{
  //   emit(HomeLoading());
  //   try{
  //     final product =await homeServices.fetchItems();
  //     final itemModel = itemsmodel;
  //     final bannerModel = bannerhomemodel;
  //     await Future.delayed(const Duration(seconds: 2));
  //     if(!isClosed){
  //       emit(HomeLoaded(items: itemModel, banners: bannerModel
  //       , products: product

  //       ));
  //     }
  //   }catch(e){
  //     emit(HomeError(e.toString()));
  //   }
  // }

  void fetchHomedata() async {
    emit(HomeLoading());
    try {
      final product = await homeServices.fetchItems();
      final currentUser = _authservice.currentUser();
      final List<ItemModel> favoriteProducts = await homeServices.fetchFav(
        currentUser!.uid,
      );

       
      final List<ItemModel> allProducts = product.map((item) {
        final isFavorite=favoriteProducts.any((fav)=>fav.id==item.id);
        return item.copyWith(isFavorite: isFavorite);
      }).toList();
    

      emit(
        HomeLoaded(
          // products: await homeServices.fetchItems(),

          products: allProducts,
          banners: bannerhomemodel,
          categories: await homeServices.fetchCategoriess(),
        ),
      );
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> setFavorite(ItemModel product) async {
    emit(SetFavoritesLoading(product.id));

    try {
      final currentUser = _authservice.currentUser();

      final favoriteProducts = await homeServices.fetchFav(currentUser!.uid);

      final isFavorite = favoriteProducts.any((item) => item.id == product.id);

      final index = itemsmodel.indexWhere((i) => i.id == product.id);
      if (index != -1) {
        itemsmodel[index] = product.copyWith(isFavorite: !isFavorite);
      }

      if (isFavorite) {
        await homeServices.removeFromFavorites(
          userId: currentUser.uid,
          itemId: product.id,
        );
      } else {
        await homeServices.addToFavorites(
          userId: currentUser.uid,
          item: product,
        );
      }

      emit(
        SetFavoritesSuccess(
          product: product.copyWith(isFavorite: !isFavorite),
          isFavorite: !isFavorite,
          productId: product.id,
        ),
      );
    } catch (e) {
      emit(SetFavoritesError(e.toString(), product.id));
    }
  }
}
