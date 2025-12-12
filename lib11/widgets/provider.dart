import 'package:flutter/material.dart';

class ContainerConfigProvider extends ChangeNotifier {
  double width = 70;
  double height = 80;
  double radius = 40;

  void setWidth(double value) {
    width = value;
    notifyListeners();
  }

  void setHeight(double value) {
    height = value;
    notifyListeners();
  }

  void setRadius(double value) {
    radius = value;
    notifyListeners();
  }
}
