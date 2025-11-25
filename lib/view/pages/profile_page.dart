import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/CheckoutCubit/checkout_cubit.dart';
import 'package:ecommerce_app/constant/App_routes.dart';
import 'package:ecommerce_app/services/Authcubit/auth_services_cubit.dart';
import 'package:ecommerce_app/view/pages/Login_page.dart';
import 'package:ecommerce_app/view/pages/MyCarts.dart';
import 'package:ecommerce_app/view/pages/editProfile.dart';
import 'package:ecommerce_app/view/pages/favorite_page.dart';
import 'package:ecommerce_app/view/pages/myorders_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Widget profileTile({
    required IconData icon,
    required String title,
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        elevation: 1,
        child: InkWell(
          onTap: onTap,
          splashColor: Colors.grey.withOpacity(0.3),
          highlightColor: Colors.grey.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            child: Row(
              children: [
                Icon(icon, size: 26, color: Colors.deepPurple),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mediaQueryHeight = MediaQuery.of(context).size.height;
    final cubit = BlocProvider.of<AuthServicesCubit>(context);

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[100], // ✅ شكل نضيف modern
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),

              // ✅ Profile Picture
              CircleAvatar(
                radius: 65,
                backgroundImage: CachedNetworkImageProvider(
                  'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&w=880&q=80',
                ),
              ),

              const SizedBox(height: 12),
              Text(
                'John Doe',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Mobile Developer',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: Colors.grey[700]),
              ),

              const SizedBox(height: 25),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Column(
                  children: [
                    profileTile(
                      icon: Icons.person,
                      title: 'My Account',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const EditProfile(),
                          ),
                        );
                      },
                    ),
                    profileTile(
                      icon: Icons.history,
                      title: 'My Orders',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MyordersPage(),
                          ),
                        );
                      },
                    ),
                    profileTile(
                      icon: Icons.favorite,
                      title: 'Favorites',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const FavoritePage(),
                          ),
                        );
                      },
                    ),
                    profileTile(
                      icon: Icons.shopping_cart,
                      title: 'Cart',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Mycarts(),
                          ),
                        );
                      },
                    ),

                    profileTile(
                      icon: Icons.location_on,
                      title: 'My Location',
                      onTap: () {
                        // جايب الـ cubit من context اللي فوقه في الشجرة (لو متوفر)
                        final cubit = context.read<CheckoutCubit>();

                        Navigator.of(
                          context,
                          rootNavigator: true,
                        ).pushNamed(App_routes.addAddress).then((value) {
                          if (value == true && cubit.state is CheckoutLoaded) {
                            cubit.getCheckout();
                          }
                        });
                      },
                    ),

                    BlocConsumer<AuthServicesCubit, AuthServicesState>(
                      listener: (context, state) {
                        if (state is AuthServicesLoadedLogout) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(
                                builder: (context) => const LoginPage(),
                              ),
                              (route) => false, // يحذف كل الـ routes القديمة
                            );
                          });
                        } else if (state is AuthServicesErrorLogout) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(state.message)),
                          );
                        }
                      },
                      builder: (context, state) {
                        if (state is AuthServicesLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        return profileTile(
                          icon: Icons.logout,
                          title: 'Logout',
                          onTap: () {
                            cubit.logout();
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
