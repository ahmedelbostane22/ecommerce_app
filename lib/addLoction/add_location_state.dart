part of 'add_location_cubit.dart';

@immutable
sealed class AddLocationState {
  
  
}

final class AddLocationInitial extends AddLocationState {}
final class AddLocationLoading extends AddLocationState {}
final class AddLocationLoaded extends AddLocationState {
  final List<AddLocationModel> locationModel;
  AddLocationLoaded(  this.locationModel);
}
final class AddLocationError extends AddLocationState {
  final String message;
  AddLocationError(this.message); 
}
final class AddingLocation extends AddLocationState {}
final class DeletingLocation extends AddLocationState {}
final class LocationChosen extends AddLocationState {
  final AddLocationModel locationModel;
  LocationChosen(this.locationModel);
}
final class ConfirmLocationLoading extends AddLocationState {}
final class ConfirmLocationLoaded extends AddLocationState {

}
final class ConfirmLocationError extends AddLocationState {
  final String message;
  ConfirmLocationError(this.message);
}