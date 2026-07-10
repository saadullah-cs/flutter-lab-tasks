import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../student_view.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  String selectedUserType = 'Student'; // Default

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),
            TextFormField(
              controller: phoneController,
              decoration: const InputDecoration(labelText: 'Phone Number', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),
            DropdownButtonFormField<String>(
              value: selectedUserType,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              items: ['Student', 'Teacher', 'Admin'].map((String value) {
                return DropdownMenuItem<String>(value: value, child: Text(value));
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  selectedUserType = newValue!;
                });
              },
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () async {
                SharedPreferences sp = await SharedPreferences.getInstance();

                // Save all the data
                await sp.setString('email', emailController.text);
                await sp.setString('phone', phoneController.text);
                await sp.setString('userType', selectedUserType);
                await sp.setBool('isLoggedIn', true);

                if (context.mounted) {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const StudentView()));
                }
              },
              child: const Text('Sign Up & Save Session'),
            )
          ],
        ),
      ),
    );
  }
}