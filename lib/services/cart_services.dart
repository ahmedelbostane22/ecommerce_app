import 'package:ecommerce_app/model/mycart_model.dart';
import 'package:ecommerce_app/services/Api_services.dart';
import 'package:ecommerce_app/services/firestore_services.dart';
import 'package:flutter/foundation.dart';

abstract class CartServices {
  Future<List<MyCartModel>> addToCart(MyCartModel cartItem, String userId);
  Future<void> removeFromCart(MyCartModel cartItem, String userId);
  Future<List<MyCartModel>> getCartItems(String userId);
}
class CartServicesImp implements CartServices {
  final firestore =FirestoreServices.instance;
  @override
  Future<List<MyCartModel>> addToCart(MyCartModel cartItem, String userId) async {
   await  firestore.setData(path: ApiServices.cart(userId), data: cartItem.toMap());
   return getCartItems(userId);
  }
  
  @override
 Future<List<MyCartModel>> getCartItems(String userId) async {
  final path = ApiServices.cart(userId);
  debugPrint("🔥 Fetching cart from path: $path");

  return firestore.getCollection(
    path: path,
    builder: (data, documentId) {
      debugPrint("🔥 Doc fetched: $documentId, data: $data");
      return MyCartModel.fromMap(data, ); // تأكد إن fromMap بيستقبل documentId
    },
  );
}
  
  @override
  Future<void> removeFromCart(MyCartModel cartItem, String userId) {
    return firestore.deleteData(path: ApiServices.userCart(userId, cartItem.cartId.id));

  }

  
}
  
  

  
 

  
