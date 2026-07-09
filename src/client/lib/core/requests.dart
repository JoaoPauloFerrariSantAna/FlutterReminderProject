import 'dart:convert';

import 'package:client/core/constants/server_routes.dart';
import 'package:client/core/types.dart';
import 'package:http/http.dart';

// if there any query parameters, pass with [route] altogether
// will return an valid url to the server
Uri _buildUrl(String route)
{
  return Uri.parse("$serverAddr/$route");
}

Map<String, String> _getDefaultHeaders()
{
  return <String, String> {
    "Content-Type": "application/x-www-form-urlencoded; charset=UTF-8",
    "Accept": "text/plain"
  };
}

Map<String, String> _getDataHeaders()
{
  return <String, String> {
    "Content-Type": "application/x-www-form-urlencoded; charset=UTF-8",
    "Accept": "application/json"
  };
}

DatabaseId returnUId(String name, String email) async
{
  final c = Client();
  final addr = _buildUrl("${routes[1]}?name=$name&email=$email");
  final resp = await c.get(addr, headers: _getDefaultHeaders());

  return resp.body;
}

Future<Map<String, dynamic>> returnReminders(String uid) async
{
  final c = Client();
  final addr = _buildUrl("${routes[3]}?uid=$uid");
  final resp = await c.get(addr, headers: _getDataHeaders());

  return json.decode(json.decode(resp.body)) as Map<String, dynamic>;
}

DatabaseId registerUser(String name, String email, String password) async
{
  final c = Client();
  final addr = _buildUrl("${routes[0]}?name=$name&password=$password&email=$email");

  await c.post(addr, headers: _getDefaultHeaders());
  return returnUId(name, email);
}

void registerReminder(String title, String descrip, String uid) async
{
  final c = Client();
  final addr = _buildUrl("${routes[2]}?title=$title&descrip=$descrip&uid=$uid");

  await c.post(addr, headers: _getDefaultHeaders());
}