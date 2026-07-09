import 'package:flutter/cupertino.dart';

class RouteEntity
{
  final String prefix;
  final Widget? screen;

  const RouteEntity
  ({
    required this.prefix,
    required this.screen
  });
}