import 'package:flutter/material.dart';
import 'package:npapp/presentation/auth/controllers/signup_controller.dart';
import 'package:npapp/widgets/input_form.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final formKey = GlobalKey<FormState>();
  final email = TextEditingController();
  final password = TextEditingController();
  final controller = SignupController();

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
              validator: (v) =>
                  v!.length < 6 ? "Minimum 6 characters required" : null,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text("Create Account"),
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    controller.signup(
                      context: context,
                      email: email.text.trim(),
                      password: password.text.trim(),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
