import 'package:flutter/foundation.dart';
import 'package:hassan_farooq_siddiqi/task12/mvvm/models/counter_model.dart';

class CounterViewModel extends ChangeNotifier {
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