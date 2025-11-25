import 'package:ecommerce_app/model/item_model.dart';
import 'package:ecommerce_app/model/mycart_model.dart';
import 'package:ecommerce_app/services/Api_services.dart';
import 'package:ecommerce_app/services/AuthService.dart';
import 'package:ecommerce_app/services/firestore_services.dart';

abstract class ProductdetailsServices {
  Future<ItemModel> fetchProductDetails(String productId);
  Future<void> addToCart(MyCartModel cartItem , String userId);
}

class ProductdetailsServicesImp implements ProductdetailsServices {
  final firestore = FirestoreServices.instance;
  final AuthserviceImp _authservice = AuthserviceImp();
  @override
  Future<ItemModel> fetchProductDetails(String productId) async {
    final selectedProduct = await firestore.getDocument(
      path: ApiServices.productsId(productId),
      builder: (data, documentId) => ItemModel.fromMap(data, documentId),
    );
    return selectedProduct!;
  }

  @override
 Future<void> addToCart(MyCartModel cartItem, String userId) async {
  try {
    final cartPath = ApiServices.userCart(userId, cartItem.cartId.id);

    await firestore.setData(
      path: cartPath,
      data: cartItem.toMap(),
    );

    print("✅ Item added to cart successfully!");
  } catch (e) {
    print("❌ Failed to add to cart: $e");
    throw Exception("Failed to add to cart: $e");
  }
}

}
