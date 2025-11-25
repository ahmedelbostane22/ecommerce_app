import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/model/add_loction_model.dart';
import 'package:ecommerce_app/services/Api_services.dart';
import 'package:ecommerce_app/services/firestore_services.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class AddLocationService {
  Future<List<AddLocationModel>> getLocations(String userId);
  Future<void> addLocation(AddLocationModel location, String userId);
  Future<void> deleteLocation(String id, String userId);
  Future<void> updateLocation(AddLocationModel location);
  Future<AddLocationModel> getSingleLocation(String userId, String locationId);
}

class AddLocationServiceImp implements AddLocationService {
  @override
  final firestore = FirestoreServices.instance;
  final auth = FirebaseAuth.instance;

  @override
  Future<void> addLocation(AddLocationModel location, String userId) async {
    try {
      await firestore.setData(
        path: ApiServices.addLocations(userId, location.id),
        data: location.toMap(),
      );
    } catch (e) {
      print(e);
    }
  }

  @override
  Future<void> deleteLocation(String id, String userId) async {
    final result = await firestore.deleteData(
      path: ApiServices.deleteLocation(id, userId),
    );
    return result;
  }

  @override
  Future<List<AddLocationModel>> getLocations(
    String userId, [
    bool isChosen = false,
  ]) async {
    try {
      final currentUser = auth.currentUser;
      if (currentUser == null) {
        throw Exception("Current user is null, cannot save user data");
      }
      final locations = await firestore.getCollection(
        path: ApiServices.locations(userId),
        builder: (data, documentId) => AddLocationModel.fromMap(data),
      );
      queryBuilder:
      isChosen ? (query) => query.where('isChosen', isEqualTo: true) : null;
      return locations;
    } catch (e) {
      print(e);
    }
    // TODO: implement getLocations
    throw UnimplementedError();
  }

  @override
  Future<void> updateLocation(AddLocationModel location) {
    // TODO: implement updateLocation
    throw UnimplementedError();
  }

  @override
  Future<AddLocationModel> getSingleLocation(
    String userId,
    String locationId,
  ) async {
    try {
      final result = await firestore.getDocument(
        path: ApiServices.userLocations(userId, locationId),
        builder: (data, documentId) => AddLocationModel.fromMap(data),
      );

      return result!;
    } catch (e) {
      print(e);
      throw Exception("Failed to load location");
    }
  }
}
