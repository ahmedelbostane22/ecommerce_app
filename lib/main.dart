import 'package:ecommerce_app/Add_card_cubit/add_card_payment_cubit.dart';
import 'package:ecommerce_app/CheckoutCubit/checkout_cubit.dart';
import 'package:ecommerce_app/cart_cubit/cart_cubit.dart';
import 'package:ecommerce_app/constant/App_router.dart';
import 'package:ecommerce_app/favorite_cubit/favorite_cubit.dart';
import 'package:ecommerce_app/firebase_options.dart';
import 'package:ecommerce_app/local_notification.dart';
import 'package:ecommerce_app/services/Authcubit/auth_services_cubit.dart';
import 'package:ecommerce_app/view/pages/Login_page.dart';
import 'package:ecommerce_app/view/pages/bottomnavbar.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


/// -------------------------------------------------------
///  BACKGROUND HANDLER
/// -------------------------------------------------------
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("🔥 Background Message: ${message.notification?.title}");
  LocalNotification.showNotification(
    title: message.notification?.title ?? "New Message",
    body: message.notification?.body ?? "",
  );
}


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  await LocalNotification.init();  // ⭐ مهم جداً

  FirebaseMessaging messaging = FirebaseMessaging.instance;

  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
  );

  print("🔔 Permission Status: ${settings.authorizationStatus}");

  /// FOREGROUND MESSAGE
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    print("📩 Foreground Message: ${message.notification?.title}");

    LocalNotification.showNotification(
      title: message.notification?.title ?? "New Message",
      body: message.notification?.body ?? "",
    );
  });

  /// When opening the notification
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    print("📲 User opened notification");
  });

  String? token = await messaging.getToken();
  print("📱 FCM Token: $token");

  runApp(const MyApp());
}




class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            final cubit = AuthServicesCubit();
            cubit.checkAuth();
            return cubit;
          },
        ),
        BlocProvider(
          create: (context) {
            final cubit = FavoriteCubit();
            cubit.getFavorites();
            return cubit;
          },
        ),
        BlocProvider(create: (context) => CheckoutCubit()),
        BlocProvider(
          create: (context) {
            final cubit = CartCubit();
            cubit.getCart();
            return cubit;
          },
        ),
        BlocProvider(
          create: (context) {
            final cubit = AddCardPaymentCubit();
            cubit.fetchPaymentMethods();
            return cubit;
          },
        ),
      ],
      child: BlocBuilder<AuthServicesCubit, AuthServicesState>(
        buildWhen: (previous, current) =>
            current is AuthServicesLoaded || current is AuthServicesInitial,
        builder: (context, state) {
          return MaterialApp(
            title: 'Ecommerce App',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            ),
            home: const WrapperPage(),
            onGenerateRoute: AppRouter.generateRoute,
          );
        },
      ),
    );
  }
}



class WrapperPage extends StatelessWidget {
  const WrapperPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthServicesCubit, AuthServicesState>(
      builder: (context, state) {
        if (state is AuthServicesLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (state is AuthServicesLoaded) {
          return const BottomNavbar();
        } else {
          return const LoginPage();
        }
      },
    );
  }
}
