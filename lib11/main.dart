import 'package:flutter/material.dart';
import 'package:lab11/widgets/provider.dart';
import 'package:lab11/widgets/red_container.dart';
import 'package:lab11/widgets/slider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (BuildContext context) => ContainerConfigProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 201, 165, 223),
          centerTitle: true,
          title: const Text(
            'Flutter Demo Home Page',
            style: TextStyle(color: Colors.black),
          ),
        ),
        body: const Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [SliderSection(), SizedBox(height: 30), RedContainer()],
          ),
        ),
      ),
    );
  }
}
