import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../Models/food_model.dart';

class FoodListScreen extends StatefulWidget {
  const FoodListScreen({super.key});

  @override
  State<FoodListScreen> createState() => _FoodListScreenState();
}

class _FoodListScreenState extends State<FoodListScreen> {

  Future<List<FoodModel>> getFoodData() async {
    // WEBHOOK.SITE URL:
    final response = await http.get(Uri.parse('https://webhook.site/38b9c815-5943-4e8f-90b7-8cf5d4e8a608'));

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => FoodModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load food items');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 11: Food Menu (GET)')),
      body: FutureBuilder<List<FoodModel>>(
        future: getFoodData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                var food = snapshot.data![index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Horizontal Image Slider using PageView.builder
                      SizedBox(
                        height: 200,
                        child: PageView.builder(
                          itemCount: food.images!.length,
                          itemBuilder: (context, imgIndex) {
                            return Image.network(
                              food.images![imgIndex],
                              fit: BoxFit.cover,
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(food.name ?? '', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                            Text('Restaurant: ${food.restaurant}', style: const TextStyle(color: Colors.grey)),
                            const SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('\$${food.price}', style: const TextStyle(fontSize: 18, color: Colors.green, fontWeight: FontWeight.bold)),
                                Row(
                                  children: [
                                    const Icon(Icons.star, color: Colors.orange, size: 20),
                                    Text('${food.rating}'),
                                  ],
                                )
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}