import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/model/item_model.dart';
import 'package:ecommerce_app/model/mycart_model.dart';
import 'package:ecommerce_app/services/AuthService.dart';
import 'package:ecommerce_app/services/home_services.dart';
import 'package:ecommerce_app/services/productDetails_services.dart';
import 'package:flutter/material.dart';


part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit() : super(ProductDetailsInitial());
    final homeServices = HomeServicesImp();
  final AuthserviceImp _authservice = AuthserviceImp();

 

  ItemSize? selectedSize;


  final Map<String, int> _quantities = {};
  final productDetailsServices = ProductdetailsServicesImp();

   

// bool isFavorite = false;
// Future<void>toggleFavorite()async{
//         final item = await homeServices.fetchItems();
//         final favoriteProducts = await homeServices.fetchFav(item.id);

//   final currentUser = _authservice.currentUser();
//   if(currentUser==null)return;
//    final newStatus = !isFavorite;
//    try{
//      if(newStatus){
//        await homeServices.addToFavorites(userId: currentUser.uid, item: item);
//      }else{
//        await homeServices.removeFromFavorites(userId: currentUser.uid, itemId: item.id);
//      }
//      isFavorite = newStatus;
//      emit(ProductDetailsLoaded(item: item, isFavorite: isFavorite));
//    }catch(e){
//      emit(ProductDetailsError(e.toString()));

//    }}

  
// }




void fetchProductDetails(String id, {bool? isFavoriteFromHome}) async {
  emit(ProductDetailsLoading());
  try {
    final selectedItem = await productDetailsServices.fetchProductDetails(id);

    // لو تم تمرير isFavorite من HomeCubit استخدمه، لو لا افحص Firestore
    bool isFavorite = isFavoriteFromHome ??
        (await _getFavoriteStatus(selectedItem.id));

    emit(ProductDetailsLoaded(item: selectedItem, isFavorite: isFavorite));
  } catch (e) {
    emit(ProductDetailsError(e.toString()));
  }
}

// دالة جلب حالة المفضلة من Firestore لو لم يتم تمريرها
Future<bool> _getFavoriteStatus(String itemId) async {
  final currentUser = _authservice.currentUser();
  if (currentUser == null) return false;

  final favorites = await homeServices.fetchFav(currentUser.uid);
  return favorites.any((item) => item.id == itemId);
}



















  // void fetchProductDetails(String id) {
  //   emit(ProductDetailsLoading());
  //   Future.delayed(const Duration(milliseconds: 300), () {
  //     try {
  //       final selectedItem = itemsmodel.firstWhere(
  //         (item) => item.id.toString() == id,
  //       );


  //       final cartItem = cartmodel.firstWhere(
  //         (cartItem) => cartItem.cartId.id.toString() == id,
  //         orElse: () => MyCartModel(
  //           id: '',
  //           cartId: selectedItem,
  //           size: ItemSize.s,
  //           quantity: 1,
  //         ),
  //       );

  //       _quantities[id] = cartItem.quantity;

  //       emit(ProductDetailsLoaded(item: selectedItem));
  //     } catch (e) {
  //       emit(ProductDetailsError("Item not found"));
  //     }
  //   });
  // }

  /// 🔹 دالة لإضافة المنتج للسلة
 void addToCart(String itemId, BuildContext context) async {
  // ✅ 1. التحقق من اختيار الحجم
  if (selectedSize == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('يرجى تحديد حجم المنتج'),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 2),
      ),
    );
    return;
  }

  emit(ProductAddingToCart());

  await Future.delayed(const Duration(milliseconds: 300));

  // ✅ 2. التأكد من تسجيل الدخول
  final currentUser = _authservice.currentUser();
  if (currentUser == null) {
    emit(ProductDetailsError("User not logged in"));
    return;
  }

  try {
    // ✅ 3. جلب بيانات المنتج من Firestore
    final selectedItem = await productDetailsServices.fetchProductDetails(itemId);

    // ✅ 4. تحديد الكمية المختارة
    final quantity = _quantities[itemId] ?? 1;

    // ✅ 5. إنشاء نموذج السلة
    final MyCartModel cartItem = MyCartModel(
      id: DateTime.now().toIso8601String(),
      cartId: selectedItem,
      size: selectedSize!,
      quantity: quantity,
    );

    // ✅ 6. تحديث السلة المحلية (لو المنتج موجود بالفعل)
    final index = cartmodel.indexWhere(
      (item) => item.cartId.id.toString() == itemId,
    );

    if (index != -1) {
      cartmodel[index] = cartItem;
    } else {
      cartmodel.add(cartItem);
    }

    // ✅ 7. حفظ المنتج في Firestore
    await productDetailsServices.addToCart(cartItem, currentUser.uid);

    // ✅ 8. تحديث الحالة
    emit(CartAdded(itemid: itemId));

    // ✅ 9. عرض رسالة نجاح
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تمت إضافة المنتج إلى السلة بنجاح 🛒'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  } catch (e) {
    print("❌ Error while adding to cart: $e");
    emit(ProductDetailsError("حدث خطأ أثناء إضافة المنتج إلى السلة"));
  }
}


  
  void selectsize(ItemSize size) {
    selectedSize = size;
    emit(SizeSelected(size: size));
  }


  void increment(String itemid) {
    _quantities[itemid] = (_quantities[itemid] ?? 1) + 1;


    final index = cartmodel.indexWhere(
      (cartItem) => cartItem.cartId.id.toString() == itemid,
    );
    if (index != -1) {
      cartmodel[index].quantity = _quantities[itemid]!;
    }

    emit(QuantityLoaded(quantity: _quantities[itemid]!, ));
  }


  void decrement(String itemid) {
    if ((_quantities[itemid] ?? 1) > 1) {
      _quantities[itemid] = _quantities[itemid]! - 1;

      final index = cartmodel.indexWhere(
        (cartItem) => cartItem.cartId.id.toString() == itemid,
      );
      if (index != -1) {
        cartmodel[index].quantity = _quantities[itemid]!;
      }

      emit(QuantityLoaded(quantity: _quantities[itemid]!,));
    }
  }

  /// 🔹 تجيب الكمية الحالية لأي منتج
  int getQuantity(String itemid) {
    return _quantities[itemid] ?? 1;
  }
}
