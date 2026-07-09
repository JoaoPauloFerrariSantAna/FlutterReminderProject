import 'package:client/core/data/notifiers/user_entity_notifier.dart';
import 'package:flutter/material.dart';
import 'package:client/core/routes.dart';
import 'package:provider/provider.dart';

class App extends StatelessWidget {
  const App({ super.key });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<UserEntityNotifier>(
      create: (_) => UserEntityNotifier(),
      child: MaterialApp.router(
        title: 'Project FRP',
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.black54)),
        routerConfig: router
      )
    );
  }
}