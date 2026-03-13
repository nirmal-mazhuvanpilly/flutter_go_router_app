import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:provider/provider.dart';

import 'notifiers/app_notifier.dart';
import 'notifiers/auth_notifier.dart';
import 'notifiers/feature_notifier.dart';
import 'notifiers/user_notifier.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';

void main() {
  usePathUrlStrategy();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthNotifier()),
        ChangeNotifierProvider(create: (_) => AppNotifier()),
        ChangeNotifierProvider(create: (_) => UserNotifier()),
        ChangeNotifierProvider(create: (_) => FeatureNotifier()),
      ],
      child: const _AppView(),
    );
  }
}

class _AppView extends StatefulWidget {
  const _AppView();

  @override
  State<_AppView> createState() => _AppViewState();
}

class _AppViewState extends State<_AppView> {
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _appRouter = AppRouter(
      authNotifier: context.read<AuthNotifier>(),
      appNotifier: context.read<AppNotifier>(),
      userNotifier: context.read<UserNotifier>(),
      featureNotifier: context.read<FeatureNotifier>(),
    );
    // Simulate app initialization
    context.read<AppNotifier>().initialize();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'GoRouter Sample',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      routerConfig: _appRouter.router,
    );
  }
}
