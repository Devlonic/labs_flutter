import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  double tl = 0;
  double tr = 0;
  double bl = 0;
  double br = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter Demo Home Page'),
        backgroundColor: Colors.purple[100],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(tl),
                  topRight: Radius.circular(tr),
                  bottomLeft: Radius.circular(bl),
                  bottomRight: Radius.circular(br),
                ),
              ),
            ),
            SizedBox(height: 30),

            SizedBox(
              width: 600,
              height: 200,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Text("TL:"),
                      Text(tl.toStringAsFixed(1)),
                      Slider(
                        value: tl,
                        min: 0,
                        max: 150,
                        onChanged: (v) => setState(() => tl = v),
                      ),
                      Text("BL:"),
                      Text(bl.toStringAsFixed(1)),

                      Slider(
                        value: bl,
                        min: 0,
                        max: 150,
                        onChanged: (v) => setState(() => bl = v),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text("TR:"),
                      Text(tr.toStringAsFixed(1)),
                      Slider(
                        value: tr,
                        min: 0,
                        max: 150,
                        onChanged: (v) => setState(() => tr = v),
                      ),
                      Text("BR:"),
                      Text(br.toStringAsFixed(1)),

                      Slider(
                        value: br,
                        min: 0,
                        max: 150,
                        onChanged: (v) => setState(() => br = v),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
