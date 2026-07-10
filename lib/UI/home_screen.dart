import 'package:flutter/material.dart';
import 'light_simulator_screen.dart';
import 'auth/login_screen.dart';
import 'auth/signup_screen.dart';
import 'group_list_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'api_list_screen.dart';
import 'students_list_screen.dart';
import 'reusable_row_screen.dart';
import 'food_list_screen.dart';
import 'auth/reqres_signup_screen.dart';
import 'auth/firebase_signup_screen.dart';
import 'post_screen.dart';
import 'map_screen.dart';
import 'lab16_screen.dart';
import 'stripe_payment_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- APP BAR ---
      appBar: AppBar(
        title: const Text(
          'My Tasks',
          style: TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0.5),
        ),
        backgroundColor: Colors.blueGrey[900], // Professional dark slate instead of purple
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),

      // --- DRAWER MENU ---
      drawer: Drawer(
        child: Column(
          children: [
            // Modern Drawer Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 60, bottom: 20, left: 20, right: 20),
              color: Colors.blueGrey[900],
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.teal,
                    child: Text(
                      'SU', // Initials
                      style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Saad Ullah',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Lab Tasks & Projects',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),

            // Scrollable List of Tasks
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  ListTile(
                    leading: const Icon(Icons.lightbulb_outline, color: Colors.amber),
                    title: const Text('Light Simulator'),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LightSimulatorScreen())),
                  ),
                  ListTile(
                    leading: const Icon(Icons.login, color: Colors.blueGrey),
                    title: const Text('Login Screen'),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen())),
                  ),
                  ListTile(
                    leading: const Icon(Icons.person_add_alt_1, color: Colors.blueGrey),
                    title: const Text('Signup Screen'),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => SignupScreen())),
                  ),
                  ListTile(
                    leading: const Icon(Icons.list_alt, color: Colors.blueGrey),
                    title: const Text('Group List View'),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => GroupListScreen())),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.cloud_download_outlined, color: Colors.teal),
                    title: const Text('Lab 9: API Data Fetch'),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ApiListScreen())),
                  ),
                  ListTile(
                    leading: const Icon(Icons.people_outline, color: Colors.teal),
                    title: const Text('Lab 10: Students List'),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const StudentsListScreen())),
                  ),
                  ListTile(
                    leading: const Icon(Icons.announcement_outlined, color: Colors.teal),
                    title: const Text('Lab 10: Announcements'),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ApiListScreen())),
                  ),
                  ListTile(
                    leading: const Icon(Icons.view_list_rounded, color: Colors.teal),
                    title: const Text('Lab 10: Reusable Row'),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ReusableRowScreen())),
                  ),
                  ListTile(
                    leading: const Icon(Icons.fastfood_outlined, color: Colors.orange),
                    title: const Text('Lab 11: Food API (GET)'),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FoodListScreen())),
                  ),
                  ListTile(
                    leading: const Icon(Icons.app_registration, color: Colors.deepPurpleAccent),
                    title: const Text('Lab 11: Reqres Reg (POST)'),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ReqresSignupScreen())),
                  ),
                  ListTile(
                    leading: const Icon(Icons.local_fire_department_outlined, color: Colors.deepOrange),
                    title: const Text('Lab 13: Firebase SignUp'),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FirebaseSignupScreen())),
                  ),
                  ListTile(
                    leading: const Icon(Icons.post_add, color: Colors.blue),
                    title: const Text('Lab 14: Post Screen'),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PostScreen())),
                  ),
                  ListTile(
                    leading: const Icon(Icons.map_outlined, color: Colors.green),
                    title: const Text('Lab 15: Google Maps'),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MapScreen())),
                  ),
                  ListTile(
                    leading: const Icon(Icons.data_object, color: Colors.indigo),
                    title: const Text('Lab 16: Fetch Data'),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Lab16Screen())),
                  ),
                  ListTile(
                    leading: const Icon(Icons.payment, color: Colors.lightBlue),
                    title: const Text('Assign 3: Stripe Payment'),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const StripePaymentScreen())),
                  ),
                ],
              ),
            ),

            // --- LOGOUT BUTTON ---
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: const Text('Logout', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
              onTap: () async {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                await prefs.clear();
                if (context.mounted) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                }
              },
            ),
            const SizedBox(height: 10), // Padding at bottom of drawer
          ],
        ),
      ),

      // --- MAIN BODY ---
      body: Container(
        color: Colors.grey[50], // Soft, clean background color
        width: double.infinity,
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.layers_rounded,
                    size: 90,
                    color: Colors.blueGrey[200],
                  ),
                  const SizedBox(height: 30),
                  Text(
                    'Welcome, Saad Ullah!',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: Colors.blueGrey[900],
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    'Swipe right from the edge or tap the menu icon (≡) above to explore all lab implementations.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.blueGrey[600],
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}