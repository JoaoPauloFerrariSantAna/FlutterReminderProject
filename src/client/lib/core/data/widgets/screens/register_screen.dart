import 'package:client/core/data/widgets/screens/forms/register_form.dart';
import 'package:client/core/data/widgets/default/default_app_bar.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget
{
  const RegisterScreen({ super.key });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarDefault(title: "Register"),
      body: const Center(child: const RegisterForm()) 
    );
  }
}