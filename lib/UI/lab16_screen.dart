import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart'; // Required for Animated List

class Lab16Screen extends StatefulWidget {
  const Lab16Screen({super.key});

  @override
  State<Lab16Screen> createState() => _Lab16ScreenState();
}

class _Lab16ScreenState extends State<Lab16Screen> {
  final databaseRef = FirebaseDatabase.instance.ref('Posts');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 16: Fetch Data'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          // ==========================================
          // METHOD 1: FirebaseAnimatedList
          // ==========================================
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text('Method 1: FirebaseAnimatedList',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
          ),
          Expanded(
            child: FirebaseAnimatedList(
              query: databaseRef,
              defaultChild: const Center(child: CircularProgressIndicator()),
              itemBuilder: (context, snapshot, animation, index) {
                return SizeTransition(
                  sizeFactor: animation,
                  child: Card(
                    color: Colors.blue.shade50,
                    margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: ListTile(
                      leading: const Icon(Icons.animation, color: Colors.blue),
                      title: Text(snapshot.child('title').value.toString()),
                      subtitle: Text('ID: ${snapshot.child('id').value.toString()}'),
                    ),
                  ),
                );
              },
            ),
          ),

          const Divider(thickness: 3, color: Colors.grey),

          // ==========================================
          // METHOD 2: StreamBuilder
          // ==========================================
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text('Method 2: StreamBuilder',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange)),
          ),
          Expanded(
            child: StreamBuilder(
              stream: databaseRef.onValue,
              builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.snapshot.value == null) {
                  return const Center(child: Text('No posts yet!'));
                }

                Map<dynamic, dynamic> map = snapshot.data!.snapshot.value as dynamic;
                List<dynamic> list = map.values.toList();

                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    return Card(
                      color: Colors.orange.shade50,
                      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      child: ListTile(
                        leading: const Icon(Icons.stream, color: Colors.orange),
                        title: Text(list[index]['title'].toString()),
                        subtitle: Text('ID: ${list[index]['id']}'),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}