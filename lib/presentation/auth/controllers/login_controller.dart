// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:npapp/services/auth_services.dart';
import 'package:npapp/presentation/pdf_quran.dart';

class LoginController {
  final AuthServices auth = AuthServices();

  Future<void> login({
    required BuildContext context,
    required String email,
    required String password,
  }) async {
    debugPrint("Attempting Login...");

    var res = await auth.loginUser(email: email, password: password);

    if (res["status"] == true) {
      debugPrint("STATUS: Login success");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => PdfQuran()),
      );
    } else {
      debugPrint("STATUS: Login failed");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(res["message"])));
    }
  }
}
