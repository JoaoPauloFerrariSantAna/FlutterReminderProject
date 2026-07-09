import 'package:client/core/constants/default_lengths.dart';
import 'package:client/core/data/widgets/screens/forms/form_helpers/commons.dart';
import 'package:flutter/material.dart';

class TextFieldDefault extends StatelessWidget
{
  final TextEditingController controller;
  final String label;
  final String errorLabel;

  const TextFieldDefault({ 
    super.key,
    required this.controller,
    required this.label,
    required this.errorLabel
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: this.controller,
      decoration: InputDecoration(
        label: Text(this.label),
        border: UnderlineInputBorder()
      ),
      validator: (value) {
        return (
          isEmpty(value) ||
          isUnderMin(value!, stringMinLength)
        )
        ? this.errorLabel
        : null;
      }
    );
  }
}