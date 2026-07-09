import 'package:client/core/constants/app_routes.dart';
import 'package:client/core/constants/default_lengths.dart';
import 'package:client/core/constants/sizes.dart';
import 'package:client/core/data/widgets/screens/forms/form_helpers/commons.dart';
import 'package:client/core/requests.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class _LoginFormState extends State<LoginForm>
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

    returnUId(_nameController.text, _emailController.text)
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
                    decoration: InputDecoration(
                      label: const Text("Username"),
                      hintText: "Nome de usuário",
                      hintStyle: TextStyle(fontStyle: FontStyle.italic),
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.face),
                    ),
                    autofocus: true,
                    controller: _nameController,
                    validator: (value) {
                      return (isEmpty(value!) || isUnderMin(value, stringMinLength))? "name is invalid" : null;
                    },
                  ),
        
                  SizedBox(height: defaultHeightAmount * 2),

                  TextFormField(
                    decoration: InputDecoration(
                      label: const Text("Email"),
                      hintText: "Email aqui",
                      hintStyle: TextStyle(fontStyle: FontStyle.italic),
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.info)
                    ),
                    controller: _emailController,
                    validator: (String? value) => (isUnderMin(value!, emailMinLength) ? "email is invalid" : null)
                  ),
                ]
              ),
            ),

            new Container(
              child: Column(
                children: [
                  SizedBox(height: defaultHeightAmount * 2),
                  ElevatedButton(
                    child: const Text("Submit"),
                    onPressed: () => _submit(context),
                  )
                ],
              )
            )
          ],
        )
      )
    );
  }
}

class LoginForm extends StatefulWidget
{
  const LoginForm({ super.key });

  @override
  State<LoginForm> createState() {
    return new _LoginFormState();
  }
}