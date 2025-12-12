import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

const _size = 50.0;
const _bgColor = Colors.green;
const _borderColor = Colors.grey;
const _borderWidth = 3.0;
const _borderRadius = 8.0;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: _buildTwo(),
      ),
    );
  }

  List<Widget> _buildTwo() {
    return [
      _lineTop(),
      _line2(),
      _line3(),
      _line4(),
      _line5(),
      _line6(),
      _lineBottom(),
    ];
  }

  Widget _lineTop() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [_dot(), _dot(), _dot(), _dot(), _empty()],
    );
  }

  Widget _line2() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [_empty(), _empty(), _empty(), _empty(), _dot()],
    );
  }

  Widget _line3() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [_empty(), _empty(), _empty(), _dot(), _empty()],
    );
  }

  Widget _line4() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [_empty(), _empty(), _dot(), _empty(), _empty()],
    );
  }

  Widget _line5() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [_empty(), _dot(), _empty(), _empty(), _empty()],
    );
  }

  Widget _line6() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [_dot(), _empty(), _empty(), _empty(), _empty()],
    );
  }

  Widget _lineBottom() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [_dot(), _dot(), _dot(), _dot(), _dot()],
    );
  }

  Widget _dot() {
    return Container(
      width: _size,
      height: _size,
      decoration: BoxDecoration(
        color: _bgColor,
        borderRadius: const BorderRadius.all(Radius.circular(_borderRadius)),
        border: Border.all(color: _borderColor, width: _borderWidth),
      ),
    );
  }

  Widget _empty() {
    return const SizedBox(width: _size, height: _size);
  }
}
