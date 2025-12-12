import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  final String text;
  final double size;

  const SecondScreen({super.key, required this.text, required this.size});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Preview")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: TextStyle(fontSize: size),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => Navigator.pop(context, "ok"),
                  child: const Text("Ok"),
                ),
                SizedBox(width: 16),
                OutlinedButton(
                  onPressed: () => Navigator.pop(context, "cancel"),
                  child: const Text("Cancel"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
