import 'package:client/core/data/widgets/notifiable/app_bar_notifiable.dart';
import 'package:flutter/material.dart';

class AppbarNotifier extends ChangeNotifier {
  final List<AppBarNotifiable> _appBars = [];

  int _reminderCounter = 0;

  int get reminderCounter => _reminderCounter;

  void incrementCounter(int newAmount) {
    _reminderCounter = newAmount;
    notifyListeners();
  }

  void clear() {
    _appBars.clear();
    notifyListeners();
  }

  void add(AppBarNotifiable appbar) {
    _appBars.add(appbar);
  }

  void update() {}
}
