import 'package:flutter/material.dart';

class ButtonR extends StatelessWidget {
  final String? name;
  final VoidCallback onTap;
  final bool loading;

  const ButtonR({super.key, required this.name, required this.onTap, this.loading = false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 60,
        width: 300,
        color: Colors.blue, // Changed to blue to match your app theme!
        child: Center(
            child: loading
                ? const CircularProgressIndicator(strokeWidth: 3, color: Colors.white)
                : Text('$name', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))),
      ),
    );
  }
}