import 'package:flutter/material.dart';
import 'package:hassan_farooq_siddiqi/task12/mvc/models/counter_model.dart';

class CounterController extends ChangeNotifier {
  final CounterModel _model = CounterModel();

  int get count => _model.count;

  void increment() {
    _model.increment();
    notifyListeners();
  }

  void decrement() {
    _model.decrement();
    notifyListeners();
  }

  void reset() {
    _model.reset();
    notifyListeners();
  }
}