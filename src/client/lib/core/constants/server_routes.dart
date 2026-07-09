typedef ServerAddress = String;
typedef ServerRoute = String;
typedef ServerPrefix = String;
typedef ServerRoutes = List<ServerRoute>;

final ServerAddress serverAddr = "http://192.168.1.112:8000";

final ServerPrefix _defaultPrefix = "api";

final ServerRoutes routes = [
  "$_defaultPrefix/insertUser",
  "$_defaultPrefix/getUserId",
  "$_defaultPrefix/insertReminder",
  "$_defaultPrefix/getReminder"
];