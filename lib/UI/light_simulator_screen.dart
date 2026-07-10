import 'package:flutter/material.dart';

class LightSimulatorScreen extends StatefulWidget {
  const LightSimulatorScreen({super.key});

  @override
  State<LightSimulatorScreen> createState() => _LightSimulatorScreenState();
}

class _LightSimulatorScreenState extends State<LightSimulatorScreen> {
  bool isLightOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(title: const Text('Light Simulator')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isLightOn ? Icons.lightbulb : Icons.lightbulb_outline,
              size: 150,
              color: isLightOn ? Colors.yellow : Colors.grey,
            ),
            const SizedBox(height: 20),
            Text(
              isLightOn ? 'Light is ON' : 'Light is OFF',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isLightOn ? Colors.yellow : Colors.grey,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            isLightOn = !isLightOn;
          });
        },
        backgroundColor: Colors.white,
        child: const Icon(Icons.power_settings_new, color: Colors.black),
      ),
    );
  }
}