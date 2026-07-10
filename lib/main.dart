import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'exam_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  Stripe.publishableKey = 'pk_test_51TZrqsD0YaI1FPkW7tTFEVPMseUrLOl3fHjC7DLMyBiW5JbT9aVG9yeiiX1seAPLbAmEKOKXQ0nEKA3ajlWhgwoE00wnmCSbWk';
  await Stripe.instance.applySettings();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Data Science Book Store',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
      ),
      // Route directly to the Exam Application
      home: const ExamHomeScreen(),
    );
  }
}