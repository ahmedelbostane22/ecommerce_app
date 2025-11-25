import 'package:ecommerce_app/model/category_model.dart';
import 'package:ecommerce_app/model/item_model.dart';
import 'package:ecommerce_app/services/Api_services.dart';
import 'package:ecommerce_app/services/firestore_services.dart';

abstract class HomeServices {
  Future<List<ItemModel>> fetchItems();
   Future<List<ItemModel>> fetchFav(String userId);
  Future<List<CategoryModel>> fetchCategoriess();
  Future<void> addToFavorites({required String userId, required ItemModel item});
  Future<void> removeFromFavorites({required String userId, required String itemId});
}

class HomeServicesImp implements HomeServices {
  final firestore = FirestoreServices.instance;
  @override
  Future<List<ItemModel>> fetchItems() async {
    final result = await firestore.getCollection<ItemModel>(
      path: ApiServices.products(),
      builder: (data, documentId) => ItemModel.fromMap(data, documentId),
    );
    return result;
  }

  @override
  Future<List<CategoryModel>> fetchCategoriess() async {
    final result = await firestore.getCollection<CategoryModel>(
      path: ApiServices.categories(),
      builder: (data, documentId) => CategoryModel.fromMap(data),
    );

    print("🔥 Categories fetched: ${result.length}");
    print(result);
    return result;
  }




  @override
  Future<void> addToFavorites({required String userId, required ItemModel item}) async {
    final favoritePath = ApiServices.userFavorites(userId, item.id);
    await firestore.setData(path: favoritePath, data: item.toMap());
      print('Saving favorite for user: $userId, item: ${item.id}');
  print('Path: $favoritePath');
  print('Data: ${item.toMap()}');
  }
  @override
  Future<void> removeFromFavorites({required String userId, required String itemId}) async {
    final favoritePath = ApiServices.userFavorites(userId, itemId);
    await firestore.deleteData(path: favoritePath);
      print('Removing favorite for user: $userId, item: $itemId');
  print('Path: $favoritePath');
  }
  
  @override
  Future<List<ItemModel>> fetchFav(String userId) async {
final result =firestore.getCollection(path: ApiServices.favorites(userId), builder: (data, documentId) => ItemModel.fromMap(data, documentId)
);
return result;
}
}