import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'auth/login_screen.dart';
import 'add_post_screen.dart';
import '../Utilize/Utilize.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  final auth = FirebaseAuth.instance;

  final databaseRef = FirebaseDatabase.instance.ref('Posts');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PostScreen'),
        backgroundColor: Colors.blue,
        actions: [
          // Logout functionality
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              auth.signOut().then((value) {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
              }).onError((error, stackTrace) {
                Utilize().toastmessage(context, error.toString());
              });
            },
          ),
        ],
      ),

      body: StreamBuilder(
        stream: databaseRef.onValue, // Listening to the live database
        builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {

          // State A: Still loading data from the internet
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // State B: The 'Posts' node doesn't exist yet or is empty
          if (!snapshot.hasData || snapshot.data!.snapshot.value == null) {
            return const Center(child: Text('No posts yet! Click + to add one.'));
          }

          // State C: Data successfully received!
          // We convert the complex Firebase Map into a simple List
          Map<dynamic, dynamic> map = snapshot.data!.snapshot.value as dynamic;
          List<dynamic> list = map.values.toList();

          // Build a scrollable list of Cards
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: const Icon(Icons.local_fire_department, color: Colors.orange),
                  // Grabbing the 'title' and 'id' we saved in the AddPostScreen
                  title: Text(list[index]['title'].toString()),
                  subtitle: Text('Post ID: ${list[index]['id']}'),
                ),
              );
            },
          );
        },
      ),

      // Floating Action Button to add new posts
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const AddPostScreen()));
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}