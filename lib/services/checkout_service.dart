import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/model/Add_CardPayment_model.dart';
import 'package:ecommerce_app/services/Api_services.dart';
import 'package:ecommerce_app/services/AuthService.dart';
import 'package:ecommerce_app/services/firestore_services.dart';

abstract class AddToPaymentService {
 Future <List<AddCardPaymentModel>> getPaymentMethod(String userId ,[bool isSelected =false]);
 Future <void> addPaymentMethod(  String userId  ,AddCardPaymentModel paymentMethod, );
 Future <void> removePaymentMethod(  String userId , AddCardPaymentModel paymentMethod, );
 Future <AddCardPaymentModel> getSelectedPaymentMethod(String userId , String paymentMethodId);

}
class CheckoutServiceimp implements AddToPaymentService  {
  final firestore = FirestoreServices.instance;
  final AuthserviceImp authservice = AuthserviceImp();
  

  @override
  Future<void> addPaymentMethod( String userId, AddCardPaymentModel paymentMethod) async{
   try{

    final currentUser = authservice.currentUser();

    if (currentUser == null) {
      throw Exception("Current user is null, cannot save user data");
      

    
    }
    await firestore.setData(path: ApiServices.addPaymentMethod(currentUser.uid , paymentMethod.id), data: paymentMethod.toMap() );

    
   }catch(e){
     print(e);
   }






  }

@override
Future<List<AddCardPaymentModel>> getPaymentMethod(String userId, [bool isSelected = false]) async {
  final currentUser = authservice.currentUser();
  if (currentUser == null) {
    throw Exception("Current user is null, cannot save user data");
  }

  try {
    return await firestore.getCollection<AddCardPaymentModel>(
      path: ApiServices.getPaymentMethod(userId),
      builder: (data, documentId) => AddCardPaymentModel.fromMap(data),
      queryBuilder: isSelected ? (query) => query.where('isSelected', isEqualTo: true) : null,
    );
  } catch (e) {
    print(e);
    return [];
  }
}
  @override
  Future<void> removePaymentMethod( String userId , AddCardPaymentModel paymentMethod) async{
   try{

    final currentUser = authservice.currentUser();

    if (currentUser == null) {
      throw Exception("Current user is null, cannot save user data");
    }

    return firestore.deleteData(path: ApiServices.removePaymentMethod(currentUser.uid, paymentMethod.id));

   }catch(e){
     print(e);
     throw Exception('Failed to remove payment method: $e');
   }
  }
  
  @override
  Future<AddCardPaymentModel> getSelectedPaymentMethod(String userId, String paymentMethodId) async {
    try{
      final currntuser = authservice.currentUser();
      if (currntuser == null) {
        throw Exception("Current user is null, cannot save user data");
      }
      final paymentMethod = await firestore.getDocument(path: ApiServices.getSelectedPaymentMethod(userId, paymentMethodId), 
      builder: (data, documentId) => AddCardPaymentModel.fromMap(data));
      if (paymentMethod == null) {
        throw Exception("Payment method not found");
      }
      return paymentMethod;
    }catch(e){
      print(e);
      throw Exception('Failed to get payment method: $e');
    }
  }
  

}