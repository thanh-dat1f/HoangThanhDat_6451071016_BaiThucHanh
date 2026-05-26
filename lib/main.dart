import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:th_movie_ticket_app/core/di/injection_container.dart';
import 'package:th_movie_ticket_app/core/router/app_router.dart';
import 'package:th_movie_ticket_app/core/theme/app_theme.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:th_movie_ticket_app/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize Google Sign In
  await GoogleSignIn.instance.initialize();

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
    return BlocProvider<AuthBloc>(
      create: (context) => sl<AuthBloc>()..add(AuthCheckRequested()),
      child: MaterialApp.router(
        title: 'CineMax',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        routerConfig: appRouter,
      ),
    );
  }
}
