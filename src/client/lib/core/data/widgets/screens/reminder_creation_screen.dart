import 'package:client/core/data/widgets/default/default_app_bar.dart';
import 'package:client/core/data/widgets/screens/forms/reminder_form.dart';
import 'package:flutter/material.dart';

class ReminderCreationScreen extends StatelessWidget
{
  final String uid; 

  const ReminderCreationScreen({ super.key, required this.uid });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarDefault(title: "Reminder creation"),
      body: new ReminderForm(uid: this.uid)
    );
  }
}