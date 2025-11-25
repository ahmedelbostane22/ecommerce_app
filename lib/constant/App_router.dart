import 'package:ecommerce_app/addLoction/add_location_cubit.dart';
import 'package:ecommerce_app/constant/App_routes.dart';
import 'package:ecommerce_app/Add_card_cubit/add_card_payment_cubit.dart';
import 'package:ecommerce_app/controller/Home/home_cubit.dart';
import 'package:ecommerce_app/product_details.cubit/product_details_cubit.dart';
import 'package:ecommerce_app/services/Authcubit/auth_services_cubit.dart';
import 'package:ecommerce_app/view/pages/Login_page.dart';
import 'package:ecommerce_app/view/pages/MyCarts.dart';
import 'package:ecommerce_app/view/pages/Mylocations.dart';
import 'package:ecommerce_app/view/pages/ProductDetails.dart';
import 'package:ecommerce_app/view/pages/add_Address_page.dart';
import 'package:ecommerce_app/view/pages/add_payment2_page.dart';
import 'package:ecommerce_app/view/pages/bottomnavbar.dart';
import 'package:ecommerce_app/view/pages/checkout_page.dart';
import 'package:ecommerce_app/view/pages/editProfile.dart';
import 'package:ecommerce_app/view/pages/favorite_page.dart';
import 'package:ecommerce_app/view/pages/home_page.dart';
import 'package:ecommerce_app/view/pages/myorders_page.dart';
import 'package:ecommerce_app/view/pages/sign_up_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case App_routes.home:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => HomeCubit()..fetchHomedata(),
            child: const MyHomePage(),
          ),
          settings: settings,
        );

      case App_routes.productDetails:
        final Object? args = settings.arguments;
        final String? productId = (args is String) ? args : null;
        if (productId == null) {
          return MaterialPageRoute(
            builder: (_) =>
                const Scaffold(body: Center(child: Text('Invalid product ID'))),
            settings: settings,
          );
        }
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) {
              final cubit = ProductDetailsCubit();
              cubit.fetchProductDetails(productId);
              return cubit;
            },
            child: ProductDetails(itemid: productId),
          ),
          settings: settings,
        );
      case App_routes.checkoutPage:
        return MaterialPageRoute(builder: (_) => const CheckoutPage());

      case App_routes.addAddress:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) {
              final cubit = AddLocationCubit();
              cubit.getLocations();
              return cubit;
            },
            child: const AddAddressPage(),
          ),
        );

      case App_routes.addPaymentPage:
      final cardcubit = settings.arguments as AddCardPaymentCubit;
        return MaterialPageRoute(

          builder: (_) => BlocProvider.value(
          
            value: cardcubit,
            child: const AddPaymentPage(),
          ),
        );

      case App_routes.login:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => AuthServicesCubit(),
            child: const LoginPage(),
          ),
        );
      case App_routes.signup:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => AuthServicesCubit(),
            child: const SignupPage(),
          ),
        );
           case App_routes.bottomNavBar:
        return MaterialPageRoute(builder: (_) => const BottomNavbar()); 
           case App_routes.editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfile()); 

  case App_routes.myOrders:
        return MaterialPageRoute(builder: (_) => const MyordersPage ()); 

          case App_routes.favoritePage:
        return MaterialPageRoute(builder: (_) => const FavoritePage()); 

 case App_routes.myCarts:
        return MaterialPageRoute(builder: (_) => const Mycarts()); 
      

case App_routes.mylocations:
        return MaterialPageRoute(builder: (_) => const Mylocations()); 









      case App_routes.favorite:
        return MaterialPageRoute(builder: (_) => const MyHomePage());
      case App_routes.category:
        return MaterialPageRoute(builder: (_) => const MyHomePage());
      case App_routes.cart:
        return MaterialPageRoute(builder: (_) => const MyHomePage());
      case App_routes.profile:
        return MaterialPageRoute(builder: (_) => const MyHomePage());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('No Route Found'))),
        );
    }
  }
}
