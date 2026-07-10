import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'auth/login_screen.dart';
import 'home_screen.dart';

class StudentView extends StatefulWidget {
  const StudentView({super.key});

  @override
  State<StudentView> createState() => _StudentViewState();
}

class _StudentViewState extends State<StudentView> {
  String email = '';
  String phone = '';
  String userType = '';

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  void loadUserData() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    setState(() {
      email = sp.getString('email') ?? 'No Email';
      phone = sp.getString('phone') ?? 'No Phone';
      userType = sp.getString('userType') ?? 'Unknown';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Profile')),
      // --- WRAPPED COLUMN IN SingleChildScrollView ---
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SizedBox(
            width: double.infinity, // <--- THIS FORCES IT TO CENTER
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 50), // Added padding at the top
                const CircleAvatar(
                  radius: 50,
                  child: Icon(Icons.person, size: 50),
                ),
                const SizedBox(height: 20),
                Text('Type: $userType', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text('Email: $email', style: const TextStyle(fontSize: 16)),
                Text('Phone: $phone', style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 40),

                // Button to access your lab tasks
                ElevatedButton.icon(
                  icon: const Icon(Icons.menu_book),
                  label: const Text('Go to All Lab Tasks'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const HomeScreen())
                    );
                  },
                ),
                const SizedBox(height: 20),

                // Logout button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () async {
                    SharedPreferences sp = await SharedPreferences.getInstance();
                    // Just set logged in to false instead of wiping data
                    await sp.setBool('isLoggedIn', false);

                    if (context.mounted) {
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                              (route) => false
                      );
                    }
                  },
                  child: const Text('Logout', style: TextStyle(color: Colors.white)),
                ),
                const SizedBox(height: 50), // Bottom padding
              ],
            ),
          ),
        ),
      ),
    );
  }
}