import 'package:flutter/material.dart';
// import 'package:flutter_randomcolor/flutter_randomcolor.dart';

class Counter {
  Counter({
    required this.value,
    required this.bgColor,
    required this.label,
  });

  int value;
  Color bgColor;
  String label;

  int get currentValue => value;

  void increment() {
    value++;
  }

  void decrement() {
    if (value > 0) value--;
  }

  void updateLabel(String newLabel) {
    label = newLabel;
  }

  String get getLabel => label;
}