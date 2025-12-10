import 'package:flutter/material.dart';
import 'package:npapp/presentation/auth/controllers/login_controller.dart';
import 'package:npapp/widgets/input_form.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  final email = TextEditingController();
  final password = TextEditingController();
  final controller = LoginController();

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FormInput(
              label: "Email",
              hint: "Enter your email",
              controller: email,
              keyboardType: TextInputType.emailAddress,
              validator: (v) => v!.isEmpty ? "Email is required" : null,
            ),
            FormInput(
              label: "Password",
              hint: "Enter your password",
              obscureText: true,
              controller: password,
              validator: (v) => v!.isEmpty ? "Password is required" : null,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text("Login"),
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    controller.login(
                      context: context,
                      email: email.text.trim(),
                      password: password.text.trim(),
                    );
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
