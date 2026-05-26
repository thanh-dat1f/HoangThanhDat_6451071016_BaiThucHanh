import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthCheckRequested extends AuthEvent {}

class AuthSignInSubmitted extends AuthEvent {
  final String email;
  final String password;

  const AuthSignInSubmitted({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class AuthSignUpSubmitted extends AuthEvent {
  final String name;
  final String email;
  final String password;

  const AuthSignUpSubmitted({
    required this.name,
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [name, email, password];
}

class AuthGoogleSignInSubmitted extends AuthEvent {}

class AuthPasswordResetSubmitted extends AuthEvent {
  final String email;

  const AuthPasswordResetSubmitted({required this.email});

  @override
  List<Object?> get props => [email];
}

class AuthSignOutRequested extends AuthEvent {}
