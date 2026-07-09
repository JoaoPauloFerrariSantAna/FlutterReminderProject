import 'package:client/core/constants/app_routes.dart';
import 'package:client/core/constants/sizes.dart';
import 'package:client/core/requests.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:client/core/data/widgets/default/default_text_field.dart';

class _RegisterFormState extends State<RegisterForm>
{
  final GlobalKey<FormState> _key = new GlobalKey<FormState>();

  final TextEditingController _nameController  = new TextEditingController();
  final TextEditingController _emailController = new TextEditingController();
  final TextEditingController _passwordController = new TextEditingController();

  bool _isFormValid()
  { 
    return _key.currentState!.validate();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

   void _submit(BuildContext context)
  {
    if(!_isFormValid()) return;

    registerUser(_nameController.text, _emailController.text, _passwordController.text)
      .then((id) => context.go("${dynamicRoutes[0].prefix}?uid=$id"));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(defaultPaddingAmount),
      child: Form(
        key: _key,
        child: Column(
          children: [
            new TextFieldDefault(controller: _nameController, label: "Name", errorLabel: "invalid name"),
            new SizedBox(height: defaultHeightAmount * 2),

            new TextFieldDefault(controller: _emailController, label: "Email", errorLabel: "invalid email"),
            new SizedBox(height: defaultHeightAmount * 2),

            new TextFieldDefault(controller: _passwordController, label: "Password", errorLabel: "invalid password"),
            new SizedBox(height: defaultHeightAmount * 4),
            ElevatedButton(onPressed: () => _submit(context), child: const Text("Submit"))
          ]
        )
      )
    );
  }
}

class RegisterForm extends StatefulWidget
{
  const RegisterForm({ super.key });

  @override
  State<RegisterForm> createState()
  {
    return new _RegisterFormState();
  }
}