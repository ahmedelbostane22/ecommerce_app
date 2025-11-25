import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/model/add_loction_model.dart';
import 'package:ecommerce_app/services/AddLocation_service.dart';
import 'package:ecommerce_app/services/AuthService.dart';
import 'package:meta/meta.dart';

part 'add_location_state.dart';

class AddLocationCubit extends Cubit<AddLocationState> {
  AddLocationCubit() : super(AddLocationInitial());

  String selectedLocationId = AddLocationModel.locationList.first.id;
  final locationServices = AddLocationServiceImp();
  final authServices = AuthserviceImp();
  AddLocationModel? chosenLocation;
  String? chosenLocationId;

  Future<void> getLocations() async {
    emit(AddLocationLoading());
    try {
      final locations = await locationServices.getLocations(
        authServices.currentUser()!.uid,
      );
      for (var location in locations) {
        if (location.isChosen) {
          chosenLocation = location;
          chosenLocationId = location.id;
        }
      }
      chosenLocationId ??= locations.first.id;
      chosenLocation ??= locations.first;
      emit(AddLocationLoaded(locations));
      if (chosenLocation != null) {
        emit(LocationChosen(chosenLocation!));
      }
    } catch (e) {
      emit(AddLocationError(e.toString()));
    }
    // Future.delayed(const Duration(seconds: 1), () {
    //   emit(AddLocationLoaded(AddLocationModel.locationList));
    // });
  }

  Future<void> addNewLocation({
    required String country,
    required String city,
    required String street,
  }) async {
    emit(AddingLocation());
    final currentUser = authServices.currentUser();
    final locations = await locationServices.getLocations(
      authServices.currentUser()!.uid,
    );
    try {
      locationServices.addLocation(
        AddLocationModel(
          id: DateTime.now().toIso8601String(),
          country: country,
          city: city,
          street: street,
        ),
        currentUser!.uid,
      );
    } catch (e) {
      emit(AddLocationError(e.toString()));
    }

    // Future.delayed(const Duration(seconds: 1), () {
    //   AddLocationModel.locationList.add(
    //     AddLocationModel(
    //       id: DateTime.now().toIso8601String(),
    //       country: country,
    //       city: city,
    //       street: street,
    //     ),
    //   );

    emit(AddLocationLoaded(locations));
  }

  Future<void> deleteLocation(String id) async {
    emit(DeletingLocation());
    try {
      final currentUser = authServices.currentUser();
      if (currentUser == null) throw Exception("User not logged in");

      // 🟢 احذف العنصر
      await locationServices.deleteLocation(id, currentUser.uid);

      // 🟢 احصل على الـ locations بعد الحذف
      final locations = await locationServices.getLocations(currentUser.uid);

      emit(AddLocationLoaded(locations));
      print("🔥 locations: ${locations.length}");
    } catch (e) {
      emit(AddLocationError(e.toString()));
    }
  }

  // void deleteLocation(String id) {
  //   emit(DeletingLocation());
  //   Future.delayed(const Duration(seconds: 1), () {
  //     AddLocationModel.locationList.removeWhere(
  //       (location) => location.id == id,
  //     );
  //     emit(AddLocationLoaded(List.from(AddLocationModel.locationList)));
  //     getLocations();
  //   });
  // }

  // void selectLocation(String id) {
  //   selectedLocationId = id;
  //   final chosenlocation = AddLocationModel.locationList.firstWhere(
  //     (location) => location.id == id,
  //   );
  //   emit(AddLocationLoaded(List.from(AddLocationModel.locationList)));
  //   emit(LocationChosen(chosenlocation));
  // }

  Future<void> selectLocation(String id) async {
    selectedLocationId = id;
    final locations = AddLocationServiceImp();
    final currentUser = authServices.currentUser();
    final chosenLocation = await locations.getSingleLocation(
      currentUser!.uid,
      id,
    );

    emit(LocationChosen(chosenLocation));
  }

  // Future<void> confirmLocation() async {
  //   emit(ConfirmLocationLoading());

  //   try {
  //     final currentUser = authServices.currentUser();
  //     if (currentUser == null) throw Exception("User not logged in");

  //     var previouslocation = (await locationServices.getLocations(
  //       currentUser.uid,
  //       true,
  //     )).first;
  //     previouslocation = previouslocation.copyWith(isChosen: false);
  //     await locationServices.addLocation(previouslocation , currentUser.uid);
  //     chosenLocation = chosenLocation!.copyWith(isChosen: true);
  //     await locationServices.addLocation(chosenLocation!, currentUser.uid);
  //   } catch (e) {
  //     emit(ConfirmLocationError(e.toString()));
  //   }

  //   // Future.delayed(const Duration(seconds: 1), () {
  //   //   var chosenLocation = AddLocationModel.locationList.firstWhere(
  //   //     (location) => location.id == selectedLocationId,
  //   //   );

  //   //   final previousIndex = AddLocationModel.locationList.indexWhere(
  //   //     (location) => location.isChosen == true,
  //   //   );

  //   //   if (previousIndex != -1) {
  //   //     final previousLocation = AddLocationModel.locationList[previousIndex]
  //   //         .copyWith(isChosen: false);
  //   //     AddLocationModel.locationList[previousIndex] = previousLocation;
  //   //   }

  //   //   final chosenIndex = AddLocationModel.locationList.indexWhere(
  //   //     (location) => location.id == chosenLocation.id,
  //   //   );

  //   //   chosenLocation = chosenLocation.copyWith(isChosen: true);
  //   //   AddLocationModel.locationList[chosenIndex] = chosenLocation;

  //     emit(ConfirmLocationLoaded());
    
  // }


  Future<void> confirmLocation() async {
  if (chosenLocation == null) {
    emit(ConfirmLocationError("No location selected"));
    return;
  }

  emit(ConfirmLocationLoading());

  try {
    final currentUser = authServices.currentUser();
    if (currentUser == null) throw Exception("User not logged in");

    // 🔹 إلغاء اختيار أي location موجودة مسبقًا
    final allLocations = await locationServices.getLocations(currentUser.uid);
    final previousLocation = allLocations.firstWhere(
      (loc) => loc.isChosen == true,
      // orElse: () => null,
    orElse: () => AddLocationModel.locationList.first,

    );
    
    

    if (previousLocation != null) {
      final updatedPrev = previousLocation.copyWith(isChosen: false);
      await locationServices.addLocation(updatedPrev, currentUser.uid);
    }

    // 🔹 اختيار الـ location الجديد
    final updatedChosen = chosenLocation!.copyWith(isChosen: true);
    await locationServices.addLocation(updatedChosen, currentUser.uid);

    chosenLocation = updatedChosen;

    emit(ConfirmLocationLoaded());
  } catch (e) {
    emit(ConfirmLocationError(e.toString()));
  }
}

}
