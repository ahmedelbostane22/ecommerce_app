import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/constant/App_routes.dart';
import 'package:ecommerce_app/services/Authcubit/auth_services_cubit.dart';
import 'package:ecommerce_app/view/pages/bottomnavbar.dart';
import 'package:ecommerce_app/view/widgets/customtextfield_widget.dart';
import 'package:ecommerce_app/view/widgets/main_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<AuthServicesCubit>(context);
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                Text(
                  "Welcome Back 👋",
                  style: Theme.of(
                    context,
                  ).textTheme.headlineLarge?.copyWith(color: Colors.deepPurple),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Please login to your account",
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 40),

                // ✅ Email field
                CustomTextfieldWidget(
                  title: 'Email',
                  controller: emailController,
                  iconData: Icons.email,
                  hint: 'Enter your email',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!value.contains('@')) {
                      return 'Enter a valid email address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // ✅ Password field
                CustomTextfieldWidget(
                  title: 'Password',
                  controller: passwordController,
                  iconData: Icons.lock,
                  hint: 'Enter your password',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    if (value.length < 8) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 40),

                // ✅ Login button
                BlocConsumer<AuthServicesCubit, AuthServicesState>(
                  listenWhen: (previous, current) =>
                      current is AuthServicesLoaded,

                  listener: (context, state) {
                    if (state is AuthServicesLoaded) {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (context) => const BottomNavbar(),
                        ),
                        (route) =>
                            false, // يحذف كل الصفحات القديمة من الـ stack
                      );
                    }
                  },
                  buildWhen: (previous, current) =>
                      current is AuthServicesLoading ||
                      current is AuthServicesError ||
                      current is AuthServicesLoaded,
                  builder: (context, state) {
                    if (state is AuthServicesLoading) {
                      return const CircularProgressIndicator();
                    }
                    if (state is AuthServicesError) {
                      return Text(state.message);
                    }
                    return MainButtonWidget(
                      text: 'Login',
                      onTap: () async {
                        if (formKey.currentState!.validate()) {
                          await cubit.loginWithEmailAndPassword(
                            emailController.text,
                            passwordController.text,
                          );
                        }
                      },
                      width: double.infinity,
                      height: 50,
                      backgroundColor: Colors.deepPurple,
                      textColor: Colors.white,
                    );
                  },
                ),

                const SizedBox(height: 20),

                TextButton(
                  onPressed: () {},
                  child: const Text("Forgot Password?"),
                ),

                const SizedBox(height: 30),

                const Text("Or continue with"),
                const SizedBox(height: 15),

                BlocConsumer<AuthServicesCubit, AuthServicesState>(
                  listenWhen: (previous, current) =>
                      current is FacebookAuthServicesLoading ||
                      current is FacebookAuthServicesError ||
                      current is FacebookAuthServicesLoaded,
                  listener: (context, state) {
                    if (state is FacebookAuthServicesLoaded) {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (context) => const BottomNavbar(),
                        ),
                        (route) =>
                            false, // يحذف كل الصفحات القديمة من الـ stack
                      );
                    }
                  },
                  builder: (context, state) {
                    if (state is FacebookAuthServicesLoading) {
                      return const CircularProgressIndicator();
                    }
                    return InkWell(
                      onTap: () async{
                       await cubit.authWithFacebook();
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CachedNetworkImage(
                            height: 35,
                            width: 35,
                            imageUrl:
                                "https://upload.wikimedia.org/wikipedia/commons/thumb/0/05/Facebook_Logo_%282019%29.png/600px-Facebook_Logo_%282019%29.png",

                            placeholder: (context, url) =>
                                const CircularProgressIndicator(),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error, color: Colors.red),
                          ),

                          Text(
                            " Sign in with Facebook",
                            style: TextStyle(color: Colors.deepPurple),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),

                BlocConsumer<AuthServicesCubit, AuthServicesState>(
                  listenWhen: (previous, current) =>
                      current is GoogleAuthServicesLoading ||
                      current is GoogleAuthServicesError ||
                      current is GoogleAuthServicesLoaded,

                  listener: (context, state) {
                    if (state is GoogleAuthServicesLoaded) {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (context) => const BottomNavbar(),
                        ),
                        (route) =>
                            false, // يحذف كل الصفحات القديمة من الـ stack
                      );
                    }
                  },
                  bloc: cubit,
                  buildWhen: (previous, current) =>
                      current is GoogleAuthServicesLoading ||
                      current is GoogleAuthServicesError ||
                      current is GoogleAuthServicesLoaded,
                  builder: (context, state) {
                    if (state is GoogleAuthServicesLoading) {
                      return const CircularProgressIndicator();
                    }

                    return InkWell(
                      onTap: () async {
                        await cubit.authWithGoogle();
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CachedNetworkImage(
                            height: 35,
                            width: 35,
                            imageUrl:
                                "https://gudorf.com/files/2022/04/gBtnLghtGray.png",

                            placeholder: (context, url) =>
                                const CircularProgressIndicator(),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error, color: Colors.red),
                          ),

                          Text(
                            " Sign in with Google",
                            style: TextStyle(color: Colors.deepPurple),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 40),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pushNamed(App_routes.signup);
                      },
                      child: const Text(
                        "Sign Up",
                        style: TextStyle(
                          color: Colors.deepPurple,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
