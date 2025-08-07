import 'package:clean_e_commarce/core/router/app_router.dart';
import 'package:clean_e_commarce/presentation/blocs/user/user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    void login() {
      BlocProvider.of<UserBloc>(context).add(SignInRequestEvent(
        emailController.text.trim(),
        passwordController.text,
      ));
    }

    return Scaffold(
      body: BlocListener<UserBloc, UserState>(
        listener: (context, state) {
          if (state is UserSignInSuccess) {
            print("✅ Login Success, navigating to HomePage");
            context.pushReplacement(AppRoutes.splashScreen);
          }
          if (state is UserError) {
            print("❌ Login error: ${state.message}");
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: BlocBuilder<UserBloc, UserState>(
          builder: (context, state) {
            if (state is UserLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            return SafeArea(
              child: Column(
                children: [
                  TextField(controller: emailController),
                  TextField(controller: passwordController),
                  ElevatedButton(onPressed: login, child: const Text('Login')),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
