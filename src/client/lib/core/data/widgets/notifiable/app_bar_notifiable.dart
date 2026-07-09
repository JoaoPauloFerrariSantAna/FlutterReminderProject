import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../notifiers/appbar_notifier.dart';

class _AppBarNotifiableState extends State<AppBarNotifiable>
{
  // int _reminderCounter = 0;

  // void incrementCounter(int newAmount)
  // {
  //   setState(() {
  //     _reminderCounter = newAmount;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // title: Text("You (${_reminderCounter})")
      title: Text("You (${context.watch<AppbarNotifier>().reminderCounter})")
    );
  }
}

class AppBarNotifiable extends StatefulWidget
{
  const AppBarNotifiable({ super.key });

  @override
  State<AppBarNotifiable> createState() {
    return _AppBarNotifiableState();
  }
}