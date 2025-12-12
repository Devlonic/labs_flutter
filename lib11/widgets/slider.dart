import 'package:flutter/material.dart';
import 'package:lab11/widgets/provider.dart';
import 'package:provider/provider.dart';

class SliderSection extends StatelessWidget {
  const SliderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cfg = context.watch<ContainerConfigProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Width: ${cfg.width.toStringAsFixed(2)}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Slider(
          activeColor: Colors.deepPurpleAccent,
          value: cfg.width,
          min: 20,
          max: 200,
          onChanged: cfg.setRadius,
        ),

        Text(
          "Height: ${cfg.height.toStringAsFixed(2)}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Slider(
          activeColor: Colors.deepPurpleAccent,

          value: cfg.height,
          min: 20,
          max: 200,
          onChanged: cfg.setHeight,
        ),

        Text(
          "Radius: ${cfg.radius.toStringAsFixed(2)}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Slider(
          activeColor: Colors.deepPurpleAccent,

          value: cfg.radius,
          min: 0,
          max: 120,
          onChanged: cfg.setRadius,
        ),
      ],
    );
  }
}
