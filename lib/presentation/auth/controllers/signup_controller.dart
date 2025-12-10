// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:npapp/services/auth_services.dart';
import 'package:npapp/presentation/pdf_quran.dart';

class SignupController {
  final AuthServices auth = AuthServices();

  Future<void> signup({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    debugPrint("Attempting Signup...");

    var res = await auth.registerUser(email: email, password: password);

    if (res["status"] == true) {
      debugPrint("STATUS: Signup success");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => PdfQuran()),
      );
    } else {
      debugPrint("STATUS: Signup failed");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(res["message"])));
    }
  }
}
