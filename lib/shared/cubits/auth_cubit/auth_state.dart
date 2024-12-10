import 'package:bandar_motor/shared/models/user_model.dart';
import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthFailed extends AuthState {}

class AuthLoaded extends AuthState {
  final UserModel data;

  const AuthLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}

class ProfileLoaded extends AuthState {
  final ProfileModel data;

  const ProfileLoaded(
    this.data,
  );

  @override
  List<Object> get props => [data];
}
