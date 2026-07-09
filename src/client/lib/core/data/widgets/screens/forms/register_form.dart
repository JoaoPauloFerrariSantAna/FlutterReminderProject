import 'package:client/core/constants/app_routes.dart';
import 'package:client/core/constants/default_lengths.dart';
import 'package:client/core/constants/sizes.dart';
import 'package:client/core/data/widgets/screens/forms/form_helpers/commons.dart';
import 'package:client/core/requests.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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

  void _submit()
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
            new Container(
              height: defaultContainerHeight * 2,
              child: Column(
                children: [
                  TextFormField(
                    autofocus: true,
                    decoration: InputDecoration(
                      label: const Text("Name"),
                      hintText: "Nome de usuário",
                      hintStyle: TextStyle(fontStyle: FontStyle.italic),
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.perm_identity),
                    ),
                    controller: _nameController,
                    validator: (value) {
                      return (isEmpty(value!) || isUnderMin(value, stringMinLength))? "name is invalid" : null;
                    },
                  ),
                  new SizedBox(height: defaultHeightAmount * 2),
                  TextFormField(
                    decoration: InputDecoration(
                      label: const Text("Email"),
                      hintText: "Email",
                      hintStyle: TextStyle(fontStyle: FontStyle.italic),
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.info)
                    ),
                    controller: _emailController,
                    validator: (value) {
                      return (isEmpty(value!) || isUnderMin(value, emailMinLength)) ? "email is invalid" : null;
                    },
                  ),
                  new SizedBox(height: defaultHeightAmount * 2),
                  TextFormField(
                    decoration: InputDecoration(
                      label: const Text("Password"),
                      hintText: "Senha forte",
                      hintStyle: TextStyle(fontStyle: FontStyle.italic),
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.visibility)
                    ),
                    controller: _passwordController,
                    validator: (value) {
                      return (isEmpty(value!) || isUnderMin(value, passwordMinLength)) ? "password is weak" : null;
                    },
                  )
                ],
              ),
            ),

            ElevatedButton(onPressed: _submit, child: const Text("Submit"))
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
  State<RegisterForm> createState() {
    return new _RegisterFormState();
  }
}