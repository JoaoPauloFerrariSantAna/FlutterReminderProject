import 'package:client/core/constants/app_routes.dart';
import 'package:client/core/data/widgets/screens/profile_screen.dart';
import 'package:client/core/data/widgets/screens/reminder_creation_screen.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  initialLocation: defaultRoutes[0].prefix,
  routes: [
    GoRoute(
      path: defaultRoutes[0].prefix,
      builder: (_, _) => defaultRoutes[0].screen!
    ),
    GoRoute(
      path: defaultRoutes[1].prefix,
      builder: (_, _) => defaultRoutes[1].screen!
    ),
    GoRoute(
      path: defaultRoutes[2].prefix,
      builder: (_, _) => defaultRoutes[2].screen!
    ),
    GoRoute(
      path: dynamicRoutes[0].prefix,
      builder: (_, state) {
        return new ProfileScreen(id: state.uri.queryParameters["uid"]!);
      },
      routes: [
        GoRoute(
          path: ":uid",
          builder: (_, state) {
            return new ReminderCreationScreen(uid: state.pathParameters["uid"]!);
          }
        )
      ],
    )
  ]
);