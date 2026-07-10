import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import '../Utilize/Utilize.dart';

class AddPostScreen extends StatefulWidget {
  const AddPostScreen({super.key});

  @override
  State<AddPostScreen> createState() => _AddPostScreenState();
}

class _AddPostScreenState extends State<AddPostScreen> {
  final postController = TextEditingController();
  bool loading = false;

  // A reference to the 'Posts' table in Firebase Realtime Database
  final databaseRef = FirebaseDatabase.instance.ref('Posts');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AddPostScreen'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Multiline Text Field
            TextFormField(
              controller: postController,
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: 'Write something ........',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),

            // Submit Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: () {
                  // Validation of empty input
                  if (postController.text.trim().isEmpty) {
                    Utilize().toastmessage(context, 'Post cannot be empty!');
                    return;
                  }

                  setState(() {
                    loading = true; // Show loading indicator
                  });

                  // Generating Unique Firebase Key using timestamp
                  String id = DateTime.now().millisecondsSinceEpoch.toString();

                  // Saving to Firebase Realtime Database
                  databaseRef.child(id).set({
                    'id': id,
                    'title': postController.text.toString()
                  }).then((value) {
                    // Upon success: clear input, stop loading, show toast, and go back
                    Utilize().toastmessage(context, 'Post added successfully');
                    postController.clear();
                    setState(() {
                      loading = false;
                    });
                    Navigator.pop(context); // Navigate back to PostScreen
                  }).onError((error, stackTrace) {
                    // Handle Errors
                    Utilize().toastmessage(context, error.toString());
                    setState(() {
                      loading = false;
                    });
                  });
                },
                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Add', style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            )
          ],
        ),
      ),
    );
  }
}