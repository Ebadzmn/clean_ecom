import 'package:clean_e_commarce/core/router/app_router.dart';
import 'package:clean_e_commarce/data/models/user/signUp/signUp_request_model.dart';
import 'package:clean_e_commarce/presentation/blocs/user/user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final firstNameController = TextEditingController();
    final lastNameController = TextEditingController();
    final phoneController = TextEditingController();
    final passwordController = TextEditingController();
    final cityController = TextEditingController();

    void SignUp() {
      final model = SignupRequestModel(
          email: emailController.text,
          firstName: firstNameController.text,
          lastName: lastNameController.text,
          password: passwordController.text,
          phone: phoneController.text,
          city: cityController.text);

      BlocProvider.of<UserBloc>(context).add(SignUpRequestEvent(model: model));
    }

    return Scaffold(
      body: BlocListener<UserBloc, UserState>(
        listener: (context, state) {
          if (state is UserSignUpSuccess) {
            final email = state.response.data.email;
            // Navigator.push(context,
            //     MaterialPageRoute(builder: (_) => VerifyotpPage(email: email)));
            context.push(AppRoutes.verifyOtpPage, extra: email);
          }
          if (state is UserError) {
            print("❌ Login error: ${state.message}");
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: BlocBuilder<UserBloc, UserState>(builder: (context, state) {
          if (state is UserLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          return SafeArea(
              child: Column(
            children: [
              TextField(
                  controller: firstNameController,
                  decoration: const InputDecoration(labelText: 'First Name')),
              TextField(
                  controller: lastNameController,
                  decoration: const InputDecoration(labelText: 'Last Name')),
              TextField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: 'Email')),
              TextField(
                  controller: passwordController,
                  decoration: const InputDecoration(labelText: 'Password')),
              TextField(
                  controller: phoneController,
                  decoration: const InputDecoration(labelText: 'Phone')),
              TextField(
                  controller: cityController,
                  decoration: const InputDecoration(labelText: 'City')),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: SignUp, child: const Text('Submit'))
            ],
          ));
          return const SizedBox();
        }),
      ),
    );
  }
}
