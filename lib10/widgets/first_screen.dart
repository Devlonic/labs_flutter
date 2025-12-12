import 'package:flutter/material.dart';
import 'package:lab10/widgets/second_screen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final controllerText = TextEditingController();
  double fontSize = 16;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Text previewer"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: controllerText,

              decoration: InputDecoration(
                helperText: "Enter some text",
                label: const Text("Text"),

                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Row(
              children: [
                Text(
                  "Font size: ${fontSize.toStringAsFixed(0)}",
                  style: const TextStyle(fontSize: 14),
                ),

                Expanded(
                  child: Slider(
                    value: fontSize,
                    min: 12,
                    max: 100,

                    inactiveColor: Colors.grey.shade300,
                    onChanged: (v) {
                      setState(() {
                        fontSize = v;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            Center(
              child: ElevatedButton(
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SecondScreen(
                        text: controllerText.text,
                        size: fontSize,
                      ),
                    ),
                  );

                  _handleResult(result);
                },
                child: const Text(
                  "Preview",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleResult(dynamic result) {
    String message;

    if (result == "ok") {
      message = "Cool!";
    } else if (result == "cancel") {
      message = "Let’s try something else";
    } else {
      message = "Don't know what to say";
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Image.network(
              "https://emojiisland.com/cdn/shop/products/"
              "Robot_Emoji_Icon_abe1111a-1293-4668-bdf9-9ceb05cff58e_large.png?v=1571606090",
              width: 40,
              height: 40,
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}
