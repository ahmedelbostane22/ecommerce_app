import 'package:ecommerce_app/constant/App_routes.dart';
import 'package:ecommerce_app/services/Authcubit/auth_services_cubit.dart';
import 'package:ecommerce_app/view/widgets/customtextfield_widget.dart';
import 'package:ecommerce_app/view/widgets/main_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final usernameController = TextEditingController();

  bool isLoading = false;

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
                  "create an account",
                  style: Theme.of(
                    context,
                  ).textTheme.headlineLarge?.copyWith(color: Colors.deepPurple),
                ),
                const SizedBox(height: 10),
                const Text(
                  "please Create an account",
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 40),

                CustomTextfieldWidget(
                  title: "username",
                  controller: usernameController,
                  iconData: Icons.person,
                  hint: "Enter your username",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your username';
                    }
                    return null;
                  },
                ),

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
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 40),

                // ✅ Login button
                BlocConsumer<AuthServicesCubit, AuthServicesState>(
                  listener: (context, state) {
                    if (state is AuthServicesLoaded) {
                      Navigator.of(context).pushNamed(App_routes.login);
                    }
                  },
                  bloc: cubit,
                  buildWhen: (previous, current) =>
                      current is AuthServicesLoaded ||
                      current is AuthServicesLoading ||
                      current is AuthServicesError,
                  builder: (context, state) {
                    if (state is AuthServicesLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is AuthServicesError) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(state.message)),
                        );
                      });
                      return const SizedBox.shrink();
                    }
                    return MainButtonWidget(
                      text: "Sign Up",
                      onTap: () async {
                        if (formKey.currentState!.validate()) {
                          await cubit.registerWithEmailAndPassword(
                            usernameController.text,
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

                const SizedBox(height: 30),

                const Text("Or continue with"),
                const SizedBox(height: 15),

                const SizedBox(height: 40),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pushNamed(App_routes.login);
                      },
                      child: const Text(
                        "login",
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
