import 'package:client/core/data/entities/route_entity.dart';
import 'package:client/core/data/widgets/screens/home_page_screen.dart';
import 'package:client/core/data/widgets/screens/login_screen.dart';
import 'package:client/core/data/widgets/screens/register_screen.dart';

final List<RouteEntity> defaultRoutes = [
  RouteEntity(prefix: "/", screen: const HomePageScreen()),
  RouteEntity(prefix: "/register", screen: const RegisterScreen()),
  RouteEntity(prefix: "/login", screen: const LoginScreen()),
];

final List<RouteEntity> dynamicRoutes = [
  RouteEntity(prefix: "/profile", screen: null),
  RouteEntity(prefix: "registerReminder", screen: null)
];