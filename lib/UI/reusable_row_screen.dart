import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../Models/user_model.dart';

class ReusableRowScreen extends StatefulWidget {
  const ReusableRowScreen({super.key});

  @override
  State<ReusableRowScreen> createState() => _ReusableRowScreenState();
}

class _ReusableRowScreenState extends State<ReusableRowScreen> {

  Future<List<UserModel>> getUsers() async {
    final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => UserModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Task 3: Reusable Row')),
      body: FutureBuilder<List<UserModel>>(
        future: getUsers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                var user = snapshot.data![index];
                // Using the custom widget
                return ReusableRow(
                  title: user.name ?? 'No Name',
                  subtitle: user.email ?? 'No Email',
                  value: user.city ?? 'No City',
                );
              },
            );
          }
        },
      ),
    );
  }
}

// --- CUSTOM REUSABLE WIDGET ---
class ReusableRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final String value;

  const ReusableRow({super.key, required this.title, required this.subtitle, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text(subtitle, style: const TextStyle(color: Colors.grey)),
            ],
          ),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)),
        ],
      ),
    );
  }
}