import 'package:client/core/data/entities/reminder_entity.dart';
import 'package:client/core/requests.dart';
import 'package:client/core/constants/sizes.dart';
import 'package:flutter/material.dart';

class ReminderContainer extends StatelessWidget
{
  final String uid;

  const ReminderContainer({ super.key, required this.uid });

  Text _prepareReminderTitle(String title)
  {
    return Text(
      title.toUpperCase(),
      style: TextStyle(fontWeight: FontWeight.bold)
    );
  }

  Column _geReminderStructure(ReminderEntity re)
  {
    return Column(
      children: [
        _prepareReminderTitle(re.title),
        Text(re.description),
      ]
    );
  }

  Container _generateReminderContainer(Map<String, dynamic> data, int index)
  {
    // i refuse to use and create fromJson
    ReminderEntity re = new ReminderEntity(
      title: data["reminder$index"]["title"],
      description: data["reminder$index"]["description"],
      // createdAt: createdAt
    );

    return new Container(
      margin: EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        border: BoxBorder.all(),
        borderRadius: BorderRadius.all(Radius.circular(80)) 
      ),
      child: Padding(
        padding: EdgeInsetsGeometry.all(defaultPaddingAmount * 2),
        child: _geReminderStructure(re)
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    // https://stackoverflow.com/questions/55011075/return-a-list-from-a-future-in-flutter/55011199#55011199
    return FutureBuilder(
      future: returnReminders(this.uid),
      builder: (context, AsyncSnapshot<Map<String, dynamic>> snapshot) => ListView.builder(
        shrinkWrap: true,
        itemCount: snapshot.data!.length,
        itemBuilder: (context, index) => _generateReminderContainer(snapshot.data!, index)
      )
    );
  }
}