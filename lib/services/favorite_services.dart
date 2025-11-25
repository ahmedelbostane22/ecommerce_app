import 'package:ecommerce_app/model/item_model.dart';
import 'package:ecommerce_app/services/Api_services.dart';
import 'package:ecommerce_app/services/firestore_services.dart';

abstract class FavoriteServices {
  Future<void> addToFavorites({
    required String userId,
    required ItemModel item,
  });
  Future<void> removeFromFavorites({
    required String userId,
    required String itemId,
  });

  Future<List<ItemModel>> fetchFav(String userId);
}

class FavoriteServicesImp implements FavoriteServices {
  @override
  final firestore = FirestoreServices.instance;

  Future<void> addToFavorites({
    required String userId,
    required ItemModel item,
  })async {
    await firestore.setData(path: ApiServices.favorites(userId), data: item.toMap());
  
  }

  @override
  Future<List<ItemModel>> fetchFav(String userId) async{
    return await firestore.getCollection(
      path: ApiServices.favorites(userId),
      builder: (data, documentId) => ItemModel.fromMap(data, documentId),
    );
  }

  @override
  Future<void> removeFromFavorites ({
    required String userId,
    required String itemId,
  }) async{

  await firestore.deleteData(path: ApiServices.userFavorites(userId, itemId));

  }
}
