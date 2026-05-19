import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:th_movie_ticket_app/core/di/injection_container.dart';
import 'package:th_movie_ticket_app/core/router/app_router.dart';
import 'package:th_movie_ticket_app/core/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Setup dependency injection
  setupDI();

  // Lock to portrait
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(const CineMaxApp());
}

class CineMaxApp extends StatelessWidget {
  const CineMaxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'CineMax',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: appRouter,
    );
  }
}
