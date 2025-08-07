import 'package:clean_e_commarce/core/router/app_router.dart';
import 'package:clean_e_commarce/data/models/user/verifyOtp/verify_otp_request.dart';
import 'package:clean_e_commarce/presentation/blocs/user/user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class VerifyotpPage extends StatelessWidget {
  final String email;
  const VerifyotpPage({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    // final emailController = TextEditingController();
    final otpController = TextEditingController();

    void verifyClick() {
      BlocProvider.of<UserBloc>(context).add(
        VerifyRequestEvent(
          model: VerifyOtpRequestModel(
              email: email, otp: otpController.text.trim()),
        ),
      );
    }

    return Scaffold(
        body: BlocListener<UserBloc, UserState>(
      listener: (context, state) {
        if (state is UserVerifySuccess) {
          // Navigator.pushReplacement(
          //     context, MaterialPageRoute(builder: (_) => LoginPage()));
          context.pushReplacement(AppRoutes.loginPage);
        } else if (state is UserError) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: BlocBuilder<UserBloc, UserState>(builder: (context, state) {
        return SafeArea(
          child: Column(
            children: [
              Text("OTP Sent to: $email"),
              const SizedBox(height: 12),
              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Enter OTP",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: verifyClick,
                child: const Text('Submit'),
              ),
            ],
          ),
        );
      }),
    ));
  }
}
