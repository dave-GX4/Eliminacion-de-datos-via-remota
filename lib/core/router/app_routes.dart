import 'package:go_router/go_router.dart';
import 'package:notification_firebase/core/di/service_locator.dart' as di;
import 'package:notification_firebase/core/router/app_router.dart';
import 'package:notification_firebase/feature/notification/presentation/page/notification_page.dart';
import 'package:notification_firebase/feature/notification/presentation/providers/notification_provider.dart';
import 'package:notification_firebase/feature/security/presentation/page/security_page.dart';
import 'package:notification_firebase/feature/security/presentation/provider/security_provider.dart';

import 'package:provider/provider.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RouterConstants.notificationPath,
  routes: [
    GoRoute(
      path: RouterConstants.notificationPath,
      name: RouterConstants.notification,
      builder: (context, state) => ChangeNotifierProvider(
        create: (_) => di.sl<NotificationProvider>(),
        child: NotificationPage(),
      ),
      routes: [
        GoRoute(
          path: RouterConstants.securityPath,
          name: RouterConstants.security,
          builder: (context, state) => ChangeNotifierProvider(
            create: (_) => di.sl<SecurityProvider>(),
            child: SecurityPage(),
          ),
        )
      ]
    ),
  ]
);