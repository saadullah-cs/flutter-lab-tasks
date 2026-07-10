import 'package:flutter/material.dart';

class GroupListScreen extends StatelessWidget {
  GroupListScreen({super.key});

  // Flattened data structure to easily use a single ListView.builder
  final List<dynamic> listData = [
    'Team A',
    {'name': 'Klay Lewis', 'initials': 'KL', 'color': Colors.pinkAccent},
    {'name': 'Ehsan Woodard', 'initials': 'EW', 'color': Colors.purple[300]},
    {'name': 'River Bains', 'initials': 'RB', 'color': Colors.blueGrey[300]},
    'Team B',
    {'name': 'Toyah Downs', 'initials': 'TD', 'color': Colors.redAccent[200]},
    {'name': 'Tyla Kane', 'initials': 'TK', 'color': Colors.teal[300]},
    'Team C',
    {'name': 'Marcus Romero', 'initials': 'MR', 'color': Colors.amber[400]},
    {'name': 'Farrah Parkes', 'initials': 'FP', 'color': Colors.deepPurple[300]},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Light grey background like the image
      appBar: AppBar(
        title: const Text('Group List View Demo', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue[500],
      ),

      // --- Required ListView.builder ---
      body: ListView.builder(
        itemCount: listData.length,
        itemBuilder: (context, index) {
          final item = listData[index];

          // If the item is a String, it's a Header (Team A, Team B, etc.)
          if (item is String) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(15, 20, 15, 5),
              child: Text(
                item,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            );
          }

          // it's a map containing user data, so we build a Card + ListTile
          else {
            return Card(
              color: Colors.white,
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              elevation: 2, // Gives the slight shadow seen in the image
              child: ListTile(
                // Required ListTile components
                leading: CircleAvatar(
                  backgroundColor: item['color'],
                  child: Text(
                    item['initials'],
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                title: Text(
                  item['name'],
                  style: const TextStyle(fontSize: 16),
                ),
                trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              ),
            );
          }
        },
      ),
    );
  }
}