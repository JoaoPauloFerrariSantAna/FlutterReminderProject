import 'package:client/core/constants/sizes.dart';
import 'package:client/core/data/widgets/default/default_app_bar.dart';
import 'package:client/core/data/widgets/screens/divs/reminder_container.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget
{
  final String id;

  const ProfileScreen({ super.key, required this.id });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarDefault(title: "Your profile"),
      body: Column(
          children: [
            ElevatedButton(
              onPressed: () => context.go("/profile/${this.id}"),
              child: const Text("Create new reminder"),
            ),
            SizedBox(height: defaultHeightAmount * 4),
            new ReminderContainer(uid: this.id),
          ]
        )
      );
  }
}