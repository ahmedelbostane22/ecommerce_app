part of 'auth_services_cubit.dart';

@immutable
sealed class AuthServicesState {}

final class AuthServicesInitial extends AuthServicesState {}
final class AuthServicesLoading extends AuthServicesState {}
final class AuthServicesLoaded extends AuthServicesState {
  
}
final class AuthServicesError extends AuthServicesState {
  final String message;
  AuthServicesError(this.message);
}

final class AuthServicesLoadingLogout extends AuthServicesState {

}
final class AuthServicesLoadedLogout extends AuthServicesState {
  
}
final class AuthServicesLogout extends AuthServicesState {
}
final class AuthServicesErrorLogout extends AuthServicesState {
  final String message;
  AuthServicesErrorLogout(this.message);
}

final class GoogleAuthServicesLoading extends AuthServicesState {}
final class GoogleAuthServicesLoaded extends AuthServicesState {
  
  
}
final class GoogleAuthServicesError extends AuthServicesState {
  final String message;
  GoogleAuthServicesError(this.message);
}


final class FacebookAuthServicesLoading extends AuthServicesState {}
final class FacebookAuthServicesLoaded extends AuthServicesState {
  
  
}final class FacebookAuthServicesError extends AuthServicesState {
  final String message;
  FacebookAuthServicesError(this.message);
}