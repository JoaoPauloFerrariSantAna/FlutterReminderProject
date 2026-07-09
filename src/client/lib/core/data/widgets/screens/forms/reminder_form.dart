import 'package:client/core/constants/default_lengths.dart';
import 'package:client/core/constants/sizes.dart';
import 'package:client/core/data/widgets/screens/forms/form_helpers/commons.dart';
import 'package:client/core/requests.dart';
import 'package:flutter/material.dart';

class _ReminderFormState extends State<ReminderForm>
{
  final GlobalKey<FormState> _key = new GlobalKey<FormState>();
  final TextEditingController _titleController = new TextEditingController();
  final TextEditingController _descriptionController = new TextEditingController();

  final String uid;

  _ReminderFormState({ required this.uid });

  @override
  void dispose() {
    this._titleController.dispose();
    this._descriptionController.dispose();
    super.dispose();
  }

  bool _isFormValid()
  {
    return _key.currentState!.validate();
  }

  void _showSnackBar(String message)
  {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message))
    );
  }

  void _submit(BuildContext context)
  {
    if(!_isFormValid())
    {
      _showSnackBar("Something went wrong along the way!");
      return;
    }

    registerReminder(_titleController.text, _descriptionController.text, uid);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _key,
        child: new Column(
          children: [
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                label: const Text("Reminder's title"),
                hint: const Text("Descriptive title"),
                hintStyle: const TextStyle(fontStyle: FontStyle.italic),
                icon: Icon(Icons.title),
                border: const OutlineInputBorder()
              ),
              validator: (value) {
                return (
                  isEmpty(value) || isUnderMin(value!, reminderTitleMinLength))? 
                  "Title is obligatory"
                  : null; 
              }
          ),
          new SizedBox(height: defaultHeightAmount * 2),
          TextFormField(
            controller: _descriptionController,
            decoration: InputDecoration(
              label: const Text("Reminder's description"),
              hintStyle: const TextStyle(fontStyle: FontStyle.italic),
              icon: Icon(Icons.description),
              border: const OutlineInputBorder()
            ),
            validator: null,
          ),
          new SizedBox(height: defaultHeightAmount * 2),
          ElevatedButton(
            onPressed: () {
              _submit(context);
              _showSnackBar("Reminder registered");
            },
            child: const Text("Place reminder"),
          )
          ]
        )
      ),
    );
  }
}

class ReminderForm extends StatefulWidget
{
  final String uid;

  const ReminderForm({ required this.uid });

  @override
  State<StatefulWidget> createState() {
    return new _ReminderFormState(uid: this.uid);
  }
}