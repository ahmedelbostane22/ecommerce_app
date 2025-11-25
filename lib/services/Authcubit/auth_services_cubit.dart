import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/model/users_model.dart';
import 'package:ecommerce_app/services/Api_services.dart';
import 'package:ecommerce_app/services/AuthService.dart';
import 'package:ecommerce_app/services/firestore_services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:meta/meta.dart';

part 'auth_services_state.dart';

class AuthServicesCubit extends Cubit<AuthServicesState> {
  AuthServicesCubit() : super(AuthServicesInitial());
  final AuthserviceImp _authservice = AuthserviceImp();
  // final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirestoreServices _firestoreServices = FirestoreServices.instance;

  Future<void> loginWithEmailAndPassword(String email, String password) async {
    try {
      emit(AuthServicesLoading());
      final result = await _authservice.loginWithEmailAndPassword(
        email,
        password,
      );
      if (result == true) {
        final currentUser = _authservice.currentUser();
        await _firestoreServices.setData(
          path: ApiServices.users(currentUser!.uid),
          data: {"email": email, "uid": currentUser.uid},
        );

        emit(AuthServicesLoaded());
      } else {
        emit(AuthServicesError("Error"));
      }
    } catch (e) {
      emit(AuthServicesError(e.toString()));
    }
  }

 Future<void> registerWithEmailAndPassword(
  String email,
  String password,
  String username,
) async {
  emit(AuthServicesLoading());
  try {
    final result = await _authservice.registerWithEmailAndPassword(
      email,
      password,
    );

    if (result == true) {
      // ننتظر عملية حفظ البيانات قبل متابعة الـ emit
      await saveUserData(username, email);

      emit(AuthServicesLoaded());
    } else {
      emit(AuthServicesError("Registration failed"));
    }
  } catch (e, stack) {
    print("Registration Exception: $e");
    print(stack);
    emit(AuthServicesError(e.toString()));
  }
}

Future<void> saveUserData(String username, String email) async {
  final currentUser = _authservice.currentUser();

  if (currentUser == null) {
    throw Exception("Current user is null, cannot save user data");
  }

  final userData = UsersModel(
    id: currentUser.uid,
    email: email,
    username: username,
    createdAt: DateTime.now().toIso8601String(),
  );

  await _firestoreServices.setData(
    path: ApiServices.users(userData.id),
    data: userData.toMap(),
  );
}








  void checkAuth() {
    final user = _authservice.currentUser();
    if (user != null) {
      emit(AuthServicesLoaded());
    }
  }

  // Future<void> logout() async {
  //   emit(AuthServicesLoading());
  //   try {
  //     await _authservice.logout();
  //     emit(AuthServicesLoadedLogout()); // بدل AuthServicesInitial
  //   } catch (e) {
  //     emit(AuthServicesError(e.toString()));
  //   }
  // }

  Future<void> logout() async {
    await GoogleSignIn().signOut();
    await FirebaseAuth.instance.signOut();
    emit(AuthServicesLoadedLogout());
  }

  Future<void> authWithGoogle() async {
    emit(AuthServicesLoading());
    try {
      final result = await _authservice.authWithGoogle();
      if (result == true) {
        emit(AuthServicesLoaded());
      } else {
        emit(AuthServicesError("Error"));
      }
    } catch (e) {
      emit(AuthServicesError(e.toString()));
    }
  }

  Future<void> authWithFacebook() async {
    emit(AuthServicesLoading());
    try {
      final result = await _authservice.authWithFacebook();
      if (result == true) {
        emit(AuthServicesLoaded());
      } else {
        emit(AuthServicesError("Error"));
      }
    } catch (e) {
      emit(AuthServicesError(e.toString()));
    }
  }
}
