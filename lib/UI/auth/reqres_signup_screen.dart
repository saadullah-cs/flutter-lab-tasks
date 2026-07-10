import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ReqresSignupScreen extends StatefulWidget {
  const ReqresSignupScreen({super.key});

  @override
  State<ReqresSignupScreen> createState() => _ReqresSignupScreenState();
}

class _ReqresSignupScreenState extends State<ReqresSignupScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoading = false;

  void registerUser() async {
    setState(() {
      isLoading = true;
    });

    try {
      final response = await http.post(
        Uri.parse('https://reqres.in/api/register'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer YOUR_MOCK_API_KEY_123', // Lab Requirement
        },
        body: jsonEncode({
          'email': emailController.text.trim(),
          'password': passwordController.text.trim(),
        }),
      );

      if (response.statusCode == 200) {
        // Parse the token from the response
        var data = jsonDecode(response.body);
        String token = data['token'];

        if (mounted) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Success!', style: TextStyle(color: Colors.green)),
              content: Text('Registration successful.\n\nYour Token is:\n$token'),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))
              ],
            ),
          );
        }
      } else {
        // Show error (e.g., if you don't use eve.holt@reqres.in)
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed: ${response.body}')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 11: Register (POST)')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Email: eve.holt@reqres.in', style: TextStyle(color: Colors.red)),
            const SizedBox(height: 10),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isLoading ? null : registerUser,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('REGISTER USER', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}