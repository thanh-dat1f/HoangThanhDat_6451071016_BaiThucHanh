import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:th_movie_ticket_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:th_movie_ticket_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:th_movie_ticket_app/features/auth/presentation/bloc/auth_bloc.dart';

// Profile Imports
import 'package:th_movie_ticket_app/features/profile/data/datasources/profile_db_helper.dart';
import 'package:th_movie_ticket_app/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:th_movie_ticket_app/features/profile/domain/repositories/profile_repository.dart';
import 'package:th_movie_ticket_app/features/profile/presentation/bloc/profile_bloc.dart';

final sl = GetIt.instance;

void setupDI() {
  // External
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<GoogleSignIn>(() => GoogleSignIn.instance);

  // Profile Database & Repository
  sl.registerLazySingleton<ProfileDatabaseHelper>(() => ProfileDatabaseHelper.instance);
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(dbHelper: sl<ProfileDatabaseHelper>()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      firebaseAuth: sl<FirebaseAuth>(),
      googleSignIn: sl<GoogleSignIn>(),
    ),
  );

  // Blocs
  sl.registerFactory<AuthBloc>(() => AuthBloc(authRepository: sl<AuthRepository>()));
  sl.registerFactory<ProfileBloc>(() => ProfileBloc(repository: sl<ProfileRepository>()));
}

