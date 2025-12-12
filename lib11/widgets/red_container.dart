import 'package:flutter/material.dart';
import 'package:lab11/widgets/provider.dart';
import 'package:provider/provider.dart';

class RedContainer extends StatelessWidget {
  const RedContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final cfg = context.watch<ContainerConfigProvider>();

    return Container(
      width: cfg.width,
      height: cfg.height,
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.only(topRight: Radius.circular(cfg.radius)),
      ),
    );
  }
}
