import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sales_management_application/modules/auth/shared/social_buttons.dart';
import 'package:sales_management_application/modules/dashboard/dashboard_screen.dart';
import 'package:sales_management_application/shared/custom_elevated_button.dart';
import 'package:sales_management_application/shared/custom_text_field.dart';
import 'package:sales_management_application/shared/validators.dart';
import '../services/cubit/auth_cubit.dart';
import '../services/cubit/auth_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().login(
            _idController.text.trim(),
            _passwordController.text.trim(),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DashboardScreen(),
              ),
            );
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomTextField(
                    controller: _idController,
                    label: 'User ID',
                    keyboardType: TextInputType.number,
                    validator: Validators.fieldValidator,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: _passwordController,
                    label: 'Password',
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    validator: Validators.passwordValidator,
                  ),
                  const SizedBox(height: 20),
                  const SizedBox(height: 20),
                  state is AuthLoading
                      ? const CircularProgressIndicator()
                      : CustomElevatedButton(
                          text: "Login",
                          onPressed: _handleLogin,
                        ),
                  const SizedBox(height: 60),
                  const SocialButtonsRow()
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
