import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../UI/auth/login_screen.dart'; // Make sure this path is correct!
import '../UI/post_screen.dart';

class SplashServices {
  void isLogin(BuildContext context) {
    // Check Firebase for a currently logged-in user
    final auth = FirebaseAuth.instance;
    final user = auth.currentUser;

    Timer(const Duration(seconds: 5), () {
      if (context.mounted) {
        if (user != null) {
          // User is already logged in, skip login screen!
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const PostScreen()));
        } else {
          // No user found, go to Login
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
        }
      }
    });
  }
}