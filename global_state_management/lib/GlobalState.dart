import 'package:flutter/material.dart';
import 'Counter.dart';
import 'dart:math';

class GlobalState extends ChangeNotifier {
  final List<Counter> _counters = [];

  // List<int> get counters => List.unmodifiable(_counters);

  // // Add a counter
  // void addCounter() {
  //   _counters.add(0);
  //   notifyListeners();
  // }
  
  // // Remove a counter
  // void removeCounter(int index) {
  //   _counters.removeAt(index);
  //   notifyListeners();
  // }

  // // Increment a specific counter
  // void incrementCounter(int index) {
  //   _counters[index]++;
  //   notifyListeners();
  // }

  // // Decrement a specific counter
  // void decrementCounter(int index) {
  //   if (_counters[index] != 0) {
  //     _counters[index]--;
  //     notifyListeners();
  //   }
  // }

  List<Counter> get counters => List.unmodifiable(_counters);

  Color getRandomColor() {
    final Random random = Random();
    // Generate a light color by keeping RGB values high (180-255)
    int r = 180 + random.nextInt(76); // 180-255
    int g = 180 + random.nextInt(76);
    int b = 180 + random.nextInt(76);
    return Color.fromARGB(255, r, g, b);
  }

  // Add a counter
  void addCounter() {
   
    _counters.add(Counter(value: 0, bgColor: getRandomColor(), label: 'Counter ${_counters.length + 1}'));
    notifyListeners();
  }
  
  // Remove a counter
  void removeCounter(int index) {
    _counters.removeAt(index);
    notifyListeners();
  }

  // Increment a specific counter
  void incrementCounter(int index) {
    _counters[index].increment();
    notifyListeners();
  }

  // Decrement a specific counter
  void decrementCounter(int index) {
    _counters[index].decrement();
    notifyListeners();
  }

  int getValue(int index) {
    notifyListeners();
    return _counters[index].currentValue;
  }

  void reorderCounters(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex -= 1;
    final counter = _counters.removeAt(oldIndex);
    _counters.insert(newIndex, counter);
    notifyListeners();
  }

  void updateCounterColor(int index, Color newColor) {
    _counters[index].bgColor = newColor;
    notifyListeners();
  }

  void updateCounterLabel(int index, String newLabel) {
    _counters[index].updateLabel(newLabel);
    notifyListeners();
  }
}