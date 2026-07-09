import 'package:client/core/constants/sizes.dart';
import 'package:client/core/data/widgets/screens/forms/login_form.dart';
import 'package:client/core/data/widgets/default/default_app_bar.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget
{
  const LoginScreen({ super.key });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarDefault(title: "Login"),
      body: Center(
        child: const LoginForm()
      )
    );
  }
}