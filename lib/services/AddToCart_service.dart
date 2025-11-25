import 'package:ecommerce_app/model/mycart_model.dart';
import 'package:ecommerce_app/services/Api_services.dart';
import 'package:ecommerce_app/services/firestore_services.dart';

abstract class AddToCartService {
  Future<List<MyCartModel>> addToCart(MyCartModel cartItem, String userId);
  Future<void> removeFromCart(MyCartModel cartItem, String userId);
  Future<List<MyCartModel>> getCartItems(String userId);
}
class AddToCartServiceImp implements AddToCartService {
 final firestore =FirestoreServices.instance;
  @override
 


  Future<List<MyCartModel>> getCartItems(String userId) {
    return firestore.getCollection(
      path: ApiServices.cart(userId),
      builder: (data, documentId) => MyCartModel.fromMap(data, ),
    );
  }

  @override
  Future<void> removeFromCart(MyCartModel cartItem, String userId) async {
 firestore.deleteData(path: ApiServices.userCart(userId, cartItem.cartId.id));
  }
  
  @override
  Future<List<MyCartModel>> addToCart(MyCartModel cartItem, String userId) async {
    await firestore.setData(path: ApiServices.cart(userId), data: cartItem.toMap());
    return getCartItems(userId);
  }

}