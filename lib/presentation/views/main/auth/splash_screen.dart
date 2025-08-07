import 'package:clean_e_commarce/presentation/blocs/user/user_bloc.dart';
import 'package:clean_e_commarce/presentation/views/main/auth/login_page.dart';
import 'package:clean_e_commarce/presentation/views/main/home/home_page.dart';
import 'package:clean_e_commarce/presentation/views/main/mainScreen/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserBloc, UserState>(builder: (context, state) {
      if (state is UserLoading) {
        return const Center(child: CircularProgressIndicator());
      } else if (state is UserSignInSuccess) {
        return const MainNavigationShell(child: HomePage());
      } else {
        return const LoginPage();
      }
    });
  }
}
